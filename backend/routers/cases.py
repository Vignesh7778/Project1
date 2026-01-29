from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from typing import List
import database, models, schemas, auth

router = APIRouter(prefix="/cases", tags=["Cases"])

@router.post("/", response_model=schemas.Case)
def create_case(case: schemas.CaseCreate, db: Session = Depends(database.get_db), current_user: models.User = Depends(auth.get_current_user)):
    new_case = models.Case(**case.model_dump(), owner_id=current_user.id)
    db.add(new_case)
    db.commit()
    db.refresh(new_case)
    return new_case

@router.get("/", response_model=List[schemas.Case])
def read_cases(skip: int = 0, limit: int = 100, db: Session = Depends(database.get_db), current_user: models.User = Depends(auth.get_current_user)):
    return db.query(models.Case).filter(models.Case.owner_id == current_user.id).offset(skip).limit(limit).all()

@router.get("/{case_id}", response_model=schemas.Case)
def read_case(case_id: int, db: Session = Depends(database.get_db), current_user: models.User = Depends(auth.get_current_user)):
    case = db.query(models.Case).filter(models.Case.id == case_id, models.Case.owner_id == current_user.id).first()
    if case is None:
        raise HTTPException(status_code=404, detail="Case not found")
    return case
