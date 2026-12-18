#!/usr/bin/env python3
"""Python runner and input validator for xnk-onspot-import-export."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
