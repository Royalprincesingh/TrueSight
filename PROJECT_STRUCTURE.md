# Project Structure

This document outlines the directory structure of the project.

```
project-root/
├── backend.log
├── fastapi.log
├── frontend.log
├── LICENSE
├── README.md
├── run_all.sh
├── SETUP_GUIDE.md
├── START_DEMO.sh
├── test_model_quick.py
├── .DS_Store
├── backend/
│   ├── .DS_Store
│   ├── backend.log
│   ├── index.js
│   ├── package-lock.json
│   ├── package.json
│   ├── README.md
│   └── uploads/
│       └── [Many MP4 and JSON files for video uploads]
├── deepfake-backend/
│   ├── .DS_Store
│   ├── .env.example
│   ├── check_eval.py
│   ├── DATASETS.md
│   ├── Dockerfile
│   ├── main.py
│   ├── METADATA_INTEGRATION.md
│   ├── organize_videos.py
│   ├── predict_videos.py
│   ├── predictions.log
│   ├── README.md
│   ├── requirements.txt
│   ├── server.log
│   ├── training.log
│   ├── deepfake-backend/
│   │   ├── .DS_Store
│   │   └── ml/
│   ├── ml/
│   ├── myvenv/
│   ├── organized_videos/
│   ├── predictions/
│   └── saved_models/
├── frontend/
│   ├── .gitignore
│   └── my-app/
└── predictions/
    ├── FAKE_predicted/
    └── REAL_predicted/
```

## Description

- **backend/**: Node.js backend application with API endpoints, handling uploads.
- **deepfake-backend/**: Python backend using FastAPI for deepfake detection, including ML models and video processing.
- **frontend/**: Frontend application (likely React in my-app/ subdirectory).
- **predictions/**: Output directory for prediction results, categorized as FAKE or REAL.

