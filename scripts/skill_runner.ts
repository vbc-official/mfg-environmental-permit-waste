import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
