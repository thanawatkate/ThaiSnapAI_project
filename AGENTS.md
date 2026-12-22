# Agent instructions

## อ่านเสมอ (สั้น)

- `skills/caveman-reply/SKILL.md`
- `skills/token-lean/SKILL.md`

## อ่านเมื่องานตรงเงื่อนไขเท่านั้น (ประหยัด token)

| สกิล | อ่านเมื่อ |
|------|-----------|
| `skills/thaisnap-dev/SKILL.md` | แตะ `ThaiSnapAI/` — รัน/ฟีเจอร์แอป |
| `skills/aihub-dev/SKILL.md` | แตะ `aihubproject/` |
| `skills/clean-arch/SKILL.md` | เพิ่ม usecase / port / adapter / route หรือย้ายโค้ดข้ามชั้น |
| `skills/test-verify/SKILL.md` | แก้โค้ดใดๆ เสร็จ · เขียน/รันเทส |
| `skills/doc-easy/SKILL.md` | แตะ `docs/` README CHANGELOG หรือวิธีใช้เปลี่ยน |
| `skills/natural-ux/SKILL.md` | เพิ่ม/แก้หน้าจอ dialog flow ข้อความ ปุ่ม |
| `skills/scraper-safe/SKILL.md` | scraper / นำเข้าสินค้า / ดาวน์โหลดรูป |
| `skills/submodule-sync/SKILL.md` | อัปเดต submodule / `.gitmodules` |
| `skills/manual-select-gestures/SKILL.md` | `clip_image_picker.py` แคนวาส lasso |
| `skills/dialog-action-edges/SKILL.md` | ปุ่มท้าย `st.dialog` / วิซาร์ด |
| `skills/no-image-flicker/SKILL.md` | แตะแคนวาส `st.image` `st.rerun` remount แกลเลอรี |
| `skills/lazy-thumbs/SKILL.md` | รูปย่อในรายการ/แกลเลอรี `zoomable_image` |
| `skills/diecut-show-new/SKILL.md` | ไดคัท `product_crop` `latest_path` |
| `skills/cutout-warmup/SKILL.md` | FastAPI lifespan rembg `/health` |

## ลำดับความสำคัญของสกิล (superpowers)

ปลั๊กอิน `superpowers` (obra) เปิดไว้ใน `.claude/settings.json` — ใช้ได้ แต่ถ้าคำสั่งขัดกัน ให้เชื่อตามลำดับนี้:

1. คำสั่งผู้ใช้ในแชต
2. `AGENTS.md` (ไฟล์นี้)
3. สกิลโปรเจกต์ `skills/` (เช่น `test-verify` `clean-arch` `token-lean`)
4. สกิล superpowers

ตัวอย่าง: superpowers สั่ง TDD/เขียนแผนยาว แต่ `test-verify` หรือ `token-lean` สั่งต่างออกไป → ทำตามสกิลโปรเจกต์ · กฎ GitHub Actions ด้านล่างห้ามข้ามเด็ดขาด

## ทีม agent (`.claude/agents/`)

| agent | โมเดล | เจ้าของพาธ |
|-------|-------|-----------|
| `scout` | haiku | อ่านอย่างเดียว — หาไฟล์ |
| `backend` | sonnet | `ThaiSnapAI/backend` `ThaiSnapAI/shared` |
| `ui` | sonnet | `ThaiSnapAI/frontend` |
| `hub` | sonnet | `aihubproject/` |
| `tester` | sonnet | ไฟล์เทสเท่านั้น |
| `docs` | haiku | `docs/` README CHANGELOG |
| `fullstack` | sonnet | งานเล็กข้ามชั้น ทั้ง repo |

## การแจกงาน (เธรดหลัก)

1. งาน ≤3 ไฟล์ ทำเอง — ไม่แจก (เปิด agent มีค่าโหลดบริบท)
2. ไม่รู้ว่าแตะไฟล์ไหน → `scout` ก่อน
3. แจกตามเจ้าของพาธ ส่ง**พร้อมกันในข้อความเดียว** ครั้งละ ≤4 ตัว · ห้ามสองตัวแก้ไฟล์เดียวกัน
4. งานข้าม backend↔ui: เธรดหลักกำหนด contract (route · request · response) ใส่บรีฟทั้งสองฝั่ง → ทำขนานได้
5. บรีฟ = เป้าหมาย · พาธ/`file:line` จาก scout · contract · เกณฑ์เสร็จ — ไม่ใส่ประวัติแชต ไม่ใส่เนื้อหาสกิล
6. `tester` + `docs` ตามหลังโค้ดเสร็จ (หรือขนานถ้า contract นิ่ง)
7. งานอิสระหลายงาน (คนละพาธ) แจกขนานได้เลย เช่น bug UI + migration ฮับ + แก้คู่มือ
8. ผลที่ได้กลับมาสรุปให้ผู้ใช้สั้นๆ — ห้ามทำซ้ำงานที่แจกไปแล้ว

## GitHub Actions — ห้ามเกินโควต้าฟรี (บังคับ)

ทุก agent ห้ามทำให้ใช้นาที Actions เกินโควต้าฟรีของบัญชี — ถ้าเกินจะเสียเงิน

1. **CI หลักคือในเครื่อง** — `bash script/ci_local.sh` (ทั้งคู่) · `thaisnap` / `aihub` เฉพาะตัว · ต้องผ่านก่อน push/merge ทุกครั้ง · GitHub Actions เป็นแค่ตัวเสริม (รันไม่ได้ก็ใช้ผลในเครื่อง)
2. **runner ใช้ `ubuntu-latest` เท่านั้น** — ห้าม macOS/Windows (นาทีละหลายเท่า) · ห้าม `matrix` หลายเวอร์ชัน
3. **ห้ามเพิ่ม trigger** ที่ทำให้รันบ่อยขึ้น: `schedule` · `push` ทุก branch · `pull_request_target` · aihubproject รันมือ (`workflow_dispatch`) เท่านั้น
4. **ทุก job ต้องมี `timeout-minutes`** (≤15) และ workflow ต้องมี `concurrency: cancel-in-progress: true`
5. **ข้ามเมื่อแก้แต่เอกสาร** — `paths-ignore` สำหรับ `docs/**` `**/*.md`
6. **ห้าม re-run วน** — CI ล้ม: อ่าน log (`gh run view --log-failed`) แก้ในเครื่อง ผ่านแล้วค่อย push ครั้งเดียว · ห้าม `gh run rerun` ซ้ำเกิน 1 ครั้ง
7. **ก่อนสั่งรัน/เพิ่ม workflow** ดูยอดใช้เดือนนี้ที่ GitHub → Settings → Billing — ใกล้เต็ม (≥80%) ให้หยุดแล้วถามผู้ใช้
8. **แก้ไฟล์ใน `.github/workflows/`** ต้องบอกผู้ใช้ทุกครั้งว่าจะใช้นาทีเพิ่มหรือลด

