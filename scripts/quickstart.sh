#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="289"
SKILL_SLUG="mfg-environmental-permit-waste"
REPO_URL="https://github.com/vbc-official/mfg-environmental-permit-waste.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Giấy phép môi trường / ĐTM hiện có" "Nội dung cấp phép về lưu lượng xả thải, điểm xả, thông số khí thải, khối lượng chất thải phát sinh dự kiến và tần suất quan trắc."
  printf '  - %s: %s\n' "Danh mục nguồn thải tại xưởng" "Các loại rác sinh hoạt, phế liệu công nghiệp (giấy, nhựa, sắt thép) và chất thải nguy hại (giẻ lau dính dầu, bóng đèn huỳnh quang, thùng phuy hóa chất, dầu thải, bùn thải)."
  printf '  - %s: %s\n' "Hợp đồng và chứng từ thu gom" "Giấy phép môi trường của đơn vị vận chuyển/xử lý CTNH và các liên chứng từ CTNH đã bàn giao."
  printf '  - %s: %s\n' "Kết quả vận hành hệ thống xử lý" "Nhật ký vận hành hệ thống xử lý nước thải (XLNT), khí thải, hóa chất sử dụng và hóa đơn điện/nước của trạm xử lý."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Danh mục phân loại chất thải tại nguồn kèm Mã CTNH 6 chữ số và Sổ theo dõi khối lượng giao nhận."
  printf '%s\n' "2. [ ] Checklist kiểm tra tiêu chuẩn Kho lưu giữ CTNH và Bộ quy định phân loại rác dán tại xưởng."
  printf '%s\n' "3. [ ] Nhật ký vận hành hệ thống xử lý nước thải/khí thải và Lịch theo dõi quan trắc môi trường định kỳ."
  printf '%s\n' "4. [ ] Báo cáo công tác bảo vệ môi trường hằng năm và Kế hoạch ứng phó sự cố tràn đổ hóa chất."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm kê, phân loại chất thải tại nguồn và gán mã CTNH chuẩn"
  printf '   - %s\n' "Lập danh mục toàn bộ chất thải phát sinh tại từng phân xưởng, phân rõ 3 luồng: Chất thải rắn sinh hoạt, Chất thải rắn công nghiệp thông thường (có thể tái chế/bán phế liệu) và Chất thải nguy hại (CTNH)."
  printf '   - %s\n' "Tra cứu và gán chính xác Mã CTNH 6 chữ số theo quy định tại Thông tư 02/2022/TT-BTNMT cho từng loại (ví dụ: giẻ lau dính dầu, dầu thải, bao bì cứng thải chứa hóa chất)."
  printf '%s\n' "2. Chuẩn hóa thiết bị thu gom và Kho lưu giữ chất thải nguy hại"
  printf '   - %s\n' "Bố trí thùng chứa phân loại theo màu sắc/nhãn dán rõ ràng tại xưởng; thùng CTNH phải có nắp đậy kín, dán nhãn cảnh báo và mã CTNH."
  printf '   - %s\n' "Thiết kế Kho lưu giữ CTNH đạt chuẩn: có mái che, nền chống thấm, gờ chống tràn (đê bao chứa được >= 110% thể tích thùng chứa lớn nhất đối với chất thải lỏng), phân ngăn tách các loại CTNH không tương thích và có biển cảnh báo."
  printf '%s\n' "3. Kiểm soát chuyển giao và lưu trữ Chứng từ chất thải nguy hại"
  printf '   - %s\n' "Kiểm tra năng lực pháp lý của đơn vị thu gom (phạm vi mã CTNH được phép xử lý trong Giấy phép môi trường của họ còn hiệu lực)."
  printf '   - %s\n' "Cân đo thực tế tại cổng, lập đầy đủ Biên bản bàn giao và Chứng từ CTNH (lưu đủ các liên theo quy định) và không lưu giữ CTNH quá 01 năm (trừ trường hợp có lý do chính đáng báo cáo cơ quan chức năng)."
  printf '%s\n' "4. Vận hành hệ thống xử lý nước thải/khí thải và quan trắc định kỳ"
  printf '   - %s\n' "Ghi chép hằng ngày Nhật ký vận hành trạm XLNT/hệ thống xử lý khí thải (lưu lượng đầu vào/ra, lượng điện tiêu thụ, lượng hóa chất châm, lượng bùn thải)."
  printf '   - %s\n' "Thực hiện lấy mẫu quan trắc chất thải định kỳ đúng tần suất và đủ thông số ghi trong Giấy phép môi trường."
  printf '%s\n' "5. Lập Báo cáo công tác bảo vệ môi trường hằng năm và diễn tập tràn đổ"
  printf '   - %s\n' "Tổng hợp số liệu quan trắc và khối lượng chất thải phát sinh cả năm để nộp Báo cáo công tác bảo vệ môi trường trước ngày 15/01 năm kế tiếp (hoặc theo mốc quy định của địa phương)."
  printf '   - %s\n' "Trang bị bộ ứng cứu tràn đổ (Spill Kit) tại kho hóa chất/kho CTNH và tổ chức diễn tập xử lý sự cố tràn đổ định kỳ."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Nguyên tắc chống tràn kho chất thải lỏng/hóa chất: Thể tích đê bao chống tràn (Secondary Containment) >= 110% thể tích bồn/thùng lớn nhất hoặc >= 25% tổng thể tích các thùng chứa."
  printf '  * %s\n' "Tuyệt đối không trộn lẫn CTNH với rác sinh hoạt hoặc phế liệu công nghiệp thông thường (nếu trộn lẫn thì toàn bộ hỗn hợp phải xử lý như CTNH)."
  printf '  * %s\n' "Mọi hợp đồng xử lý CTNH phải kiểm tra chéo danh mục mã CTNH được phép xử lý trên Giấy phép môi trường của nhà thầu."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
