## Admin Shop App (Flutter)

Ứng dụng quản trị cửa hàng xây bằng Flutter, sử dụng một codebase cho nhiều nền tảng theo triết lý của Flutter [`https://flutter.dev/`](https://flutter.dev/).

### Tính năng

- **Dashboard**: Tổng quan doanh thu, đơn hàng, khách hàng hoạt động.
- **Quản lý đơn hàng**: Bảng đơn hàng, trạng thái, filter cơ bản.
- **Quản lý sản phẩm**: Thêm/xoá sản phẩm, lưới sản phẩm hiện đại.
- **Thêm nhiều sản phẩm**: Nhập nhiều dòng cùng lúc và lưu một lần.
- **Quản lý khách hàng**: Danh sách khách hàng, thông tin mức độ hoạt động.
- **UI**: Chủ đạo vàng/đỏ, animation chuyển trang, responsive nhiều kích thước màn hình.

### Yêu cầu hệ thống

- Flutter SDK 3.4+ (kiểm tra bằng `flutter doctor`).
- Android Studio (SDK, command-line tools, emulator) nếu build Android.
- Visual Studio Build Tools (tùy chọn) nếu build Windows desktop.

### Thiết lập dự án

```bash
git clone <repo-url>
cd App-Admin-TImecloting
flutter create .        # sinh thư mục android/ios/web nếu chưa có
flutter pub get
```

Nếu `flutter doctor` báo thiếu license, chạy:

```bash
flutter doctor --android-licenses
```

### Chạy ứng dụng (Android)

```bash
# bật emulator hoặc cắm thiết bị thật
flutter devices
flutter run -d <deviceId>
```

Trong Android Studio: chọn thiết bị ở toolbar và nhấn Run ▶.

### Build file phát hành

```bash
# APK release
flutter build apk --release

# App Bundle để upload Play Store
flutter build appbundle --release
```

File output nằm trong `build/app/outputs`. Cài trực tiếp APK lên thiết bị hoặc upload `.aab` lên Google Play Console.

### Cấu trúc thư mục chính

- `lib/core`: theme, constants, routes.
- `lib/features`: từng tính năng (dashboard, orders, products, customers).
- `lib/widgets`: shell + responsive layout.

---

Tham khảo thêm hướng dẫn & tài nguyên Flutter tại trang chính thức [`https://flutter.dev/`](https://flutter.dev/).




