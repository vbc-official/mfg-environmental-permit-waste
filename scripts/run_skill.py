#!/usr/bin/env python3
"""Python runner and input validator for mfg-environmental-permit-waste."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "289",
  "slug": "mfg-environmental-permit-waste",
  "title": "Quản lý Giấy phép môi trường và phân loại xử lý chất thải nguy hại",
  "description": "Thiết lập hệ thống tuân thủ pháp luật môi trường tại nhà máy: phân loại tại nguồn chất thải rắn thông thường - công nghiệp - nguy hại (CTNH), quản lý kho lưu giữ, chứng từ chuyển giao và báo cáo công tác bảo vệ môi trường định kỳ.",
  "category": "Sản xuất, Chất lượng, ISO & An toàn",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Giấy phép môi trường / ĐTM hiện có",
      "detail": "Nội dung cấp phép về lưu lượng xả thải, điểm xả, thông số khí thải, khối lượng chất thải phát sinh dự kiến và tần suất quan trắc."
    },
    {
      "field": "Danh mục nguồn thải tại xưởng",
      "detail": "Các loại rác sinh hoạt, phế liệu công nghiệp (giấy, nhựa, sắt thép) và chất thải nguy hại (giẻ lau dính dầu, bóng đèn huỳnh quang, thùng phuy hóa chất, dầu thải, bùn thải)."
    },
    {
      "field": "Hợp đồng và chứng từ thu gom",
      "detail": "Giấy phép môi trường của đơn vị vận chuyển/xử lý CTNH và các liên chứng từ CTNH đã bàn giao."
    },
    {
      "field": "Kết quả vận hành hệ thống xử lý",
      "detail": "Nhật ký vận hành hệ thống xử lý nước thải (XLNT), khí thải, hóa chất sử dụng và hóa đơn điện/nước của trạm xử lý."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm kê, phân loại chất thải tại nguồn và gán mã CTNH chuẩn",
      "actions": [
        "Lập danh mục toàn bộ chất thải phát sinh tại từng phân xưởng, phân rõ 3 luồng: Chất thải rắn sinh hoạt, Chất thải rắn công nghiệp thông thường (có thể tái chế/bán phế liệu) và Chất thải nguy hại (CTNH).",
        "Tra cứu và gán chính xác Mã CTNH 6 chữ số theo quy định tại Thông tư 02/2022/TT-BTNMT cho từng loại (ví dụ: giẻ lau dính dầu, dầu thải, bao bì cứng thải chứa hóa chất)."
      ]
    },
    {
      "stepTitle": "Chuẩn hóa thiết bị thu gom và Kho lưu giữ chất thải nguy hại",
      "actions": [
        "Bố trí thùng chứa phân loại theo màu sắc/nhãn dán rõ ràng tại xưởng; thùng CTNH phải có nắp đậy kín, dán nhãn cảnh báo và mã CTNH.",
        "Thiết kế Kho lưu giữ CTNH đạt chuẩn: có mái che, nền chống thấm, gờ chống tràn (đê bao chứa được >= 110% thể tích thùng chứa lớn nhất đối với chất thải lỏng), phân ngăn tách các loại CTNH không tương thích và có biển cảnh báo."
      ]
    },
    {
      "stepTitle": "Kiểm soát chuyển giao và lưu trữ Chứng từ chất thải nguy hại",
      "actions": [
        "Kiểm tra năng lực pháp lý của đơn vị thu gom (phạm vi mã CTNH được phép xử lý trong Giấy phép môi trường của họ còn hiệu lực).",
        "Cân đo thực tế tại cổng, lập đầy đủ Biên bản bàn giao và Chứng từ CTNH (lưu đủ các liên theo quy định) và không lưu giữ CTNH quá 01 năm (trừ trường hợp có lý do chính đáng báo cáo cơ quan chức năng)."
      ]
    },
    {
      "stepTitle": "Vận hành hệ thống xử lý nước thải/khí thải và quan trắc định kỳ",
      "actions": [
        "Ghi chép hằng ngày Nhật ký vận hành trạm XLNT/hệ thống xử lý khí thải (lưu lượng đầu vào/ra, lượng điện tiêu thụ, lượng hóa chất châm, lượng bùn thải).",
        "Thực hiện lấy mẫu quan trắc chất thải định kỳ đúng tần suất và đủ thông số ghi trong Giấy phép môi trường."
      ]
    },
    {
      "stepTitle": "Lập Báo cáo công tác bảo vệ môi trường hằng năm và diễn tập tràn đổ",
      "actions": [
        "Tổng hợp số liệu quan trắc và khối lượng chất thải phát sinh cả năm để nộp Báo cáo công tác bảo vệ môi trường trước ngày 15/01 năm kế tiếp (hoặc theo mốc quy định của địa phương).",
        "Trang bị bộ ứng cứu tràn đổ (Spill Kit) tại kho hóa chất/kho CTNH và tổ chức diễn tập xử lý sự cố tràn đổ định kỳ."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc chống tràn kho chất thải lỏng/hóa chất: Thể tích đê bao chống tràn (Secondary Containment) >= 110% thể tích bồn/thùng lớn nhất hoặc >= 25% tổng thể tích các thùng chứa.",
    "Tuyệt đối không trộn lẫn CTNH với rác sinh hoạt hoặc phế liệu công nghiệp thông thường (nếu trộn lẫn thì toàn bộ hỗn hợp phải xử lý như CTNH).",
    "Mọi hợp đồng xử lý CTNH phải kiểm tra chéo danh mục mã CTNH được phép xử lý trên Giấy phép môi trường của nhà thầu."
  ],
  "pitfalls": [
    "Bán vỏ thùng phuy dính hóa chất, dầu nhớt hoặc giẻ lau dính mực in cho vựa ve chai thông thường thay vì chuyển giao đơn vị xử lý CTNH.",
    "Kho CTNH không có gờ chống tràn, không có rãnh thu gom sự cố hoặc để ngoài trời nắng mưa gây rò rỉ ra cống thoát nước mưa.",
    "Quên ghi nhật ký vận hành trạm xử lý nước thải hoặc bỏ sót 1-2 chỉ tiêu quan trắc bắt buộc trong Giấy phép môi trường."
  ],
  "checklist": [
    "Danh mục phân loại chất thải tại nguồn kèm Mã CTNH 6 chữ số và Sổ theo dõi khối lượng giao nhận.",
    "Checklist kiểm tra tiêu chuẩn Kho lưu giữ CTNH và Bộ quy định phân loại rác dán tại xưởng.",
    "Nhật ký vận hành hệ thống xử lý nước thải/khí thải và Lịch theo dõi quan trắc môi trường định kỳ.",
    "Báo cáo công tác bảo vệ môi trường hằng năm và Kế hoạch ứng phó sự cố tràn đổ hóa chất."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
