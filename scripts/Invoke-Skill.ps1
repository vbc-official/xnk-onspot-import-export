<#
.SYNOPSIS
PowerShell runner for standalone skill repository xnk-onspot-import-export.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/xnk-onspot-import-export'
)

$ErrorActionPreference = 'Stop'
$SkillId = '264'
$SkillSlug = 'xnk-onspot-import-export'
$RepoUrl = 'https://github.com/vbc-official/xnk-onspot-import-export.git'

$RequiredInputs = @(
    @{ Field = 'Cấu trúc 3 bên tham gia'; Detail = 'Bên xuất khẩu tại chỗ (VN), Bên nhập khẩu tại chỗ (VN/DNCX), và Thương nhân nước ngoài chỉ định giao nhận.' },
    @{ Field = 'Kiểm tra hiện diện thương mại'; Detail = 'Xác minh thương nhân nước ngoài có văn phòng đại diện, chi nhánh hay hiện diện tại Việt Nam hay không.' },
    @{ Field = 'Hợp đồng mua bán / gia công'; Detail = 'Hợp đồng xuất khẩu có điều khoản chỉ định giao hàng tại Việt Nam và Hợp đồng nhập khẩu tương ứng.' },
    @{ Field = 'Hình thức thanh toán'; Detail = 'Chứng từ thanh toán qua ngân hàng bằng ngoại tệ tự do chuyển đổi hoặc theo quy định ngoại hối.' }
)
$Checklist = @(
    'Sơ đồ luồng hàng, luồng tiền và luồng chứng từ 3 bên cho giao dịch XNK tại chỗ.',
    'Checklist kiểm tra điều kiện thương nhân nước ngoài và hiện diện tại Việt Nam.',
    'Trình tự phối hợp thời gian (15 ngày) giữa Bên xuất và Bên nhập.',
    'Danh mục chứng từ bảo vệ thuế suất GTGT 0% khi quyết toán thuế.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thực hiện thủ tục xuất nhập khẩu tại chỗ đúng quy định thuế và hải quan'
            Category = 'Xuất Nhập Khẩu, Hải quan & Logistics'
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
