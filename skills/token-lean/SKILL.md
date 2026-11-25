---
name: token-lean
description: >-
  Work with the fewest tokens possible — targeted search, partial reads, quiet
  commands, no repeats. Always apply for every task in this monorepo.
---

# Token lean

ใช้ทุกงาน — ได้ผลเท่าเดิมด้วย token น้อยสุด

## อ่าน

1. ค้นก่อนอ่าน — `grep -rn "<symbol>" <dir>` หรือ `grep -l` แล้วค่อยเปิด
2. ไฟล์ >300 บรรทัด อ่านเฉพาะช่วง (`offset`/`limit` หรือ `sed -n 'a,bp'`) — ห้ามเปิดทั้งไฟล์
3. ไม่อ่านซ้ำไฟล์ที่อ่าน/แก้ไปแล้วในรอบนี้ — Edit พังเองถ้าไม่ตรง
4. โหลดสกิลเฉพาะที่ตรงพาธที่แตะ (ตาราง `AGENTS.md`) — ไม่ไล่อ่านทุกสกิล
5. ห้ามแตะ: `node_modules/` `.venv/` `__pycache__/` `output/` `data/` `shared/assets/raw_images/` `dist/` `*.lock` `package-lock.json`

## รันคำสั่ง

- ตัด output: `| tail -n 30` · `grep -E "FAIL|Error|Traceback" -A5` · `npm test --silent` · `git diff --stat`
- ห้าม `ls -R` `tree` ทั้ง repo — ใช้ `ls <dir>` หรือ `find <dir> -name '*.py' -newer ...`
- tool call ที่ไม่พึ่งกันส่งรอบเดียว

## แก้

- Edit จุดเล็ก — ไม่ Write ทับทั้งไฟล์ที่มีอยู่
- แก้เฉพาะขอบเขตงาน ไม่รีแฟกเตอร์ข้างเคียง
- subagent ใช้เฉพาะค้นกว้างหลายโฟลเดอร์ — ส่งต่อแล้วห้ามทำซ้ำเอง

## ตอบ

- ตาม `skills/caveman-reply` — ผล + สิ่งที่ยังไม่ได้ตรวจ
- ห้ามแปะโค้ดที่แก้แล้วกลับมา ห้ามเล่า diff ทีละบรรทัด — ให้พาธ `file:line`
- เอกสาร: ลิงก์ไปของเดิม ไม่คัดลอกซ้ำ
