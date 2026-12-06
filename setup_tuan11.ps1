New-Item -ItemType Directory -Force -Path "C:\Dataset" | Out-Null

# 1. Tạo 5 mẫu thử / mô phỏng (Positive)
[IO.File]::WriteAllText("C:\Dataset\eicar.com", 'X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*')
Copy-Item "C:\Dataset\eicar.com" "C:\Dataset\eicar.com.txt"
Compress-Archive -Path "C:\Dataset\eicar.com" -DestinationPath "C:\Dataset\eicar.com.zip" -Force
Compress-Archive -Path "C:\Dataset\eicar.com.zip" -DestinationPath "C:\Dataset\eicarcom2.zip" -Force

@'
@echo off
echo X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H* > "%TEMP%\malware_drop.txt"
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "LabSimPersistence" /t REG_SZ /d "C:\Dataset\calc.exe" /f
powershell -Command "Invoke-WebRequest -Uri 'http://192.168.222.128/beacon' -UseBasicParsing"
start "" "C:\Dataset\calc.exe"
'@ | Out-File -FilePath "C:\Dataset\sim_malware.bat" -Encoding ascii

# 2. Copy 5 tệp sạch đối chứng (Benign)
Copy-Item "C:\Windows\System32\notepad.exe" "C:\Dataset\"
Copy-Item "C:\Windows\System32\calc.exe" "C:\Dataset\"
Copy-Item "C:\Windows\System32\cmd.exe" "C:\Dataset\"
Copy-Item "C:\Windows\System32\taskmgr.exe" "C:\Dataset\"
[IO.File]::WriteAllText("C:\Dataset\clean_readme.txt", "Day la tep van ban sach phuc vu doi chung kiem thu YARA Nhom 06.")

# 3. Tính SHA-256 cho cả 10 tệp
Get-FileHash C:\Dataset\* -Algorithm SHA256 | Format-Table -AutoSize