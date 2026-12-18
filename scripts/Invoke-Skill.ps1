<#
.SYNOPSIS
PowerShell runner for standalone skill repository mfg-environmental-permit-waste.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mfg-environmental-permit-waste'
)

$ErrorActionPreference = 'Stop'
$SkillId = '289'
$SkillSlug = 'mfg-environmental-permit-waste'
$RepoUrl = 'https://github.com/vbc-official/mfg-environmental-permit-waste.git'

$RequiredInputs = @(
    @{ Field = 'Giấy phép môi trường / ĐTM hiện có'; Detail = 'Nội dung cấp phép về lưu lượng xả thải, điểm xả, thông số khí thải, khối lượng chất thải phát sinh dự kiến và tần suất quan trắc.' },
    @{ Field = 'Danh mục nguồn thải tại xưởng'; Detail = 'Các loại rác sinh hoạt, phế liệu công nghiệp (giấy, nhựa, sắt thép) và chất thải nguy hại (giẻ lau dính dầu, bóng đèn huỳnh quang, thùng phuy hóa chất, dầu thải, bùn thải).' },
    @{ Field = 'Hợp đồng và chứng từ thu gom'; Detail = 'Giấy phép môi trường của đơn vị vận chuyển/xử lý CTNH và các liên chứng từ CTNH đã bàn giao.' },
    @{ Field = 'Kết quả vận hành hệ thống xử lý'; Detail = 'Nhật ký vận hành hệ thống xử lý nước thải (XLNT), khí thải, hóa chất sử dụng và hóa đơn điện/nước của trạm xử lý.' }
)
$Checklist = @(
    'Danh mục phân loại chất thải tại nguồn kèm Mã CTNH 6 chữ số và Sổ theo dõi khối lượng giao nhận.',
    'Checklist kiểm tra tiêu chuẩn Kho lưu giữ CTNH và Bộ quy định phân loại rác dán tại xưởng.',
    'Nhật ký vận hành hệ thống xử lý nước thải/khí thải và Lịch theo dõi quan trắc môi trường định kỳ.',
    'Báo cáo công tác bảo vệ môi trường hằng năm và Kế hoạch ứng phó sự cố tràn đổ hóa chất.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quản lý Giấy phép môi trường và phân loại xử lý chất thải nguy hại'
            Category = 'Sản xuất, Chất lượng, ISO & An toàn'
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
