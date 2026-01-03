# 🚀 Task Manager - Full-Stack Application

A modern, beautiful task management application built with React and Express. Features a stunning dark mode UI with animations, glassmorphism effects, and complete CRUD functionality.

![Task Manager](https://img.shields.io/badge/Status-Ready-success)
![React](https://img.shields.io/badge/React-18.2-blue)
![Express](https://img.shields.io/badge/Express-4.18-green)

## ✨ Features

- ✅ **Create Tasks** - Add new tasks with title and description
- ✏️ **Edit Tasks** - Update existing tasks
- ✓ **Complete Tasks** - Mark tasks as done with beautiful checkboxes
- 🗑️ **Delete Tasks** - Remove tasks you no longer need
- 🔍 **Filter Tasks** - View All, Active, or Completed tasks
- 📊 **Progress Tracking** - Real-time statistics and progress bar
- 🎨 **Modern UI** - Dark mode with gradients and smooth animations
- 📱 **Responsive Design** - Works perfectly on all devices

## 🛠️ Technology Stack

### Frontend
- **React 18** - Modern UI library
- **Vite** - Lightning-fast build tool
- **Axios** - HTTP client for API calls
- **CSS3** - Custom design system with animations

### Backend
- **Node.js** - JavaScript runtime
- **Express** - Web application framework
- **CORS** - Cross-origin resource sharing
- **In-memory storage** - Fast data persistence (can be upgraded to database)

## 📋 Prerequisites

Before you begin, ensure you have the following installed:
- **Node.js** (v16 or higher) - [Download here](https://nodejs.org/)
- **npm** (comes with Node.js)

## 🚀 Getting Started

### 1. Clone or Navigate to the Project

```bash
cd c:\Users\sandh\.gemini\antigravity\scratch\number_guessing_game
```

### 2. Install Backend Dependencies

```bash
cd backend
npm install
```

### 3. Install Frontend Dependencies

```bash
cd ../frontend
npm install
```

### 4. Start the Backend Server

Open a terminal and run:

```bash
cd backend
npm run dev
```

The backend server will start on **http://localhost:3001**

You should see:
```
🚀 Server running on http://localhost:3001
📝 API endpoints available at http://localhost:3001/api/tasks
```

### 5. Start the Frontend Application

Open a **new terminal** (keep the backend running) and run:

```bash
cd frontend
npm run dev
```

The frontend will start on **http://localhost:5173**

You should see:
```
  VITE v5.0.8  ready in XXX ms

  ➜  Local:   http://localhost:5173/
  ➜  Network: use --host to expose
```

### 6. Open the Application

Open your browser and navigate to:
```
http://localhost:5173
```

🎉 **You're all set!** Start managing your tasks!

## 📁 Project Structure

```
number_guessing_game/
├── backend/
│   ├── server.js           # Express server with API routes
│   ├── package.json        # Backend dependencies
│   └── .gitignore
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   │   ├── Header.jsx        # App header with stats
│   │   │   ├── Header.css
│   │   │   ├── TaskForm.jsx      # Create/Edit task form
│   │   │   ├── TaskForm.css
│   │   │   ├── TaskCard.jsx      # Individual task card
│   │   │   ├── TaskCard.css
│   │   │   ├── TaskList.jsx      # Task list with filters
│   │   │   └── TaskList.css
│   │   ├── App.jsx               # Main application
│   │   ├── App.css
│   │   ├── main.jsx              # React entry point
│   │   └── index.css             # Design system & utilities
│   ├── index.html
│   ├── vite.config.js
│   ├── package.json              # Frontend dependencies
│   └── .gitignore
│
└── README.md
```

## 🔌 API Endpoints

The backend provides the following REST API endpoints:

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/tasks` | Get all tasks |
| GET | `/api/tasks/:id` | Get a single task |
| POST | `/api/tasks` | Create a new task |
| PUT | `/api/tasks/:id` | Update a task |
| DELETE | `/api/tasks/:id` | Delete a task |

### Example API Requests

**Create a task:**
```bash
curl -X POST http://localhost:3001/api/tasks \
  -H "Content-Type: application/json" \
  -d '{"title":"My Task","description":"Task details"}'
```

**Get all tasks:**
```bash
curl http://localhost:3001/api/tasks
```

**Update a task:**
```bash
curl -X PUT http://localhost:3001/api/tasks/1 \
  -H "Content-Type: application/json" \
  -d '{"completed":true}'
```

**Delete a task:**
```bash
curl -X DELETE http://localhost:3001/api/tasks/1
```

## 🎨 Design Features

- **Dark Mode Theme** - Easy on the eyes
- **Gradient Backgrounds** - Beautiful color transitions
- **Glassmorphism** - Modern frosted glass effects
- **Smooth Animations** - Fade, slide, and scale transitions
- **Custom Checkboxes** - Styled completion indicators
- **Hover Effects** - Interactive feedback
- **Responsive Layout** - Mobile-friendly design

## 🔧 Development

### Backend Development Mode
```bash
cd backend
npm run dev
```
Uses `nodemon` for auto-restart on file changes.

### Frontend Development Mode
```bash
cd frontend
npm run dev
```
Uses Vite's HMR (Hot Module Replacement) for instant updates.

### Production Build

**Frontend:**
```bash
cd frontend
npm run build
```
Creates optimized production build in `dist/` folder.

**Backend:**
```bash
cd backend
npm start
```
Runs the server in production mode.

## 🐛 Troubleshooting

### Backend not starting?
- Make sure port 3001 is not in use
- Check that Node.js is installed: `node --version`
- Try deleting `node_modules` and running `npm install` again

### Frontend not connecting to backend?
- Ensure the backend is running on http://localhost:3001
- Check browser console for CORS errors
- Verify the API_URL in `App.jsx` is correct

### Tasks not loading?
- Open browser DevTools (F12) and check the Console tab
- Verify the backend is running and accessible
- Check Network tab for failed API requests

## 🚀 Future Enhancements

- [ ] Add database (PostgreSQL/MongoDB)
- [ ] User authentication
- [ ] Task categories/tags
- [ ] Due dates and reminders
- [ ] Task priority levels
- [ ] Search functionality
- [ ] Dark/Light mode toggle
- [ ] Export tasks to CSV/JSON
- [ ] Drag and drop reordering

## 📝 License

MIT License - Feel free to use this project for learning and development!

## 🤝 Contributing

This is a learning project, but feel free to fork and customize it for your needs!

---

**Built with ❤️ using React & Express**
