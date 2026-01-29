from sqlalchemy import Column, Integer, String, ForeignKey, DateTime, Text, JSON
from sqlalchemy.orm import relationship
from database import Base
from datetime import datetime

class User(Base):
    __tablename__ = "users"
    id = Column(Integer, primary_key=True, index=True)
    email = Column(String, unique=True, index=True)
    hashed_password = Column(String)
    role = Column(String, default="investigator")
    
    cases = relationship("Case", back_populates="owner")

class Case(Base):
    __tablename__ = "cases"
    id = Column(Integer, primary_key=True, index=True)
    title = Column(String, index=True)
    description = Column(Text, nullable=True)
    status = Column(String, default="open") # open, closed, archived
    created_at = Column(DateTime, default=datetime.utcnow)
    owner_id = Column(Integer, ForeignKey("users.id"))
    
    owner = relationship("User", back_populates="cases")
    evidence = relationship("EvidenceItem", back_populates="case")

class EvidenceItem(Base):
    __tablename__ = "evidence"
    id = Column(Integer, primary_key=True, index=True)
    filename = Column(String)
    file_path = Column(String)
    file_type = Column(String) # email, image, pdf, etc.
    file_size = Column(Integer)
    file_hash = Column(String) # SHA256
    uploaded_at = Column(DateTime, default=datetime.utcnow)
    case_id = Column(Integer, ForeignKey("cases.id"))
    
    case = relationship("Case", back_populates="evidence")
    analysis_results = relationship("AnalysisResult", back_populates="evidence_item")

class AnalysisResult(Base):
    __tablename__ = "results"
    id = Column(Integer, primary_key=True, index=True)
    evidence_id = Column(Integer, ForeignKey("evidence.id"))
    module_name = Column(String) # email_analyzer, malware_scan, etc.
    risk_score = Column(Integer, default=0) # 0-100
    summary = Column(String)
    full_report = Column(JSON) # Detailed JSON output
    timestamp = Column(DateTime, default=datetime.utcnow)
    
    evidence_item = relationship("EvidenceItem", back_populates="analysis_results")
