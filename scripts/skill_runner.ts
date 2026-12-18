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
