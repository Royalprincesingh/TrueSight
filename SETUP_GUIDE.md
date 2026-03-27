# TrueSight - Deepfake Detection Platform

## 🎯 Overview
TrueSight is a comprehensive deepfake detection platform that can analyze videos, images, and audio files to determine if they are AI-generated or real. The platform uses advanced AI detection APIs to provide accurate results.

## 🏗️ Architecture
- **Frontend**: React 19 + Vite + Bootstrap
- **Backend**: Node.js + Express + MongoDB
- **AI Detection**: Hive AI API integration
- **Authentication**: JWT-based authentication
- **File Storage**: Local file system with MongoDB metadata

## 🚀 Quick Start

### Prerequisites
- Node.js (v18 or higher)
- MongoDB (local or Atlas)
- Git

### 1. Backend Setup
```bash
cd backend
npm install
```

### 2. Database Setup
Make sure MongoDB is running:
```bash
# For local MongoDB
mongod

# Or use MongoDB Atlas (cloud)
```

### 3. Environment Configuration
Copy the example config:
```bash
cp config.example.js config.js
```

Update `config.js` with your actual API keys:
```javascript
export const config = {
  JWT_SECRET: 'your-actual-secret-key',
  HIVE_API_KEY: 'your-hive-ai-api-key',
  // ... other configurations
};
```

### 4. Start Backend
```bash
npm run dev
```
Backend will run on `http://localhost:5002`

### 5. Frontend Setup
```bash
cd frontend/my-app
npm install
npm run dev
```
Frontend will run on `http://localhost:5173`

## 🔧 API Configuration

### AI Detection APIs
The platform supports multiple AI detection services:

1. **Hive AI** (Recommended)
   - Sign up at: https://thehive.ai/
   - Get API key from dashboard
   - Supports video, image, and audio detection

2. **Arya AI** (Alternative)
   - Sign up at: https://arya.ai/
   - Get API key from dashboard

### API Key Setup
1. Get your API key from the chosen service
2. Update `config.js` with your API key
3. Restart the backend server

## 📱 Features

### User Authentication
- Secure user registration and login
- JWT-based session management
- Password hashing with bcrypt

### File Upload & Analysis
- **Video Detection**: MP4, WebM, AVI, MOV
- **Image Detection**: JPEG, PNG, GIF, WebP
- **Audio Detection**: MP3, WAV, OGG
- File size limit: 100MB
- Real-time analysis results

### Dashboard Features
- Upload multiple file types
- View analysis history
- Detailed detection results
- Confidence scores
- User-friendly interface

## 🔒 Security Features
- Password hashing with bcrypt
- JWT token authentication
- File type validation
- File size limits
- CORS protection
- Input sanitization

## 📊 API Endpoints

### Authentication
- `POST /api/users` - User registration
- `POST /api/login` - User login

### File Analysis
- `POST /api/upload` - Upload and analyze files
- `GET /api/analysis/:userEmail` - Get user's analysis history

## 🛠️ Development

### Project Structure
```
true/
├── backend/                 # Node.js backend
│   ├── index.js            # Main server file
│   ├── package.json        # Dependencies
│   └── uploads/            # File storage
├── frontend/my-app/        # React frontend
│   ├── src/
│   │   ├── pages/          # React components
│   │   ├── services/       # API services
│   │   └── header/         # UI components
│   └── public/             # Static assets
└── backend1/               # Django backend (not used)
```

### Adding New Features
1. **New File Types**: Update `ALLOWED_*_TYPES` in config
2. **New AI APIs**: Add detection functions in `index.js`
3. **UI Components**: Add to `frontend/my-app/src/pages/`

## 🐛 Troubleshooting

### Common Issues

1. **MongoDB Connection Error**
   ```bash
   # Check if MongoDB is running
   mongod --version
   
   # Start MongoDB service
   sudo systemctl start mongod
   ```

2. **API Key Issues**
   - Verify API key is correct
   - Check API quota/limits
   - Ensure API key has proper permissions

3. **File Upload Issues**
   - Check file size (max 100MB)
   - Verify file type is supported
   - Check uploads directory permissions

4. **Frontend Build Issues**
   ```bash
   # Clear cache and reinstall
   rm -rf node_modules package-lock.json
   npm install
   ```

## 📈 Performance Optimization

### Backend
- Use Redis for session storage
- Implement file cleanup jobs
- Add rate limiting
- Use CDN for static files

### Frontend
- Implement lazy loading
- Add image optimization
- Use React.memo for components
- Implement caching

## 🔮 Future Enhancements

1. **Advanced AI Models**
   - Multiple AI provider support
   - Ensemble detection methods
   - Custom model training

2. **User Features**
   - Batch file processing
   - Analysis reports
   - API access for developers
   - Team collaboration

3. **Security**
   - Two-factor authentication
   - Audit logs
   - Data encryption
   - GDPR compliance

## 📞 Support

For issues and questions:
1. Check the troubleshooting section
2. Review API documentation
3. Check server logs for errors
4. Verify all dependencies are installed

## 📄 License

This project is licensed under the MIT License.

---

**Note**: This is a development version. For production deployment, ensure proper security measures, environment variables, and database backups are in place.

