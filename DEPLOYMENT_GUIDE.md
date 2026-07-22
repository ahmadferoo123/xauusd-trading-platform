# XAUUSD Trading Platform - Deployment Guide

Roman Urdu: Yeh guide aap ko sikhayegi ke kaise aap is poore project ko **Render.com** (Backend) aur **Vercel** (Frontend) par **FREE** mein host karein.

---

## Step 0: Local Testing (Docker ya bina Docker)

Deploy karne se pehle local par test kar lein.

**Option A - Docker (recommended):**
```
docker compose up --build
```
Backend `http://localhost:8000` par aur frontend `http://localhost:3000` par ek hi command se chalenge.

**Option B - Bina Docker:**
```
bash run-local.sh
```
Yeh script khud dependencies install karega aur dono servers ek saath start karega.

---

## Step 1: GitHub Repository Setup

1. Apne computer mein ek naya GitHub repository banayein: `xauusd-trading-platform`
2. `backend` aur `frontend` dono folders ko is repository mein push karein.

---

## Step 2: Backend Deployment (Render.com - Free Tier)

### 2.1 Render.com Account Setup
1. [Render.com](https://render.com) par jayein aur GitHub ke through login karein.
2. Dashboard mein **"New +"** par click karein aur **"Web Service"** select karein.

### 2.2 Web Service Connect Karein
1. GitHub repository `xauusd-trading-platform` ko connect karein.
2. **Branch:** `main`
3. **Root Directory:** `backend`
4. **Environment:** `Python 3`

### 2.3 Build & Start Commands
Render.com ko batayein ke server kaise start karna hai:
- **Build Command:** `pip install -r requirements.txt`
- **Start Command:** `uvicorn main:app --host 0.0.0.0 --port 8000`

### 2.4 Free Instance Select Karein
- **Instance Type:** `Free` (yeh 90 days ke baad sleep ho jayega, lekin free hai).
- **Create Web Service** par click karein.

### 2.5 CORS Update Karein
Jab backend live ho jaye, toh Render aap ko ek URL dega (e.g., `https://xauusd-backend.onrender.com`).
Ab code edit karne ki zaroorat nahi — Render dashboard mein **Environment** tab kholein aur yeh variable add karein:
- **Key:** `CORS_EXTRA_ORIGINS`
- **Value:** `https://your-frontend.vercel.app` (comma se multiple URLs bhi de saktay hain)

Yeh apne aap backend ki allowed origins list mein add ho jayega, code change ya redeploy ki zaroorat nahi.

---

## Step 3: Frontend Deployment (Vercel - Free Tier)

### 3.1 Vercel Account Setup
1. [Vercel.com](https://vercel.com) par jayein aur GitHub ke through login karein.
2. **"Add New..."** > **"Project"** par click karein.

### 3.2 Frontend Repository Import Karein
1. `xauusd-trading-platform` repository import karein.
2. **Framework Preset:** `Vite`
3. **Root Directory:** `frontend`

### 3.3 Environment Variables
Vercel mein **Environment Variables** section mein jayein aur yeh add karein:
- **Key:** `VITE_BACKEND_URL`
- **Value:** `https://xauusd-backend.onrender.com` (Apna Render backend URL yahan daalein)

### 3.4 Deploy Karein
- **Deploy** button par click karein.
- Vercel aap ko ek live URL dega (e.g., `https://xauusd-frontend.vercel.app`).

---

## Step 4: TradingView Setup & Automation

### 4.1 Pine Script Add Karein
1. TradingView mein jayein aur XAUUSD (15m) chart kholein.
2. **Pine Editor** mein `pine-script/xauusd_smc_vsa_strategy.pine` ka code paste karein.
3. **"Add to Chart"** par click karein.

### 4.2 Alert Create Karein
1. Chart par pine script ke indicator ke icon par right-click karein aur "Add Alert on..." select karein.
2. Condition: "ANY Signal (use this for webhook)" wali condition select karein — sirf yeh ek condition webhook automation ke liye use karein.
3. Webhook URL checkbox ON karein aur apne Render backend ka URL daalein: your-backend-url/api/webhook
4. Message box ko default/khali rehne dein, ya sirf script ke variable reference ka wahi text rakhein jo TradingView khud suggest kare — manually koi pipe-format text (Zone=... | Volume=...) copy paste na karein, ab yeh script khud sahi JSON banata hai.
5. Options mein "Once Per Bar Close" select karein taake false signals na aayen.
6. Create par click karein.
7. Test zaroor karein: ek dummy alert trigger karke Render logs mein dekhein ke webhook ko valid JSON mil raha hai — response accepted ya blocked aana chahiye, 422 error nahi.

---

## Step 5: Final Testing

1. Apna Vercel frontend URL kholein.
2. TradingView par wait karein jab tak koi signal generate na ho.
3. Jab signal aaye:
   - TradingView webhook bhejega.
   - Render backend receive karega aur news check karega.
   - Agar news clear hai, toh Vercel dashboard par **Popup** khulega aur **Sound** bajega.
   - Agar news active hai, toh **BLOCKED** ka popup aayega.

---

### Common Issues & Fixes (Roman Urdu)

**1. WebSocket Connect Nahi Ho Raha?**
- Check karein ke aap ne `VITE_BACKEND_URL` Vercel mein sahi set kiya hai.
- Render backend ka URL `https://` se shuru hona chahiye, lekin frontend WebSocket mein `wss://` use karega (yeh automatically handle ho jata hai code mein).

**2. CORS Error Aa Raha Hai?**
- Iska matlab hai ke aap ne Render backend ke `main.py` mein apni frontend ka Vercel URL add nahi kiya. Dobara deploy karein.

**3. News Filter Kaam Nahi Kar Raha?**
- Backend automatically har 5 minute baad Forex Factory se news check karta hai. Kuch der wait karein ya server ko restart karein.

---
**Mubarak ho! Aap ka XAUUSD Trading System ab live hai aur aap ki jagah 24/7 monitor kar raha hai!**
