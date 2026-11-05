สามารถดู UI/UX ได้ที่ลิ้งค์ด้านล้าง

https://www.figma.com/design/XD88iWlpKbQbpbqT2DhCni/Project-Mobile?node-id=0-1&t=hORKyGRfUQ9SdzRF-1

📱 ServicePro - Local Job Hub

แอปพลิเคชันสำหรับหางานและจ้างงานในพื้นที่ใกล้เคียง
พัฒนาด้วย Flutter (Frontend) และ Node.js + MySQL (Backend)

🚀 Features
👤 ผู้ใช้งาน (User)
สมัครสมาชิก / เข้าสู่ระบบ
ดูงานใกล้ตัว
รับงาน / ส่งงาน
แชทกับผู้ว่าจ้าง
โทรหาผู้ใช้งาน (Voice Call)
ดูรายได้
ถอนเงิน
อัปโหลดผลงาน (Portfolio)
🧑‍💼 ผู้ดูแลระบบ (Admin)
จัดการผู้ใช้งาน
ระงับบัญชี
จัดการประกาศ (Announcement)
ดูรายงาน (Report)
ดู Dashboard รายได้
🛠 Tech Stack
Frontend
Flutter
Dart
Backend
Node.js
Express.js
MySQL
JWT Authentication
⚙️ การติดตั้งและรันระบบ
🔹 1. Clone Project
git clone <your-repo-url>
cd flutter_app_fixed
🔹 2. ติดตั้ง Backend
cd backend
npm install

ถ้ามี error เช่น multer not found ให้รัน:

npm install multer
🔹 3. ตั้งค่า .env

สร้างไฟล์ .env ในโฟลเดอร์ backend

DB_HOST=localhost
DB_USER=root
DB_PASSWORD=yourpassword
DB_NAME=servicepro_db

JWT_SECRET=your_secret_key
PORT=3000
🔹 4. รัน Backend
node server.js

หรือ

npx nodemon server.js

ถ้าสำเร็จจะขึ้น:

Server running on port 3000
🔹 5. รัน Flutter
cd ..
flutter pub get
flutter run
📡 การเชื่อมต่อมือถือ

⚠️ สำคัญมาก

ถ้ารันบนมือถือ ห้ามใช้ localhost

ให้ใช้ IP ของเครื่องแทน เช่น:

http://192.168.1.162:3000

มือถือกับคอมต้องอยู่ WiFi เดียวกัน

🖼 การแสดงรูปภาพ

รูปถูกเก็บใน:

/backend/uploads/

Backend เปิดใช้งานด้วย:

app.use('/uploads', express.static('uploads'));

ตัวอย่าง URL รูป:

http://192.168.1.162:3000/uploads/jobs/image.jpg
💰 ระบบรายได้และถอนเงิน
คำนวณจากตาราง earnings
ถอนเงินผ่าน API:
POST /api/users/:id/withdraw

ตัวอย่าง response:

{
  "message": "ถอนเงินสำเร็จ",
  "withdrawal": {
    "amount": 1500,
    "status": "success"
  }
}
💬 ระบบแชท
ใช้ API:
POST /api/chat-v2/conversations/start-user-chat
รองรับ User ↔ User
📞 ระบบโทร (Voice Call)
ใช้ Agora SDK
ใช้ channel name:
call_job_{jobId}_{userId}
⚠️ ปัญหาที่พบบ่อย
❌ รูปไม่ขึ้น
ใช้ localhost แทน IP
URL เป็น https แต่ server เป็น http
❌ Login ไม่ได้ (Handshake error)

แก้จาก:

https://192.168.x.x

เป็น:

http://192.168.x.x
❌ Server รันไม่ได้

ติดตั้ง dependency:

npm install
❌ Flutter ไม่เจอมือถือ
flutter devices
adb devices
📂 โครงสร้างโปรเจกต์
flutter_app_fixed/
│
├── lib/
│   ├── pages/
│   ├── services/
│   └── main.dart
│
├── backend/
│   ├── routes/
│   ├── uploads/
│   ├── db.js
│   └── server.js
👨‍💻 ผู้พัฒนา
Pakin Narkjaroen
Natsaran Pommachot

📌 หมายเหตุ

โปรเจกต์นี้ใช้เพื่อการศึกษา
สามารถพัฒนาเพิ่มเติมได้ เช่น:

ระบบแจ้งเตือน
ระบบจ่ายเงินจริง
ระบบรีวิวขั้นสูง

ตัวอย่างรูปแอพ
<img width="330" height="735" alt="image" src="https://github.com/user-attachments/assets/761ef2a4-f4df-4af6-a623-f21a5deb7f57" />

<img width="330" height="732" alt="image" src="https://github.com/user-attachments/assets/81200d36-d3b8-404c-a6fa-1cbf307c6a9e" />

<img width="330" height="736" alt="image" src="https://github.com/user-attachments/assets/0b348cb5-d79a-4253-8b3b-6ceb403aeb67" />

<img width="330" height="732" alt="image" src="https://github.com/user-attachments/assets/56390abd-ceb2-477f-bb95-e306af18fa07" />

<img width="331" height="732" alt="image" src="https://github.com/user-attachments/assets/a145069f-f2cb-400c-bf32-271d23f6ae83" />

<img width="326" height="733" alt="image" src="https://github.com/user-attachments/assets/41284f51-cf6d-4b65-a187-cb6b46c1ffcf" />

<img width="327" height="728" alt="image" src="https://github.com/user-attachments/assets/914a71e8-fd08-45e3-a415-4de53cc4ded1" />

<img width="330" height="727" alt="image" src="https://github.com/user-attachments/assets/788f9a1d-b23f-45d2-9472-403bbb593b7b" />

<img width="328" height="732" alt="image" src="https://github.com/user-attachments/assets/de0c64db-fd20-40e9-bab8-e07cd4d5a427" />

<img width="328" height="732" alt="image" src="https://github.com/user-attachments/assets/43c791bc-8a29-42eb-afa0-e02819ce07ea" />

<img width="328" height="732" alt="image" src="https://github.com/user-attachments/assets/9dd7159b-7ca4-479a-8916-a28529212607" />

<img width="330" height="742" alt="image" src="https://github.com/user-attachments/assets/27dc38ec-da57-4267-bcfc-b334b2a51bac" />

<img width="330" height="735" alt="image" src="https://github.com/user-attachments/assets/c3182bc2-8b37-48e0-b9a4-697ab1d3e332" />

<img width="330" height="730" alt="image" src="https://github.com/user-attachments/assets/3db8e6b6-ac07-4a44-97d1-8e45215d6ab4" />

<img width="327" height="732" alt="image" src="https://github.com/user-attachments/assets/78412e19-a080-40d4-b7d2-e6baf5ff1b1f" />

<img width="327" height="732" alt="image" src="https://github.com/user-attachments/assets/833b85f4-71f9-49b3-9ec8-86d2693cbf29" />

<img width="332" height="733" alt="image" src="https://github.com/user-attachments/assets/898de3fa-a392-4855-a03f-07f7e0dc0c94" />

<img width="327" height="728" alt="image" src="https://github.com/user-attachments/assets/66eb0816-ace0-47d1-9c60-5eb1da771ed9" />

<img width="327" height="732" alt="image" src="https://github.com/user-attachments/assets/348ec8cb-9927-4b66-ad33-fe6f6056d17f" />

<img width="333" height="732" alt="image" src="https://github.com/user-attachments/assets/04bc8183-d2e7-4b2c-b96c-252de0ae31e4" />

<img width="330" height="730" alt="image" src="https://github.com/user-attachments/assets/14f850a8-c7e4-479a-a6c2-237926006b8d" />

<img width="331" height="732" alt="image" src="https://github.com/user-attachments/assets/d3461379-23b9-41ab-bc3f-a45499227e60" />

<img width="331" height="736" alt="image" src="https://github.com/user-attachments/assets/fa5e1e10-ba7e-4a77-8234-3c7ab247b32d" />

<img width="327" height="731" alt="image" src="https://github.com/user-attachments/assets/31c56f22-897e-46ea-86b7-400abe00d1fe" />






