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
  "id": "264",
  "slug": "xnk-onspot-import-export",
  "title": "Thực hiện thủ tục xuất nhập khẩu tại chỗ đúng quy định thuế và hải quan",
  "description": "Hướng dẫn quy trình khai báo hải quan, phát hành hóa đơn và áp dụng thuế suất GTGT 0% cho giao dịch Xuất nhập khẩu tại chỗ (XNK tại chỗ) giữa doanh nghiệp nội địa, DNCX và thương nhân nước ngoài.",
  "category": "Xuất Nhập Khẩu, Hải quan & Logistics",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Cấu trúc 3 bên tham gia",
      "detail": "Bên xuất khẩu tại chỗ (VN), Bên nhập khẩu tại chỗ (VN/DNCX), và Thương nhân nước ngoài chỉ định giao nhận."
    },
    {
      "field": "Kiểm tra hiện diện thương mại",
      "detail": "Xác minh thương nhân nước ngoài có văn phòng đại diện, chi nhánh hay hiện diện tại Việt Nam hay không."
    },
    {
      "field": "Hợp đồng mua bán / gia công",
      "detail": "Hợp đồng xuất khẩu có điều khoản chỉ định giao hàng tại Việt Nam và Hợp đồng nhập khẩu tương ứng."
    },
    {
      "field": "Hình thức thanh toán",
      "detail": "Chứng từ thanh toán qua ngân hàng bằng ngoại tệ tự do chuyển đổi hoặc theo quy định ngoại hối."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra tính hợp pháp của mô hình XNK tại chỗ",
      "actions": [
        "Xác định giao dịch thuộc trường hợp nào tại Điều 35 Nghị định 08/2015/NĐ-CP (hàng gia công; hàng mua bán giữa DN nội địa với DNCX; hàng mua bán giữa DN VN với thương nhân nước ngoài không có hiện diện tại VN).",
        "Nếu thương nhân nước ngoài có hiện diện tại VN (không thuộc trường hợp DNCX/khu phi thuế quan), cảnh báo rủi ro không được làm XNK tại chỗ."
      ]
    },
    {
      "stepTitle": "Thực hiện mở Tờ khai xuất khẩu tại chỗ trước",
      "actions": [
        "Bên xuất khẩu khai tờ khai xuất khẩu tại chỗ (mã loại hình B11, E52, E62...) và ghi rõ tên DN nhập khẩu tại chỗ, số hợp đồng chỉ định giao hàng.",
        "Hoàn tất thông quan tờ khai xuất khẩu tại chỗ trước khi giao hàng (hoặc theo đúng trình tự quy định)."
      ]
    },
    {
      "stepTitle": "Thực hiện mở Tờ khai nhập khẩu tại chỗ trong thời hạn 15 ngày",
      "actions": [
        "Bên nhập khẩu tại chỗ mở tờ khai nhập khẩu (A11, A12, E21, E31, A42...) trong vòng tối đa 15 ngày làm việc kể từ ngày thông quan tờ khai xuất khẩu.",
        "Khai báo đúng số tờ khai xuất khẩu đối ứng vào hệ thống VNACCS."
      ]
    },
    {
      "stepTitle": "Phát hành Hóa đơn và hoàn tất điều kiện hoàn thuế GTGT 0%",
      "actions": [
        "Lập hóa đơn thương mại (Commercial Invoice) hoặc Hóa đơn GTGT điện tử theo đúng quy định thuế hiện hành (chú ý phân biệt quy định giữa xuất khẩu thông thường và bán vào khu phi thuế quan/DNCX).",
        "Thu thập đủ bộ chứng từ thanh toán không dùng tiền mặt qua ngân hàng để chứng minh đủ điều kiện thuế suất 0%."
      ]
    },
    {
      "stepTitle": "Xác nhận hoàn tất giao nhận và lưu hồ sơ",
      "actions": [
        "Lưu giữ Biên bản giao nhận hàng hóa có ký xác nhận của 2 bên tại Việt Nam, Tờ khai xuất - nhập đã thông quan và chứng từ thanh toán.",
        "Đối chiếu định kỳ với kế toán thuế để đảm bảo kê khai đúng doanh thu xuất khẩu và hồ sơ hoàn thuế GTGT."
      ]
    }
  ],
  "rules": [
    "Thời hạn vàng: Bên nhập khẩu tại chỗ PHẢI đăng ký tờ khai nhập khẩu trong vòng 15 ngày làm việc kể từ ngày thông quan tờ khai xuất khẩu tại chỗ.",
    "Bên xuất khẩu tại chỗ chỉ được đưa hàng vào giao sau khi hoàn tất thủ tục hải quan theo quy định.",
    "Để hưởng VAT 0%, bắt buộc phải có đủ 4 yếu tố: Hợp đồng, Tờ khai hải quan đã thông quan, Chứng từ thanh toán qua ngân hàng, Hóa đơn hợp lệ."
  ],
  "pitfalls": [
    "Giao hàng trước rồi mới mở tờ khai xuất - nhập tại chỗ, hoặc bên nhập khẩu quên mở tờ khai quá hạn 15 ngày làm việc dẫn đến bị xử phạt và hủy tờ khai xuất.",
    "Thương nhân nước ngoài có chi nhánh/công ty con hoặc hiện diện tại Việt Nam nhưng vẫn khai XNK tại chỗ theo điểm c Khoản 1 Điều 35, dẫn đến rủi ro bị bác tờ khai và truy thu thuế GTGT 10%.",
    "Thanh toán bù trừ hoặc thanh toán bằng tiền mặt/tài khoản cá nhân làm mất quyền khấu trừ, hoàn thuế GTGT đầu vào."
  ],
  "checklist": [
    "Sơ đồ luồng hàng, luồng tiền và luồng chứng từ 3 bên cho giao dịch XNK tại chỗ.",
    "Checklist kiểm tra điều kiện thương nhân nước ngoài và hiện diện tại Việt Nam.",
    "Trình tự phối hợp thời gian (15 ngày) giữa Bên xuất và Bên nhập.",
    "Danh mục chứng từ bảo vệ thuế suất GTGT 0% khi quyết toán thuế."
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
