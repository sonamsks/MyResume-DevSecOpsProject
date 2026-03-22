# MyResume

A full-stack portfolio platform built with React, Node.js, and PostgreSQL. This project implements a complete DevSecOps pipeline for secure and automated deployment.

## Architecture

- **Frontend**: React application built with Vite
- **Backend**: Node.js Express API
- **Database**: PostgreSQL
- **Deployment**: GCP GCE with Ubuntu, Nginx reverse proxy

## Project Structure

```
MyResume/
├── frontend/                # React (Vite) frontend
│   ├── src/                 # React components & pages
│   ├── nginx.conf           # Nginx config for serving the app
│   └── package.json
├── backend/                 # Node.js Express API
│   ├── src/                 # Routes, DB connection
│   └── package.json
├── deploy/                  # GCE deployment scripts
│   ├── setup.sh             # One-click GCE setup script
│   └── myresume-nginx.conf    # Nginx reverse proxy config
└── README.md
```

## Getting Started

### Prerequisites

- Node.js (v18+)
- PostgreSQL
- Nginx

### Installation

1. Clone the repository
2. Install dependencies for frontend and backend
3. Set up PostgreSQL database
4. Run the setup script for deployment

### Development

- Frontend: `cd frontend && npm run dev`
- Backend: `cd backend && npm run dev`

### Deployment

Run the setup script on GCP GCE Ubuntu instance:

```bash
./deploy/setup.sh
```

## DevSecOps Pipeline

The project includes a 10-stage CI/CD pipeline with GitHub Actions covering:
- Code quality checks
- Security scanning
- Automated testing
- Containerization
- Infrastructure provisioning with Terraform
- Deployment to GCP Kubernetes Auto Mode

## License

MIT