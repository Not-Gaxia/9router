# 9Router on Render

โปรเจคสำหรับ Deploy [decolua/9router](https://github.com/decolua/9router) ขึ้น **Render** ด้วย Docker + Blueprint (`render.yaml`)

## ไฟล์ในโปรเจค
- `Dockerfile` — ดึงอิมเมจ `decolua/9router:latest` และตั้งค่า environment พื้นฐาน
- `render.yaml` — Render Blueprint สำหรับสร้าง Web Service พร้อม Persistent Disk (`/app/data`)
- `docker-compose.yml` — สำหรับรันทดสอบบนเครื่องตัวเอง
- `.env.example` — ตัวอย่างตัวแปร Environment

## วิธี Deploy ขึ้น Render

### 1. Push โค้ดขึ้น Git Repository (GitHub / GitLab)
```bash
git init
git add .
git commit -m "init 9router render project"
git branch -M main
git remote add origin <YOUR_GIT_REPO_URL>
git push -u origin main
```

### 2. Deploy ด้วย Blueprint บน Render
1. ไปที่ Render Dashboard → **New +** → **Blueprint**
2. เชื่อมต่อ Repository ที่เพิ่ง Push ขึ้นไป
3. กรอกค่า Environment Variables ที่ถูกถาม (`sync: false`):
   - `INITIAL_PASSWORD`: รหัสผ่านสำหรับเข้าหน้า Dashboard ของ 9Router
   - `NEXT_PUBLIC_BASE_URL`: URL ของ service บน Render เช่น `https://9router.onrender.com`
4. กด **Apply** เพื่อเริ่ม Build & Deploy

> **หมายเหตุเรื่อง Plan:**
> - `render.yaml` ตั้งค่าเป็น `plan: starter` เพื่อใช้งาน **Persistent Disk** (`/app/data`) สำหรับเก็บฐานข้อมูล SQLite (`data.sqlite`), API Keys และการตั้งค่าต่างๆ ไม่ให้หายเวลารีสตาร์ท
> - หากต้องการทดสอบบน **Free Plan** ให้แก้ `plan: free` และลบส่วน `disk:` ออกจาก `render.yaml` (ข้อมูลจะถูกรีเซ็ตทุกครั้งที่ container spin-down หรือ redeploy)

## รันทดสอบบนเครื่อง (Local)
```bash
cp .env.example .env
docker compose up -d
```
เปิด Dashboard ได้ที่ `http://localhost:20128`
