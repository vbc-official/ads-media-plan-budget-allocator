#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="145"
SKILL_SLUG="ads-media-plan-budget-allocator"
REPO_URL="https://github.com/vbc-official/ads-media-plan-budget-allocator.git"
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
  printf '  - %s: %s\n' "Mục tiêu doanh thu & Ngân sách tổng" "Mục tiêu doanh thu tháng/quý (VND), tổng ngân sách Ads dự kiến hoặc tỷ lệ % chi phí Ads/Doanh thu tối đa (CIR mục tiêu)."
  printf '  - %s: %s\n' "Cơ cấu tài chính sản phẩm" "Giá trị đơn hàng trung bình (AOV), Biên lợi nhuận gộp (%), Tỷ lệ hủy/hoàn hàng, Chi phí vận chuyển & đóng gói."
  printf '  - %s: %s\n' "Dữ liệu lịch sử từng kênh" "CPC, CTR, CR, CPA, ROAS trung bình của từng kênh đang chạy trong 3 tháng gần nhất."
  printf '  - %s: %s\n' "Mục tiêu chiến dịch & Thời điểm" "Ra mắt sản phẩm mới, duy trì tăng trưởng (Always-on), hay đẩy hàng mùa cao điểm."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng Media Plan chi tiết theo tháng/tuần (Ngân sách, CPM, CTR, CPC, CR, Orders/Leads, CPA, Revenue, MER từng kênh)."
  printf '%s\n' "2. [ ] Bảng tính điểm hòa vốn (Break-even MER & Max CPA) theo biên lợi nhuận thực tế."
  printf '%s\n' "3. [ ] Kịch bản phân bổ ngân sách 70-20-10 và quy tắc điều chuyển ngân sách giữa các kênh."
  printf '%s\n' "4. [ ] Checklist rà soát năng lực vận hành (Tồn kho, Đội Sale/CSKH, Kho Creative) tương ứng với ngân sách dự kiến."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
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
