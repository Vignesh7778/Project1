# ForensiX AI - Cyber Forensics Platform

A Flutter-based unified cyber forensics application with AI analysis capabilities.

## Architecture
- **Frontend**: Flutter (Mobile/Web)
- **Backend**: Python FastAPI
- **Database**: SQLite
- **AI Engine**: Mock AI (Simulated for academic demo)

## Prerequisites
- Flutter SDK (3.x+)
- Python (3.9+)
- Android Emulator or Chrome Browser

## Setup Instructions

### 1. Backend Setup
```bash
cd backend
pip install -r requirements.txt
python main.py
# Server starts at http://127.0.0.1:8000
```

### 2. Frontend Setup
```bash
cd frontend
flutter pub get
# Run on web
flutter run -d chrome
# Run on Android Emulator
flutter run -d android
```

## Features
- **Case Management**: Create and track investigation cases.
- **Evidence Upload**: Upload emails, documents, and logs.
- **AI Analysis**: Automated risk scoring and IoC detection.
- **Reporting**: Generate executive summaries.

## Demo Credentials
- **User**: admin@forensix.com
- **Password**: admin123 (Register this user first via API or App)
