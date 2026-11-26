# Lab L1 · 67132357
เบญจม์ภัทร จารุจินดา

## Q1 — เครื่องมือ
ตอนแรก `flutter doctor` หา Android SDK ไม่เจอ ผมใช้ SDK Manager
ใน Android Studio ติดตั้ง Android SDK Platform API 36 และเครื่องมือ
ตามคู่มือติดตั้งรายวิชา แล้วตรวจด้วย `flutter doctor` จน Android toolchain ผ่าน

## Q2 — Hot Reload และ Hot Restart
ผมกด Like 3 ครั้ง แล้วเปลี่ยนข้อความใน AppBar เป็น `Lab L1 done · 67132357`
พอกด `r` ข้อความใน AppBar เปลี่ยนและค่า Likes ยังเป็น 3
เพราะ Hot Reload เก็บ state เดิมไว้ พอกด `R` ค่า Likes กลับเป็น 0
เพราะ Hot Restart เริ่มแอปใหม่และสร้าง state ขึ้นใหม่

## Q3 — โค้ดและ Git
ผมเพิ่ม `_likes` ทีละ 1 ภายใน `setState` เพื่อให้ Flutter เรียก `build`
ของหน้านี้อีกครั้งและแสดงจำนวนล่าสุด ใน commit
`Add Like counter with setState` ผมเปลี่ยน `HomePage` เป็น `StatefulWidget`
และเพิ่มปุ่ม Like พร้อมตัวเลขแสดงจำนวน

## ตารางทดสอบ

| กรณี | ผลที่คาดหวัง | ผลจริง |
|---|---|---|
| เปิดแอป | เห็น AppBar ไอคอน ชื่อจริง และ `Likes: 0` | แสดงครบและขึ้น `Likes: 0` |
| กด Like 1 ครั้งจาก 0 | ขึ้น `Likes: 1` | ขึ้น `Likes: 1` |
| กด Like เร็ว ๆ 20 ครั้งจาก 0 | ขึ้น `Likes: 20` และแอปยังทำงานปกติ | ขึ้น `Likes: 20` และแอปยังทำงานปกติ |
| หมุนจอเป็นแนวนอน | เนื้อหาอยู่กลางจอและไม่มี overflow | เนื้อหาแสดงครบ อยู่กลางจอ และไม่มี overflow |
| กด Like 3 ครั้ง แก้ AppBar แล้วกด `r` และ `R` | หลัง `r` ข้อความเปลี่ยนและ Likes ยังเป็น 3 หลัง `R` Likes กลับเป็น 0 | หลัง `r` เห็นข้อความใหม่และ `Likes: 3` หลัง `R` ขึ้น `Likes: 0` |
| ปิด Emulator แล้วรัน `flutter run -d emulator-5554` | Flutter แจ้งว่าไม่พบอุปกรณ์เป้าหมาย | Flutter แจ้งว่าไม่พบอุปกรณ์ Emulator เป้าหมาย |

## การใช้ AI
ผมใช้ ChatGPT ช่วยร่างโค้ด อธิบาย `setState` แนะนำวิธีแก้ปัญหา Flutter
และ Emulator และช่วยเรียบเรียงคำตอบ ผมรันแอปและทดสอบบนเครื่องของผมเอง