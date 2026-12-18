#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="264"
SKILL_SLUG="xnk-onspot-import-export"
REPO_URL="https://github.com/vbc-official/xnk-onspot-import-export.git"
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
  printf '  - %s: %s\n' "Cấu trúc 3 bên tham gia" "Bên xuất khẩu tại chỗ (VN), Bên nhập khẩu tại chỗ (VN/DNCX), và Thương nhân nước ngoài chỉ định giao nhận."
  printf '  - %s: %s\n' "Kiểm tra hiện diện thương mại" "Xác minh thương nhân nước ngoài có văn phòng đại diện, chi nhánh hay hiện diện tại Việt Nam hay không."
  printf '  - %s: %s\n' "Hợp đồng mua bán / gia công" "Hợp đồng xuất khẩu có điều khoản chỉ định giao hàng tại Việt Nam và Hợp đồng nhập khẩu tương ứng."
  printf '  - %s: %s\n' "Hình thức thanh toán" "Chứng từ thanh toán qua ngân hàng bằng ngoại tệ tự do chuyển đổi hoặc theo quy định ngoại hối."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Sơ đồ luồng hàng, luồng tiền và luồng chứng từ 3 bên cho giao dịch XNK tại chỗ."
  printf '%s\n' "2. [ ] Checklist kiểm tra điều kiện thương nhân nước ngoài và hiện diện tại Việt Nam."
  printf '%s\n' "3. [ ] Trình tự phối hợp thời gian (15 ngày) giữa Bên xuất và Bên nhập."
  printf '%s\n' "4. [ ] Danh mục chứng từ bảo vệ thuế suất GTGT 0% khi quyết toán thuế."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm tra tính hợp pháp của mô hình XNK tại chỗ"
  printf '   - %s\n' "Xác định giao dịch thuộc trường hợp nào tại Điều 35 Nghị định 08/2015/NĐ-CP (hàng gia công; hàng mua bán giữa DN nội địa với DNCX; hàng mua bán giữa DN VN với thương nhân nước ngoài không có hiện diện tại VN)."
  printf '   - %s\n' "Nếu thương nhân nước ngoài có hiện diện tại VN (không thuộc trường hợp DNCX/khu phi thuế quan), cảnh báo rủi ro không được làm XNK tại chỗ."
  printf '%s\n' "2. Thực hiện mở Tờ khai xuất khẩu tại chỗ trước"
  printf '   - %s\n' "Bên xuất khẩu khai tờ khai xuất khẩu tại chỗ (mã loại hình B11, E52, E62...) và ghi rõ tên DN nhập khẩu tại chỗ, số hợp đồng chỉ định giao hàng."
  printf '   - %s\n' "Hoàn tất thông quan tờ khai xuất khẩu tại chỗ trước khi giao hàng (hoặc theo đúng trình tự quy định)."
  printf '%s\n' "3. Thực hiện mở Tờ khai nhập khẩu tại chỗ trong thời hạn 15 ngày"
  printf '   - %s\n' "Bên nhập khẩu tại chỗ mở tờ khai nhập khẩu (A11, A12, E21, E31, A42...) trong vòng tối đa 15 ngày làm việc kể từ ngày thông quan tờ khai xuất khẩu."
  printf '   - %s\n' "Khai báo đúng số tờ khai xuất khẩu đối ứng vào hệ thống VNACCS."
  printf '%s\n' "4. Phát hành Hóa đơn và hoàn tất điều kiện hoàn thuế GTGT 0%"
  printf '   - %s\n' "Lập hóa đơn thương mại (Commercial Invoice) hoặc Hóa đơn GTGT điện tử theo đúng quy định thuế hiện hành (chú ý phân biệt quy định giữa xuất khẩu thông thường và bán vào khu phi thuế quan/DNCX)."
  printf '   - %s\n' "Thu thập đủ bộ chứng từ thanh toán không dùng tiền mặt qua ngân hàng để chứng minh đủ điều kiện thuế suất 0%."
  printf '%s\n' "5. Xác nhận hoàn tất giao nhận và lưu hồ sơ"
  printf '   - %s\n' "Lưu giữ Biên bản giao nhận hàng hóa có ký xác nhận của 2 bên tại Việt Nam, Tờ khai xuất - nhập đã thông quan và chứng từ thanh toán."
  printf '   - %s\n' "Đối chiếu định kỳ với kế toán thuế để đảm bảo kê khai đúng doanh thu xuất khẩu và hồ sơ hoàn thuế GTGT."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Thời hạn vàng: Bên nhập khẩu tại chỗ PHẢI đăng ký tờ khai nhập khẩu trong vòng 15 ngày làm việc kể từ ngày thông quan tờ khai xuất khẩu tại chỗ."
  printf '  * %s\n' "Bên xuất khẩu tại chỗ chỉ được đưa hàng vào giao sau khi hoàn tất thủ tục hải quan theo quy định."
  printf '  * %s\n' "Để hưởng VAT 0%, bắt buộc phải có đủ 4 yếu tố: Hợp đồng, Tờ khai hải quan đã thông quan, Chứng từ thanh toán qua ngân hàng, Hóa đơn hợp lệ."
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
