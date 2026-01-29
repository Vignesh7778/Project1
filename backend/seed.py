from sqlalchemy.orm import Session
from database import SessionLocal, engine, Base
import models, auth

# Create tables if not exist
Base.metadata.create_all(bind=engine)

def seed():
    db = SessionLocal()
    
    # Check if admin exists
    admin = db.query(models.User).filter(models.User.email == "admin@forensix.com").first()
    if not admin:
        print("Creating Admin User...")
        hashed_pw = auth.get_password_hash("admin123")
        admin = models.User(email="admin@forensix.com", hashed_password=hashed_pw, role="admin")
        db.add(admin)
        db.commit()
        db.refresh(admin)
    else:
        print("Admin user already exists.")

    # Create Demo Case
    case = db.query(models.Case).filter(models.Case.title == "Demo Phishing Case").first()
    if not case:
        print("Creating Demo Case...")
        case = models.Case(
            title="Demo Phishing Case", 
            description="Investigation into suspicious email blast.",
            status="Open",
            owner_id=admin.id
        )
        db.add(case)
        db.commit()
    
    print("Seeding Complete!")
    db.close()

if __name__ == "__main__":
    seed()
