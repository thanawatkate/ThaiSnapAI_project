---
name: test-verify
description: >-
  Prove a change is correct with the right test at the right layer, then run
  the cheapest checks first. Use after any code change, bug fix, or when asked
  to write/run tests in ThaiSnapAI or aihubproject.
---

# Test & verify

งานไม่จบจนกว่า**รันเทสจริงแล้วผ่าน** — ห้ามบอกว่าผ่านถ้าไม่ได้รัน

## หลัก

1. บั๊ก → เขียนเทสที่ **fail ก่อน** (จำลองอาการ) → แก้ → เทสเดิมผ่าน
2. ฟีเจอร์ → อย่างน้อย 3 เคส: ปกติ · ขอบ · ผิดพลาด
3. ทดสอบ**พฤติกรรม** (input → output/ผลข้างเคียง) ไม่ทดสอบไส้ใน
4. assert ค่าเฉพาะเจาะจง — ไม่ใช่แค่ `is not None` / ไม่ throw
5. เทสเร็วต้องไม่ใช้ network · ไม่โหลดโมเดล (`skills/cutout-warmup`) · ไม่ `sleep` · ใช้ `tempfile` · ผลซ้ำได้ทุกครั้ง

## เคสขอบที่ต้องคิด

ว่าง · 1 ชิ้น · หลายชิ้น · ภาษาไทย/emoji · ไฟล์หาย/เสีย · รูปใหญ่/โปร่งใส · รันซ้ำ (idempotent) · ฮับล่ม → fallback · ค่า None จาก API

## เทสอยู่ที่ไหน

| แตะ | เทส | รัน |
|-----|-----|-----|
| `backend/core` | ฟังก์ชัน `test_<area>() -> bool` ใน `tests/test_quick.py` + ลงทะเบียนใน `run_all_tests()` · port ใช้ fake | `python tests/test_quick.py` |
| `backend/infra` | ไฟล์จริงใน tmp dir · network → `tests/test_integration.py` เท่านั้น | ตามไฟล์ |
| `backend/api/routes` | `fastapi.testclient.TestClient(create_app())` — status + body | `python tests/test_quick.py` |
| `frontend/adapters/web` | ตรรกะล้วนแยกฟังก์ชันแล้วเทสตรง · หน้า: `streamlit.testing.v1.AppTest` | + ตรวจจอจริง (ด้านล่าง) |
| `aihubproject/src` | `*.test.ts` ข้างไฟล์ ใช้ `node:test` + `node:assert/strict` | `npm test --silent && npm run typecheck` |

รันจาก `ThaiSnapAI/` ด้วย `.venv/bin/python` ถ้ามี · มี agent อื่นทำงานพร้อมกัน → ใช้ไฟล์เทสของงานตัวเอง `tests/test_<งาน>.py` แทนแก้ `test_quick.py`

## ลำดับรัน (ถูก → แพง)

1. `python -m py_compile <ไฟล์ที่แก้>` / `npm run typecheck`
2. `python tests/test_quick.py 2>&1 | tail -n 25`
3. ไฟล์เทสที่เกี่ยว
4. integration — เฉพาะแตะ scraper และมี network

พังขั้นไหนหยุดแก้ขั้นนั้นก่อน

## งาน UI

เทสอัตโนมัติจับกะพริบไม่ได้ — เปิด `./scripts/dev.sh` แล้วทำงานหลักจริง 1 รอบ ตาม Verify ใน `skills/no-image-flicker` และ checklist `ThaiSnapAI/AGENTS.md` §4 «ก่อนส่งงานที่แตะ UI» · ตรวจ ~375px และ ~1280px

## รายงาน

```
เทส: ผ่าน 41/41 (`python tests/test_quick.py`) · เพิ่ม test_xxx
ยังไม่ได้ตรวจ: จอจริง / integration (ไม่มี network)
```
