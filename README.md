# Quản lý Giấy phép môi trường và phân loại xử lý chất thải nguy hại

> **Nhóm chuyên môn:** Sản xuất, Chất lượng, ISO & An toàn | **Kho độc lập:** `vbc-official/mfg-environmental-permit-waste` | **Giấy phép:** MIT

Thiết lập hệ thống tuân thủ pháp luật môi trường tại nhà máy: phân loại tại nguồn chất thải rắn thông thường - công nghiệp - nguy hại (CTNH), quản lý kho lưu giữ, chứng từ chuyển giao và báo cáo công tác bảo vệ môi trường định kỳ.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quản lý Giấy phép môi trường và phân loại xử lý chất thải nguy hại** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Nhà máy cần rà soát hồ sơ Giấy phép môi trường (GPMT), quan trắc nước thải/khí thải định kỳ và phòng ngừa rủi ro bị xử phạt vi phạm hành chính về môi trường.
- Bộ phận HSE cần chuẩn hóa quy trình phân loại, dán nhãn mã CTNH, bố trí kho chứa tạm và ký hợp đồng chuyển giao với đơn vị có chức năng.
- Cần lập Báo cáo công tác bảo vệ môi trường hằng năm và hồ sơ ứng phó sự cố tràn đổ hóa chất/chất thải.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `mfg-environmental-permit-waste` để thực hiện: Quản lý Giấy phép môi trường và phân loại xử lý chất thải nguy hại."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quản lý Giấy phép môi trường và phân loại xử lý chất thải nguy hại."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quản lý Giấy phép môi trường và phân loại xử lý chất thải nguy hại."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Bảo vệ môi trường số 72/2020/QH14 và Nghị định 08/2022/NĐ-CP quy định chi tiết một số điều của Luật Bảo vệ môi trường.
- Thông tư 02/2022/TT-BTNMT (sửa đổi bổ sung bởi Thông tư 07/2025/TT-BTNMT hoặc các văn bản hướng dẫn hiện hành) về danh mục mã chất thải nguy hại, mẫu kho chứa và chứng từ CTNH.
- Nghị định 45/2022/NĐ-CP về xử phạt vi phạm hành chính trong lĩnh vực bảo vệ môi trường.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Giấy phép môi trường / ĐTM hiện có** | Nội dung cấp phép về lưu lượng xả thải, điểm xả, thông số khí thải, khối lượng chất thải phát sinh dự kiến và tần suất quan trắc. |
| **Danh mục nguồn thải tại xưởng** | Các loại rác sinh hoạt, phế liệu công nghiệp (giấy, nhựa, sắt thép) và chất thải nguy hại (giẻ lau dính dầu, bóng đèn huỳnh quang, thùng phuy hóa chất, dầu thải, bùn thải). |
| **Hợp đồng và chứng từ thu gom** | Giấy phép môi trường của đơn vị vận chuyển/xử lý CTNH và các liên chứng từ CTNH đã bàn giao. |
| **Kết quả vận hành hệ thống xử lý** | Nhật ký vận hành hệ thống xử lý nước thải (XLNT), khí thải, hóa chất sử dụng và hóa đơn điện/nước của trạm xử lý. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Giấy phép môi trường / ĐTM hiện có": "<Nội dung cấp phép về lưu lượng xả thải, điểm xả,>",
  "Danh mục nguồn thải tại xưởng": "<Các loại rác sinh hoạt, phế liệu công nghiệp (gi>",
  "Hợp đồng và chứng từ thu gom": "<Giấy phép môi trường của đơn vị vận chuyển/xử lý>",
  "Kết quả vận hành hệ thống xử lý": "<Nhật ký vận hành hệ thống xử lý nước thải (XLNT)>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm kê, phân loại chất thải tại nguồn và gán mã CTNH chuẩn
  - Lập danh mục toàn bộ chất thải phát sinh tại từng phân xưởng, phân rõ 3 luồng: Chất thải rắn sinh hoạt, Chất thải rắn công nghiệp thông thường (có thể tái chế/bán phế liệu) và Chất thải nguy hại (CTNH).
  - Tra cứu và gán chính xác Mã CTNH 6 chữ số theo quy định tại Thông tư 02/2022/TT-BTNMT cho từng loại (ví dụ: giẻ lau dính dầu, dầu thải, bao bì cứng thải chứa hóa chất).

### Bước 2: Chuẩn hóa thiết bị thu gom và Kho lưu giữ chất thải nguy hại
  - Bố trí thùng chứa phân loại theo màu sắc/nhãn dán rõ ràng tại xưởng; thùng CTNH phải có nắp đậy kín, dán nhãn cảnh báo và mã CTNH.
  - Thiết kế Kho lưu giữ CTNH đạt chuẩn: có mái che, nền chống thấm, gờ chống tràn (đê bao chứa được >= 110% thể tích thùng chứa lớn nhất đối với chất thải lỏng), phân ngăn tách các loại CTNH không tương thích và có biển cảnh báo.

### Bước 3: Kiểm soát chuyển giao và lưu trữ Chứng từ chất thải nguy hại
  - Kiểm tra năng lực pháp lý của đơn vị thu gom (phạm vi mã CTNH được phép xử lý trong Giấy phép môi trường của họ còn hiệu lực).
  - Cân đo thực tế tại cổng, lập đầy đủ Biên bản bàn giao và Chứng từ CTNH (lưu đủ các liên theo quy định) và không lưu giữ CTNH quá 01 năm (trừ trường hợp có lý do chính đáng báo cáo cơ quan chức năng).

### Bước 4: Vận hành hệ thống xử lý nước thải/khí thải và quan trắc định kỳ
  - Ghi chép hằng ngày Nhật ký vận hành trạm XLNT/hệ thống xử lý khí thải (lưu lượng đầu vào/ra, lượng điện tiêu thụ, lượng hóa chất châm, lượng bùn thải).
  - Thực hiện lấy mẫu quan trắc chất thải định kỳ đúng tần suất và đủ thông số ghi trong Giấy phép môi trường.

### Bước 5: Lập Báo cáo công tác bảo vệ môi trường hằng năm và diễn tập tràn đổ
  - Tổng hợp số liệu quan trắc và khối lượng chất thải phát sinh cả năm để nộp Báo cáo công tác bảo vệ môi trường trước ngày 15/01 năm kế tiếp (hoặc theo mốc quy định của địa phương).
  - Trang bị bộ ứng cứu tràn đổ (Spill Kit) tại kho hóa chất/kho CTNH và tổ chức diễn tập xử lý sự cố tràn đổ định kỳ.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc chống tràn kho chất thải lỏng/hóa chất: Thể tích đê bao chống tràn (Secondary Containment) >= 110% thể tích bồn/thùng lớn nhất hoặc >= 25% tổng thể tích các thùng chứa.
- Tuyệt đối không trộn lẫn CTNH với rác sinh hoạt hoặc phế liệu công nghiệp thông thường (nếu trộn lẫn thì toàn bộ hỗn hợp phải xử lý như CTNH).
- Mọi hợp đồng xử lý CTNH phải kiểm tra chéo danh mục mã CTNH được phép xử lý trên Giấy phép môi trường của nhà thầu.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Bán vỏ thùng phuy dính hóa chất, dầu nhớt hoặc giẻ lau dính mực in cho vựa ve chai thông thường thay vì chuyển giao đơn vị xử lý CTNH.
- [!] Kho CTNH không có gờ chống tràn, không có rãnh thu gom sự cố hoặc để ngoài trời nắng mưa gây rò rỉ ra cống thoát nước mưa.
- [!] Quên ghi nhật ký vận hành trạm xử lý nước thải hoặc bỏ sót 1-2 chỉ tiêu quan trắc bắt buộc trong Giấy phép môi trường.

### Checklist đầu ra bắt buộc
- [ ] Danh mục phân loại chất thải tại nguồn kèm Mã CTNH 6 chữ số và Sổ theo dõi khối lượng giao nhận.
- [ ] Checklist kiểm tra tiêu chuẩn Kho lưu giữ CTNH và Bộ quy định phân loại rác dán tại xưởng.
- [ ] Nhật ký vận hành hệ thống xử lý nước thải/khí thải và Lịch theo dõi quan trắc môi trường định kỳ.
- [ ] Báo cáo công tác bảo vệ môi trường hằng năm và Kế hoạch ứng phó sự cố tràn đổ hóa chất.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/mfg-environmental-permit-waste.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\mfg-environmental-permit-waste` (Windows) hoặc `~/.gemini/config/plugins/mfg-environmental-permit-waste` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/mfg-environmental-permit-waste/` vào `.agents/skills/mfg-environmental-permit-waste` hoặc `.claude/skills/mfg-environmental-permit-waste`.

### Cấu trúc tệp trong Repository
```text
mfg-environmental-permit-waste/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/mfg-environmental-permit-waste/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
