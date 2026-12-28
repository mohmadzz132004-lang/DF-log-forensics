New-Item -ItemType Directory -Force -Path .\evidence | Out-Null
$logPath = ".\evidence\auth_web_sample.log"
@"
2026-12-25T10:11:02Z src=203.0.113.45 dst=192.168.1.10 action=LOGIN_FAIL user=admin
2026-12-25T10:11:05Z src=203.0.113.45 dst=192.168.1.10 action=LOGIN_FAIL user=admin
2026-12-25T10:11:09Z src=203.0.113.45 dst=192.168.1.10 action=LOGIN_OK user=admin
2026-12-25T10:11:15Z src=203.0.113.45 dst=192.168.1.10 action=DOWNLOAD file=update_check.ps1 status=200
"@ | Set-Content -Path $logPath -Encoding UTF8

Get-FileHash -Path $logPath -Algorithm SHA256 |
  Select-Object Algorithm, Hash, Path |
  Export-Csv -Path ".\evidence\hashes.sha256" -NoTypeInformation
