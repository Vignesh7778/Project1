from pydantic import BaseModel
from typing import Optional, List, Any
from datetime import datetime

# Token Schemas
class Token(BaseModel):
    access_token: str
    token_type: str

class TokenData(BaseModel):
    email: Optional[str] = None

# User Schemas
class UserBase(BaseModel):
    email: str

class UserCreate(UserBase):
    password: str

class User(UserBase):
    id: int
    role: str
    class Config:
        from_attributes = True

# Evidence Schemas
class EvidenceBase(BaseModel):
    filename: str
    file_type: str

class Evidence(EvidenceBase):
    id: int
    case_id: int
    file_path: str
    uploaded_at: datetime
    file_hash: str
    class Config:
        from_attributes = True

# Analysis Result Schemas
class AnalysisResult(BaseModel):
    id: int
    module_name: str
    risk_score: int
    summary: str
    full_report: Any
    timestamp: datetime
    class Config:
        from_attributes = True

# Case Schemas
class CaseBase(BaseModel):
    title: str
    description: Optional[str] = None

class CaseCreate(CaseBase):
    pass

class Case(CaseBase):
    id: int
    status: str
    created_at: datetime
    owner_id: int
    evidence: List[Evidence] = []
    class Config:
        from_attributes = True
