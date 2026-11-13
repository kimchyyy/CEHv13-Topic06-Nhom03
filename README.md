# Đề tài 06: Phân tích và nhận diện mã độc trong môi trường thực nghiệm (CEH v13 - Nhóm 06)

Kho lưu trữ tài liệu, quy tắc phát hiện YARA và hướng dẫn tái lập môi trường thực nghiệm an toàn môn **Phân tích lỗ hổng và kiểm thử**.

> **Cảnh báo an toàn:** Kho lưu trữ này **không** chứa mẫu mã độc thực thi. Toàn bộ quá trình kiểm thử được thực hiện trong mạng cô lập `Host-only` với mẫu an toàn chuẩn EICAR và kịch bản mô phỏng vô hại.

## 1. Thành viên Nhóm 06 (Lớp 15DHBM06)
* **Vũ Kim Chi** (`2033240042`) – Lab Lead / Hạ tầng máy ảo & Threat Model
* **Lê Thị Minh Chiến** (`2033240043`) – Scope & RoE / Phân tích tĩnh / YARA & Video
* **Mai Tiến Phát** (`2033240248`) – Tập mẫu / Phân tích động & Đối chứng AI

## 2. Cấu trúc thư mục bằng chứng
* `E1_BienBan_AnToan_Sandbox.pdf` – Biên bản phạm vi, RoE & Lab Threat Model
* `E2_IOC_Table_Metadata.xlsx` – Bảng chỉ báo tĩnh (MD5, SHA-256, Entropy, Imports, Digital Signature)
* `E3_Behavioral_Timeline.xlsx` – Trục thời gian hành vi động (Procmon, Regshot, Wireshark)
* `E4_YARA_Rules_ConfusionMatrix.pdf` – Đánh giá Ma trận nhầm lẫn 2×2 & Đối chứng AI
* `malware_rules.yar` – Bộ 3 quy tắc phát hiện YARA
* **Video Demo hoàn chỉnh (5–8 phút):** `[Chèn link Google Drive / YouTube tại đây ở Tuần 14]`

## 3. Hướng dẫn tái lập môi trường & Kiểm thử (Reproducibility)

### Bước 1: Thiết lập mạng cô lập (Host-only `192.168.222.0/24`)
* **Máy phân tích (Windows Server 2016):** IP tĩnh `192.168.222.100`, Gateway/DNS trỏ về `192.168.222.128`. Tắt Shared Folders, Drag & Drop, Copy & Paste; chốt snapshot `Clean_Baseline`.
* **Máy giám sát (REMnux Linux):** IP tĩnh `192.168.222.128`, chạy `sudo inetsim` (mở DNS 53, HTTP 80) và Wireshark bắt gói trên `ens33`; chốt snapshot `Clean_Baseline_REMnux`.

### Bước 2: Tạo lại tập mẫu kiểm thử 10 tệp (`C:\Dataset`)
Mở PowerShell trên Windows Server và chạy lại kịch bản khởi tạo 5 mẫu thử/mô phỏng (`eicar.com`, `eicar.com.txt`, `eicar.com.zip`, `eicarcom2.zip`, `sim_malware.bat`) cùng 5 tệp sạch (`notepad.exe`, `calc.exe`, `cmd.exe`, `taskmgr.exe`, `clean_readme.txt`).

### Bước 3: Tái lập quét phát hiện YARA (`yara64.exe` v4.6.0)
```powershell
C:\Tools\yara64.exe malware_rules.yar C:\Dataset
