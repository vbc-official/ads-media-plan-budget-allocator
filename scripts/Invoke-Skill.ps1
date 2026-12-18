<#
.SYNOPSIS
PowerShell runner for standalone skill repository ads-media-plan-budget-allocator.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ads-media-plan-budget-allocator'
)

$ErrorActionPreference = 'Stop'
$SkillId = '145'
$SkillSlug = 'ads-media-plan-budget-allocator'
$RepoUrl = 'https://github.com/vbc-official/ads-media-plan-budget-allocator.git'

$RequiredInputs = @(
    @{ Field = 'Mục tiêu doanh thu & Ngân sách tổng'; Detail = 'Mục tiêu doanh thu tháng/quý (VND), tổng ngân sách Ads dự kiến hoặc tỷ lệ % chi phí Ads/Doanh thu tối đa (CIR mục tiêu).' },
    @{ Field = 'Cơ cấu tài chính sản phẩm'; Detail = 'Giá trị đơn hàng trung bình (AOV), Biên lợi nhuận gộp (%), Tỷ lệ hủy/hoàn hàng, Chi phí vận chuyển & đóng gói.' },
    @{ Field = 'Dữ liệu lịch sử từng kênh'; Detail = 'CPC, CTR, CR, CPA, ROAS trung bình của từng kênh đang chạy trong 3 tháng gần nhất.' },
    @{ Field = 'Mục tiêu chiến dịch & Thời điểm'; Detail = 'Ra mắt sản phẩm mới, duy trì tăng trưởng (Always-on), hay đẩy hàng mùa cao điểm.' }
)
$Checklist = @(
    'Bảng Media Plan chi tiết theo tháng/tuần (Ngân sách, CPM, CTR, CPC, CR, Orders/Leads, CPA, Revenue, MER từng kênh).',
    'Bảng tính điểm hòa vốn (Break-even MER & Max CPA) theo biên lợi nhuận thực tế.',
    'Kịch bản phân bổ ngân sách 70-20-10 và quy tắc điều chuyển ngân sách giữa các kênh.',
    'Checklist rà soát năng lực vận hành (Tồn kho, Đội Sale/CSKH, Kho Creative) tương ứng với ngân sách dự kiến.'
)

$WorkflowSteps = @(
    @{ Step = 'Tính toán trần chi phí quảng cáo từ Biên lợi nhuận gộp'; Actions = @('Tính Lợi nhuận gộp trước Ads = Doanh thu thuần - Giá vốn - Phí sàn/Thanh toán - Phí vận chuyển/Đóng gói - Tỷ lệ hoàn hàng.', 'Xác định Break-even MER = 1 / (% Lợi nhuận gộp trước Ads) và Target MER để đảm bảo lợi nhuận ròng sau chi phí cố định.') },
    @{ Step = 'Phân bổ ngân sách theo 2 nhóm: Demand Capture vs Demand Generation'; Actions = @('Ưu tiên cấp đủ ngân sách cho kênh Demand Capture (Google Search High-Intent, Shopping, Shopee/Lazada Search) vì đây là tệp có ý định mua cao nhất nhưng bị giới hạn bởi lượng tìm kiếm.', 'Phân bổ phần ngân sách tăng trưởng vào Demand Generation (Meta Ads, TikTok Ads/GMV Max, YouTube) để mở rộng tệp khách mới và nuôi dưỡng nhu cầu tìm kiếm.') },
    @{ Step = 'Chia tỷ trọng ngân sách theo mô hình 70-20-10'; Actions = @('70% cho các kênh/chiến dịch Proven Winners đã chứng minh hiệu quả và mang lại dòng tiền chính.', '20% cho Scaling & Testing Creative/Audience mới trên kênh chủ lực; 10% thử nghiệm kênh mới hoặc định dạng mới (LinkedIn, Zalo, Demand Gen).') },
    @{ Step = 'Lập bảng dự phóng KPI (Media Plan Projection) theo từng kênh'; Actions = @('Tính ngược từ Ngân sách kênh -> Impressions (dựa trên CPM) -> Clicks (dựa trên CTR) -> Leads/Orders (dựa trên CR) -> Doanh thu dự kiến.', 'Xây dựng 3 kịch bản (Bảo thủ - Cơ sở - Lạc quan) để Ban Giám đốc dễ phê duyệt và chuẩn bị tồn kho/nhân sự.') },
    @{ Step = 'Thiết lập cơ chế điều chuyển ngân sách linh hoạt (Dynamic Reallocation)'; Actions = @('Rà soát hiệu suất mỗi 7-14 ngày: rút ngân sách từ kênh có Marginal CPA tăng vượt trần sang kênh đang còn dư địa tăng trưởng tốt.', 'Theo dõi chỉ số MER toàn công ty thay vì khóa cứng ROAS cục bộ của từng kênh đơn lẻ.') }
)
$Rules = @(
    'MER (Marketing Efficiency Ratio) = Tổng Doanh thu toàn công ty (hoặc kênh Online) / Tổng Chi phí Ads đa kênh.',
    'Break-even MER = 1 / Biên lợi nhuận gộp trước Ads. (Ví dụ: Biên gộp 40% -> Break-even MER = 2.5; muốn lãi ròng 15% -> Target MER = 1 / (0.40 - 0.15) = 4.0).',
    'Phân bổ 70-20-10: 70% Core Scaling - 20% Testing/Optimization - 10% Experimental Channels.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Lập Media Plan và phân bổ ngân sách đa kênh theo MER/ROAS'
            Category = 'Quảng cáo Trả phí Đa kênh (Paid Ads & Growth)'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
