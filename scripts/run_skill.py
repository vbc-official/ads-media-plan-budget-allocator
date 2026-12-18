#!/usr/bin/env python3
"""Python runner and input validator for ads-media-plan-budget-allocator."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "145",
  "slug": "ads-media-plan-budget-allocator",
  "title": "Lập Media Plan và phân bổ ngân sách đa kênh theo MER/ROAS",
  "description": "Xây dựng kế hoạch truyền thông trả phí (Media Plan) và phân bổ ngân sách đa kênh (Meta, TikTok, Google, Shopee/Lazada, Zalo) theo mô hình phễu TOFU-MOFU-BOFU, tối ưu theo MER tổng thể và ngưỡng lợi nhuận biên.",
  "category": "Quảng cáo Trả phí Đa kênh (Paid Ads & Growth)",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Mục tiêu doanh thu & Ngân sách tổng",
      "detail": "Mục tiêu doanh thu tháng/quý (VND), tổng ngân sách Ads dự kiến hoặc tỷ lệ % chi phí Ads/Doanh thu tối đa (CIR mục tiêu)."
    },
    {
      "field": "Cơ cấu tài chính sản phẩm",
      "detail": "Giá trị đơn hàng trung bình (AOV), Biên lợi nhuận gộp (%), Tỷ lệ hủy/hoàn hàng, Chi phí vận chuyển & đóng gói."
    },
    {
      "field": "Dữ liệu lịch sử từng kênh",
      "detail": "CPC, CTR, CR, CPA, ROAS trung bình của từng kênh đang chạy trong 3 tháng gần nhất."
    },
    {
      "field": "Mục tiêu chiến dịch & Thời điểm",
      "detail": "Ra mắt sản phẩm mới, duy trì tăng trưởng (Always-on), hay đẩy hàng mùa cao điểm."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Tính toán trần chi phí quảng cáo từ Biên lợi nhuận gộp",
      "actions": [
        "Tính Lợi nhuận gộp trước Ads = Doanh thu thuần - Giá vốn - Phí sàn/Thanh toán - Phí vận chuyển/Đóng gói - Tỷ lệ hoàn hàng.",
        "Xác định Break-even MER = 1 / (% Lợi nhuận gộp trước Ads) và Target MER để đảm bảo lợi nhuận ròng sau chi phí cố định."
      ]
    },
    {
      "stepTitle": "Phân bổ ngân sách theo 2 nhóm: Demand Capture vs Demand Generation",
      "actions": [
        "Ưu tiên cấp đủ ngân sách cho kênh Demand Capture (Google Search High-Intent, Shopping, Shopee/Lazada Search) vì đây là tệp có ý định mua cao nhất nhưng bị giới hạn bởi lượng tìm kiếm.",
        "Phân bổ phần ngân sách tăng trưởng vào Demand Generation (Meta Ads, TikTok Ads/GMV Max, YouTube) để mở rộng tệp khách mới và nuôi dưỡng nhu cầu tìm kiếm."
      ]
    },
    {
      "stepTitle": "Chia tỷ trọng ngân sách theo mô hình 70-20-10",
      "actions": [
        "70% cho các kênh/chiến dịch Proven Winners đã chứng minh hiệu quả và mang lại dòng tiền chính.",
        "20% cho Scaling & Testing Creative/Audience mới trên kênh chủ lực; 10% thử nghiệm kênh mới hoặc định dạng mới (LinkedIn, Zalo, Demand Gen)."
      ]
    },
    {
      "stepTitle": "Lập bảng dự phóng KPI (Media Plan Projection) theo từng kênh",
      "actions": [
        "Tính ngược từ Ngân sách kênh -> Impressions (dựa trên CPM) -> Clicks (dựa trên CTR) -> Leads/Orders (dựa trên CR) -> Doanh thu dự kiến.",
        "Xây dựng 3 kịch bản (Bảo thủ - Cơ sở - Lạc quan) để Ban Giám đốc dễ phê duyệt và chuẩn bị tồn kho/nhân sự."
      ]
    },
    {
      "stepTitle": "Thiết lập cơ chế điều chuyển ngân sách linh hoạt (Dynamic Reallocation)",
      "actions": [
        "Rà soát hiệu suất mỗi 7-14 ngày: rút ngân sách từ kênh có Marginal CPA tăng vượt trần sang kênh đang còn dư địa tăng trưởng tốt.",
        "Theo dõi chỉ số MER toàn công ty thay vì khóa cứng ROAS cục bộ của từng kênh đơn lẻ."
      ]
    }
  ],
  "rules": [
    "MER (Marketing Efficiency Ratio) = Tổng Doanh thu toàn công ty (hoặc kênh Online) / Tổng Chi phí Ads đa kênh.",
    "Break-even MER = 1 / Biên lợi nhuận gộp trước Ads. (Ví dụ: Biên gộp 40% -> Break-even MER = 2.5; muốn lãi ròng 15% -> Target MER = 1 / (0.40 - 0.15) = 4.0).",
    "Phân bổ 70-20-10: 70% Core Scaling - 20% Testing/Optimization - 10% Experimental Channels."
  ],
  "pitfalls": [
    "Lập Media Plan nhưng không tính tỷ lệ hủy/hoàn hàng và phí sàn, dẫn đến doanh thu đạt kế hoạch nhưng càng chạy càng lỗ dòng tiền.",
    "Dồn 100% ngân sách vào Google Search nhưng không chạy Meta/TikTok tạo nhu cầu, khiến lượng tìm kiếm nhanh chóng cạn kiệt và CPC tăng phi mã.",
    "Chia ngân sách đều tăm tắp cho 5-6 kênh cùng lúc với số tiền nhỏ giọt, không kênh nào đủ ngưỡng thoát Learning Phase."
  ],
  "checklist": [
    "Bảng Media Plan chi tiết theo tháng/tuần (Ngân sách, CPM, CTR, CPC, CR, Orders/Leads, CPA, Revenue, MER từng kênh).",
    "Bảng tính điểm hòa vốn (Break-even MER & Max CPA) theo biên lợi nhuận thực tế.",
    "Kịch bản phân bổ ngân sách 70-20-10 và quy tắc điều chuyển ngân sách giữa các kênh.",
    "Checklist rà soát năng lực vận hành (Tồn kho, Đội Sale/CSKH, Kho Creative) tương ứng với ngân sách dự kiến."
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
