---
name: ads-media-plan-budget-allocator
description: >-
  Kích hoạt khi: Doanh nghiệp lập kế hoạch ngân sách Marketing theo tháng/quý/năm hoặc cho chiến dịch ra mắt sản phẩm mới, mùa cao điểm (Tết, Black Friday, Double Day). Xây dựng kế hoạch truyền thông trả phí (Media Plan) và phân bổ ngân sách đa kênh (Meta, TikTok, Google, Shopee/Lazada, Zalo) theo mô hình phễu TOFU-MOFU-BOFU, tối ưu theo MER tổng thể và ngưỡng lợi nhuận biên. Đầu ra: Bảng Media Plan chi tiết theo tháng/tuần (Ngân sách, CPM, CTR, CPC, CR, Orders/Leads, CPA, Revenue, MER từng kênh).
---

# Lập Media Plan và phân bổ ngân sách đa kênh theo MER/ROAS

> **Nhóm chuyên môn:** Quảng cáo Trả phí Đa kênh (Paid Ads & Growth) | **Repository:** `vbc-official/ads-media-plan-budget-allocator`

## 1. Khi nào kích hoạt
- Doanh nghiệp lập kế hoạch ngân sách Marketing theo tháng/quý/năm hoặc cho chiến dịch ra mắt sản phẩm mới, mùa cao điểm (Tết, Black Friday, Double Day).
- Cần xác định tỷ trọng ngân sách hợp lý giữa các kênh tạo nhu cầu (Meta, TikTok) và kênh hứng nhu cầu (Google Search, Sàn TMĐT).
- Tăng ngân sách nhưng hiệu quả giảm dần (Diminishing Returns) và cần tính toán lại điểm hòa vốn theo MER (Marketing Efficiency Ratio).

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Khung chỉ số tài chính tăng trưởng: MER (Total Revenue / Total Ad Spend), Contribution Margin (Lợi nhuận đóng góp sau COGS + Phí sàn/Vận chuyển + Ad Spend).
- Nguyên tắc phân bổ phễu Full-Funnel (70-20-10 hoặc 60-30-10): Kết hợp Demand Capture (Search/Shopping/Sàn) và Demand Generation (Meta/TikTok/YouTube).
- Đường cong hiệu suất giảm dần (Law of Diminishing Marginal Returns) khi scale ngân sách trên từng kênh.

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Mục tiêu doanh thu & Ngân sách tổng** | Mục tiêu doanh thu tháng/quý (VND), tổng ngân sách Ads dự kiến hoặc tỷ lệ % chi phí Ads/Doanh thu tối đa (CIR mục tiêu). |
| **Cơ cấu tài chính sản phẩm** | Giá trị đơn hàng trung bình (AOV), Biên lợi nhuận gộp (%), Tỷ lệ hủy/hoàn hàng, Chi phí vận chuyển & đóng gói. |
| **Dữ liệu lịch sử từng kênh** | CPC, CTR, CR, CPA, ROAS trung bình của từng kênh đang chạy trong 3 tháng gần nhất. |
| **Mục tiêu chiến dịch & Thời điểm** | Ra mắt sản phẩm mới, duy trì tăng trưởng (Always-on), hay đẩy hàng mùa cao điểm. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Tính toán trần chi phí quảng cáo từ Biên lợi nhuận gộp
  - Tính Lợi nhuận gộp trước Ads = Doanh thu thuần - Giá vốn - Phí sàn/Thanh toán - Phí vận chuyển/Đóng gói - Tỷ lệ hoàn hàng.
  - Xác định Break-even MER = 1 / (% Lợi nhuận gộp trước Ads) và Target MER để đảm bảo lợi nhuận ròng sau chi phí cố định.

### Bước 2: Phân bổ ngân sách theo 2 nhóm: Demand Capture vs Demand Generation
  - Ưu tiên cấp đủ ngân sách cho kênh Demand Capture (Google Search High-Intent, Shopping, Shopee/Lazada Search) vì đây là tệp có ý định mua cao nhất nhưng bị giới hạn bởi lượng tìm kiếm.
  - Phân bổ phần ngân sách tăng trưởng vào Demand Generation (Meta Ads, TikTok Ads/GMV Max, YouTube) để mở rộng tệp khách mới và nuôi dưỡng nhu cầu tìm kiếm.

### Bước 3: Chia tỷ trọng ngân sách theo mô hình 70-20-10
  - 70% cho các kênh/chiến dịch Proven Winners đã chứng minh hiệu quả và mang lại dòng tiền chính.
  - 20% cho Scaling & Testing Creative/Audience mới trên kênh chủ lực; 10% thử nghiệm kênh mới hoặc định dạng mới (LinkedIn, Zalo, Demand Gen).

### Bước 4: Lập bảng dự phóng KPI (Media Plan Projection) theo từng kênh
  - Tính ngược từ Ngân sách kênh -> Impressions (dựa trên CPM) -> Clicks (dựa trên CTR) -> Leads/Orders (dựa trên CR) -> Doanh thu dự kiến.
  - Xây dựng 3 kịch bản (Bảo thủ - Cơ sở - Lạc quan) để Ban Giám đốc dễ phê duyệt và chuẩn bị tồn kho/nhân sự.

### Bước 5: Thiết lập cơ chế điều chuyển ngân sách linh hoạt (Dynamic Reallocation)
  - Rà soát hiệu suất mỗi 7-14 ngày: rút ngân sách từ kênh có Marginal CPA tăng vượt trần sang kênh đang còn dư địa tăng trưởng tốt.
  - Theo dõi chỉ số MER toàn công ty thay vì khóa cứng ROAS cục bộ của từng kênh đơn lẻ.

## 5. Công thức & Quy tắc kiểm soát
- MER (Marketing Efficiency Ratio) = Tổng Doanh thu toàn công ty (hoặc kênh Online) / Tổng Chi phí Ads đa kênh.
- Break-even MER = 1 / Biên lợi nhuận gộp trước Ads. (Ví dụ: Biên gộp 40% -> Break-even MER = 2.5; muốn lãi ròng 15% -> Target MER = 1 / (0.40 - 0.15) = 4.0).
- Phân bổ 70-20-10: 70% Core Scaling - 20% Testing/Optimization - 10% Experimental Channels.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Lập Media Plan nhưng không tính tỷ lệ hủy/hoàn hàng và phí sàn, dẫn đến doanh thu đạt kế hoạch nhưng càng chạy càng lỗ dòng tiền.
- [!] Dồn 100% ngân sách vào Google Search nhưng không chạy Meta/TikTok tạo nhu cầu, khiến lượng tìm kiếm nhanh chóng cạn kiệt và CPC tăng phi mã.
- [!] Chia ngân sách đều tăm tắp cho 5-6 kênh cùng lúc với số tiền nhỏ giọt, không kênh nào đủ ngưỡng thoát Learning Phase.

### Checklist đầu ra bắt buộc
- [ ] Bảng Media Plan chi tiết theo tháng/tuần (Ngân sách, CPM, CTR, CPC, CR, Orders/Leads, CPA, Revenue, MER từng kênh).
- [ ] Bảng tính điểm hòa vốn (Break-even MER & Max CPA) theo biên lợi nhuận thực tế.
- [ ] Kịch bản phân bổ ngân sách 70-20-10 và quy tắc điều chuyển ngân sách giữa các kênh.
- [ ] Checklist rà soát năng lực vận hành (Tồn kho, Đội Sale/CSKH, Kho Creative) tương ứng với ngân sách dự kiến.
