# Lab L2 · answers.md (TH)

ชื่อ-สกุล: [ใส่ชื่อ-สกุล]
รหัสนักศึกษา: 67103150
ลิงก์ repo: https://github.com/Gamechaiphat/lab02_grade

## Q1 · ลำดับเงื่อนไข
ใน `gradeFor()` (lib/grade.dart) เมื่อ if ไหนเป็นจริงก็ return ทันที if ที่อยู่บนกว่าจึงชนะเสมอ แต่ละบรรทัดเช็กแค่ `score >= ค่าต่ำสุดของเกรดนั้น` ไม่ได้เช็กขอบบน ที่ถูกต้องได้ก็เพราะ if ข้างบนกรองคะแนนที่สูงกว่าออกไปแล้ว จึงต้องเรียงจาก A ลงมา

ถ้าย้าย `if (score >= 50) return 'D';` ขึ้นเป็นบรรทัดแรก `gradeFor(85)` จะได้ **'D'** เพราะ 85 >= 50 เป็นจริงตั้งแต่บรรทัดแรก เลยไม่ได้ไปถึง `score >= 80` เลย

คะแนน 101 ต้อง throw `RangeError` แทนการคืน F เพราะ 101 เป็นข้อมูลที่ผิด (เกณฑ์มีแค่ 0–100) ถ้าคืน F แอปจะแสดงเกรดผิดแบบเงียบ ๆ และไม่มีใครรู้ว่าข้อมูลมีปัญหา พอ throw แล้วจะเห็นจอแดงทันที ตอนทดสอบได้ข้อความ `RangeError (score): Invalid value: Not in inclusive range 0..100: 101.0` ซึ่งบอกชัดว่าค่าไหนผิด

## Q2 · null safety
`name` เป็น `String` เพราะนักศึกษาทุกคนต้องมีชื่อ ส่วน `nickname` เป็น `String?` เพราะบางคนไม่มีชื่อเล่น ใน constructor จึงไม่ได้ใส่ `required` และค่าเริ่มต้นเป็น null พอประกาศเป็น `String?` แล้ว Dart จะบังคับให้จัดการกรณี null ก่อนใช้งาน

`displayName => nickname ?? name` แปลว่า ถ้า nickname ไม่เป็น null ให้ใช้ nickname ถ้าเป็น null ให้ใช้ name ในแอปของผม:
- Nok Srisuk: ไม่มี nickname (null) จึงแสดง **"Nok Srisuk"**
- Somchai Jaidee: nickname = 'Chai' จึงแสดง **"Chai"**
- Supitcha Wongsawat-Rattanaporn Na Ayutthaya: ไม่มี nickname จึงแสดง **"Supitcha Wongsawat-Rattanaporn Na Ayutthaya"**

## Q3 · Layout
พอลบ `Expanded` รอบ Column ของชื่อใน `ResultCard` การ์ดชื่อยาว (Supitcha…) มีแถบเหลืองดำทางขวา และ error คือ
`A RenderFlex overflowed by 349 pixels on the right.`
(ทดสอบที่จอกว้าง 360 ถ้าความกว้างจอต่างกัน ตัวเลขพิกเซลจะต่างไป)
สาเหตุคือ `Row` ไม่จำกัดความกว้างของลูก Text จึงวัดความยาวตัวเองเป็นบรรทัดเดียว และกว้างเกินการ์ด พอใส่ `Expanded` กลับไป Expanded จะให้ Column ใช้ได้แค่ความกว้างที่เหลือใน Row ทำให้ Text รู้ขอบเขตและขึ้นบรรทัดใหม่ได้

`LayoutBuilder` ใน `GradePage` ใช้ `box.maxWidth` คือความกว้างจริงของพื้นที่ที่วาง widget ได้ ถ้า `box.maxWidth > breakpoint` (600) ใช้ Row ถ้าไม่ใช่ใช้ Column วิธีนี้ดีกว่ากำหนดความกว้างตายตัว เพราะตัดสินจากพื้นที่ที่มีอยู่จริงตอนนั้น ใช้ได้กับจอทุกขนาด ทั้งตอนหมุนจอ แท็บเล็ต และหน้าต่างเว็บ ถ้ากำหนดความกว้างตายตัว จอที่เล็กกว่าจะล้น ส่วนจอที่ใหญ่กว่าก็จะเหลือพื้นที่ว่าง

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | score ของ Nok = 85 (ค่าเดิม) | วงกลมแสดง A | วงกลมแสดง A (ภาพ S1) · `gradeFor(85)` = A |
| Boundary | แก้เป็น 80 แล้วกด r | A | `gradeFor(80)` = A |
| Boundary | แก้เป็น 79.9 แล้วกด r | B+ | `gradeFor(79.9)` = B+ |
| Boundary | แก้เป็น 49.9 แล้วกด r | F | `gradeFor(49.9)` = F |
| Failure | แก้เป็น 101 แล้วกด r | จอแดง RangeError (แล้วแก้กลับเป็น 85) | throw `RangeError (score): Invalid value: Not in inclusive range 0..100: 101.0` |
| Layout | หมุนจอเป็นแนวนอน | การ์ด 3 ใบในแถวเดียว ชื่อยาวขึ้นบรรทัดใหม่ ไม่มีแถบเหลืองดำ | การ์ด 3 ใบในแถวเดียว ชื่อ Supitcha ขึ้น 2 บรรทัด ไม่มีแถบเหลืองดำ (ภาพ S2) |
| Automated | `flutter test` | “All tests passed!” | `00:00 +12: All tests passed!` (12 test) |

## การใช้ AI
ใช้ Claude (Claude Code) ช่วยเขียนโค้ด lib/grade.dart และ lib/main.dart ตามสไลด์ Lab T2 ขั้นที่ 1–5 ช่วยรัน flutter test เพื่อเก็บผลจริงในตาราง ช่วยแคปภาพ S1/S2 จาก emulator และช่วยร่างคำตอบ Q1–Q3 ซึ่งผมได้อ่าน ตรวจกับโค้ด และเรียบเรียงใหม่ด้วยคำพูดของตัวเอง
AI แนะนำเพิ่ม `mainAxisSize: MainAxisSize.min` ใน Column ของ ResultCard เพราะในแนวนอน การ์ดยืดสูงเต็มจอและวงกลมเกรดไปอยู่กลางการ์ด พอใส่แล้วการ์ดสูงพอดีกับเนื้อหา
