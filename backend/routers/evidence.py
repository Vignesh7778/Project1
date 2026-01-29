from fastapi import APIRouter, Depends, HTTPException, UploadFile, File
from sqlalchemy.orm import Session
from typing import List
import database, models, schemas, auth
import shutil
import os
import hashlib
from forensics.mock_ai import MockAIEngine

router = APIRouter(prefix="/evidence", tags=["Evidence"])

UPLOAD_DIR = "uploads"

def calculate_sha256(file_path):
    sha256_hash = hashlib.sha256()
    with open(file_path, "rb") as f:
        for byte_block in iter(lambda: f.read(4096), b""):
            sha256_hash.update(byte_block)
    return sha256_hash.hexdigest()

@router.post("/{case_id}/upload", response_model=schemas.Evidence)
def upload_evidence(case_id: int, file: UploadFile = File(...), db: Session = Depends(database.get_db), current_user: models.User = Depends(auth.get_current_user)):
    # Verify case ownership
    case = db.query(models.Case).filter(models.Case.id == case_id, models.Case.owner_id == current_user.id).first()
    if not case:
        raise HTTPException(status_code=404, detail="Case not found")

    # Save file
    file_location = os.path.join(UPLOAD_DIR, f"{case_id}_{file.filename}")
    with open(file_location, "wb") as buffer:
        shutil.copyfileobj(file.file, buffer)
    
    # Hash
    file_hash = calculate_sha256(file_location)
    
    # DB Entry
    db_evidence = models.EvidenceItem(
        filename=file.filename,
        file_path=file_location,
        file_type=file.content_type,
        file_size=os.path.getsize(file_location),
        file_hash=file_hash,
        case_id=case_id
    )
    db.add(db_evidence)
    db.commit()
    db.refresh(db_evidence)
    return db_evidence

@router.post("/{evidence_id}/analyze", response_model=schemas.AnalysisResult)
def analyze_evidence(evidence_id: int, db: Session = Depends(database.get_db), current_user: models.User = Depends(auth.get_current_user)):
    evidence = db.query(models.EvidenceItem).join(models.Case).filter(models.EvidenceItem.id == evidence_id, models.Case.owner_id == current_user.id).first()
    if not evidence:
        raise HTTPException(status_code=404, detail="Evidence not found")

    # Run Mock AI
    if "image" in evidence.file_type: # Just handle as file for now
        result = MockAIEngine.analyze_file(evidence.filename, evidence.file_hash)
        module = "File Analysis"
    elif "pdf" in evidence.file_type or "text" in evidence.file_type:
        result = MockAIEngine.analyze_email("Dummy content") # Simplified
        module = "Email/Text Analysis"
    else:
        result = MockAIEngine.analyze_file(evidence.filename, evidence.file_hash)
        module = "General File Analysis"

    db_result = models.AnalysisResult(
        evidence_id=evidence_id,
        module_name=module,
        risk_score=result["risk_score"],
        summary=result["verdict"],
        full_report=result
    )
    db.add(db_result)
    db.commit()
    db.refresh(db_result)
    return db_result
