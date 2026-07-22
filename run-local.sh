#!/bin/bash
# Roman Urdu: Bina Docker ke, dono servers ek saath local machine par
# chalane ke liye. Usage: bash run-local.sh
# Backend:  http://localhost:8000
# Frontend: http://localhost:3000 (Vite dev server)

set -e

echo "Installing backend dependencies..."
cd backend
pip install -r requirements.txt --quiet
cd ..

echo "Installing frontend dependencies..."
cd frontend
npm install --silent
cd ..

echo "Starting backend + frontend..."
(cd backend && uvicorn main:app --host 0.0.0.0 --port 8000 --reload) &
BACKEND_PID=$!

(cd frontend && npm run dev -- --port 3000) &
FRONTEND_PID=$!

trap "kill $BACKEND_PID $FRONTEND_PID" EXIT
wait
