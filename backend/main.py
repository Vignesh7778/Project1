from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from database import engine, Base
from routers import auth, cases, evidence
import os

# Create DB tables
Base.metadata.create_all(bind=engine)

app = FastAPI(title="ForensiX AI Backend", version="1.0.0")

# CORS
origins = [
    "http://localhost",
    "http://localhost:3000",
    "*" # Allow all for demo purposes/emulator
]

app.add_middleware(
    CORSMiddleware,
    allow_origins=origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Include Routers
app.include_router(auth.router)
app.include_router(cases.router)
app.include_router(evidence.router)

@app.get("/")
def read_root():
    return {"message": "Welcome to ForensiX AI Backend"}

# Ensure upload directory exists
os.makedirs("uploads", exist_ok=True)

if __name__ == "__main__":
    import uvicorn
    uvicorn.run("main:app", host="127.0.0.1", port=8000, reload=True)
