# Đề tài 06: Phân tích và nhận diện mã độc trong môi trường thực nghiệm (CEH v13 - Nhóm 03 - Đề tài 06)

Kho lưu trữ tài liệu, quy tắc phát hiện YARA và hướng dẫn tái lập môi trường thực nghiệm an toàn môn **Phân tích lỗ hổng và kiểm thử**.

> **Cảnh báo an toàn:** Kho lưu trữ này **không** chứa mẫu mã độc thực thi. Toàn bộ quá trình kiểm thử được thực hiện trong mạng cô lập `Host-only` với mẫu an toàn chuẩn EICAR và kịch bản mô phỏng vô hại.

## 1. Thành viên Nhóm 03 (Lớp 15DHBM06)
* **Vũ Kim Chi** (`2033240042`) – Lab Lead / Hạ tầng máy ảo & Threat Model
* **Lê Thị Minh Chiến** (`2033240043`) – Scope & RoE / Phân tích tĩnh / YARA & Video
* **Mai Tiến Phát** (`2033240248`) – Tập mẫu / Phân tích động & Đối chứng AI

## 2. Cấu trúc thư mục bằng chứng
* `E1_BienBan_AnToan_Sandbox.docx` – Biên bản phạm vi, RoE, sơ đồ lab, bảng IP & Lab Threat Model
* `E2_IOC_Table_Metadata.xlsx` – Bảng chỉ báo tĩnh (MD5, SHA-256, Entropy, Imports, Digital Signature)
* `E3_Behavioral_Timeline.xlsx` – Trục thời gian hành vi động (Procmon, Regshot, Wireshark)
* `E4_YARA_Rules_ConfusionMatrix.pdf` – Đánh giá Ma trận nhầm lẫn 2×2 & Đối chứng AI
* `malware_rules.yar` – Bộ 3 quy tắc phát hiện YARA
* `Procmon_Logfile.CSV` – Nhật ký giám sát tiến trình và thao tác hệ thống (Process Monitor)
* `Regshot_Compare.txt` – Nhật ký đối chiếu thay đổi Registry trước và sau khi chạy mẫu
* `Network_Traffic.pcapng` – Tệp bắt gói tin lưu lượng mạng giả lập (DNS & HTTP /beacon)
* `setup_tuan11.ps1` – Script PowerShell thiết lập tập kiểm thử và trích xuất mã băm SHA-256
* `sim_malware.bat.txt` – Kịch bản mô phỏng hành vi an toàn (đổi sang `.txt` để lưu trữ an toàn)
* `README.md` – Tài liệu tổng quan và hướng dẫn tái lập thực nghiệm
* **Video Demo hoàn chỉnh (5–8 phút):** `PTLH&KT_Detai06_Nhom03.mp4`

## 3. Hướng dẫn tái lập môi trường & Kiểm thử (Reproducibility)

### Bước 1: Thiết lập mạng cô lập (Host-only `192.168.222.0/24`)
* **Máy phân tích (Windows Server 2016):** IP tĩnh `192.168.222.100`, Gateway/DNS trỏ về `192.168.222.128`. Tắt Shared Folders, Drag & Drop, Copy & Paste; chốt snapshot `Clean_Baseline`.
* **Máy giám sát (REMnux Linux):** IP tĩnh `192.168.222.128`, chạy `sudo inetsim` (mở DNS 53, HTTP 80) và Wireshark bắt gói trên `ens33`; chốt snapshot `Clean_Baseline_REMnux`.

### Bước 2: Tạo lại tập mẫu kiểm thử 10 tệp (`C:\Dataset`)
Mở PowerShell trên Windows Server và chạy lại kịch bản khởi tạo 5 mẫu thử/mô phỏng (`eicar.com`, `eicar.com.txt`, `eicar.com.zip`, `eicarcom2.zip`, `sim_malware.bat`) cùng 5 tệp sạch (`notepad.exe`, `calc.exe`, `cmd.exe`, `taskmgr.exe`, `clean_readme.txt`).

### Bước 3: Tái lập quét phát hiện YARA (`yara64.exe` v4.6.0)
```powershell
C:\Tools\yara64.exe malware_rules.yar C:\Dataset
