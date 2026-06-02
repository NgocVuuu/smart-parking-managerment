# Hệ thống HMI Smart Parking
Hệ thống bãi giữ xe thông minh bao gồm:
1. **Máy chủ Python**: Nhận diện biển số (OCR AI), kết nối Arduino MASTER, quản lý CSDL (CSV) và cung cấp REST API.
2. **Ứng dụng di động Flutter**: Cho phép người dùng kết nối qua Ngrok để xem bãi trống, đặt chỗ trước và kiểm tra lịch sử.

## Hướng dẫn cho người chạy lần đầu

### 1. Cài đặt Máy chủ (Python)
- Mở Terminal và di chuyển vào thư mục python:
  ```powershell
  cd HMI-Smart-Parking-System-main
  ```
- Cài đặt thư viện:
  ```powershell
  pip install -r requirement.txt
  pip install flask-cors
  ```
- Chạy phần mềm:
  ```powershell
  python smart_parking_full.py
  ```
*(Lần đầu chạy, hệ thống sẽ tự tải YOLOv5 về nên có thể hơi lâu).*

### 2. Bật kết nối Ngrok
- Bật một cửa sổ Terminal mới hoàn toàn, gõ lệnh cấp mạng:
  ```powershell
  ngrok http --domain=stoic-pastrami-debit.ngrok-free.dev 5000
  ```
- Cứ treo nguyên cửa sổ đen này để mạng thông suốt.

### 3. Cài đặt App (Flutter)
- Bật một cửa sổ Terminal mới, di chuyển vào thư mục app:
  ```powershell
  cd smart_parking_app
  ```
- Tải thư viện Flutter:
  ```powershell
  flutter pub get
  ```
- Chạy app (mô phỏng trên trình duyệt Chrome):
  ```powershell
  flutter run -d chrome
  ```
- **Tài khoản đăng nhập App:** `Admin` / `123`

---
> Mẹo: Link Ngrok `https://stoic-pastrami-debit.ngrok-free.dev` đã được code cứng mặc định vào App Flutter, nên không cần gõ tay nữa!
