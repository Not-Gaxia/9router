# 9Router + Headroom on Render

โปรเจคสำหรับ Deploy [decolua/9router](https://github.com/decolua/9router) คู่กับ [headroomlabs-ai/headroom](https://github.com/headroomlabs-ai/headroom) (Token Saver proxy) ขึ้น **Render**

## ไฟล์ในโปรเจค
- `Dockerfile` — ดึงอิมเมจ `decolua/9router:latest`
- `headroom/Dockerfile` — ดึงอิมเมจ `ghcr.io/chopratejas/headroom:latest` พร้อมตั้งค่าให้ bind `0.0.0.0:${PORT:-8787}` สำหรับ Render
- `render.yaml` — Render Blueprint สำหรับทั้ง `9router` และ `headroom`
- `docker-compose.yml` — สำหรับรันทดสอบทั้ง `9router` + `headroom` บนเครื่องตัวเอง

## วิธีเพิ่ม Headroom บน Render (สำหรับ 9Router ที่ Deploy แล้ว)

1. ไปที่ Render Dashboard → โปรเจค **9router** → **New +** → **Web Service**
2. เลือก repo `Not-Gaxia/9router`
3. ตั้งค่า:
   - **Name:** `headroom`
   - **Language / Runtime:** `Docker`
   - **Region:** `Oregon` (ให้ตรงกับ `9router`)
   - **Dockerfile Path:** `./headroom/Dockerfile`
   - **Docker Context Directory:** `./headroom`
   - **Health Check Path:** `/readyz`
   - **Instance Type:** `Free` (หรือ `Starter` ถ้าต้องการไม่ให้ spin-down; ถ้าใช้ Paid plan แนะนำเปลี่ยนเป็น Private Service แล้วใช้ URL `http://headroom:8787`)
4. กด **Deploy Web Service** แล้วคัดลอก URL ที่ได้ (เช่น `https://headroom-xxxx.onrender.com`)
5. เปิดหน้า Dashboard ของ `9router` → **Endpoint** → **Token Saver** → **Headroom**:
   - **Proxy URL:** ใส่ URL ของ Headroom (เช่น `https://headroom-xxxx.onrender.com`)
   - **Timeout (ms):** แนะนำปรับเป็น `10000` (หรือ `15000` ถ้าใช้ Free plan เผื่อเวลา wake up)
   - กด **Recheck** → **Done**

## รันทดสอบบนเครื่อง (Local)
```bash
cp .env.example .env
docker compose up -d
```
- 9Router Dashboard: `http://localhost:20128`
- Headroom Proxy (ใน Docker network): `http://headroom:8787`
