# chatappmobile

Ứng dụng Flutter làm việc nhóm: team, nhắn tin, gọi audio/video.
Backend là Team Chat API (NestJS + Prisma + MySQL + JWT).

Kiến trúc: MVVM với Riverpod.

## Công nghệ

| Gói | Dùng để |
|---|---|
| flutter_riverpod 3 | Quản lý state |
| go_router | Điều hướng |
| dio | Gọi REST API |
| flutter_secure_storage | Lưu access token |
| flutter_localizations, intl | Đa ngôn ngữ (Việt, Anh) |
| flutter_svg | Hiển thị logo SVG |
| socket_io_client | Realtime (chưa dùng) |

## Yêu cầu

- Flutter có Dart SDK 3.11.5 trở lên
- Backend Team Chat API đang chạy

## Chạy dự án

```bash
flutter pub get
flutter gen-l10n
flutter run --dart-define=API_URL=http://<IP-máy-chạy-backend>:3000/
```

- URL phải có dấu `/` ở cuối.
- Không truyền `API_URL` thì app dùng giá trị mặc định trong `lib/core/constants/http.dart`.
- Điện thoại thật phải cùng mạng Wi-Fi với máy chạy backend.
- Android emulator trỏ về máy tính bằng `http://10.0.2.2:3000/`.

### Cho phép HTTP khi dev (Android)

Trong `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>

<application android:usesCleartextTraffic="true" ...>
```

Khi phát hành nên chuyển sang HTTPS và bỏ `usesCleartextTraffic`.

## Cấu trúc thư mục

```
assets/
├── images/           # logo.svg
└── font/             # Be Vietnam Pro, Plus Jakarta Sans, Spline Sans Mono
lib/
├── main.dart
├── core/
│   ├── constants/    # URL, màu, kiểu chữ
│   ├── models/       # BaseModel, enum, ApiResponse
│   ├── network/      # Dio client, AuthApiClient
│   ├── providers/    # provider dùng chung
│   ├── router/       # go_router
│   ├── storage/      # lưu token
│   ├── utils/        # validators, xử lý lỗi, định dạng
│   └── values/       # đường dẫn asset
├── features/
│   ├── auth/         # models, providers, screens, widgets
│   ├── home/         # screens
│   ├── profile/      # screens
│   ├── chat/         # models
│   ├── conversation/ # models
│   ├── contacts/     # models
│   ├── team/         # models
│   └── call/         # models
├── shared/
│   ├── components/   # input_field.dart (ô nhập cơ bản)
│   └── widgets/      # email_field.dart, password_field.dart
└── l10n/             # app_vi.arb, app_en.arb
```

Quy ước:

- `screens/`: màn hình có route.
- `widgets/`: thành phần UI nhỏ. Dùng chung nhiều feature thì đặt trong `shared/`.
- `providers/`: ViewModel (logic và state).

## Màn hình

| Route | Màn hình |
|---|---|
| `/splash` | Splash |
| `/login` | Đăng nhập |
| `/login/register` | Đăng ký |
| `/profile-setup` | Thiết lập hồ sơ |
| `/` | Trang chủ (tạm) |

## Đa ngôn ngữ

Chữ hiển thị đặt trong `lib/l10n/app_vi.arb` (file mẫu) và `app_en.arb`, cấu hình ở `l10n.yaml`.

1. Thêm cùng một key vào cả hai file arb.
2. Chạy `flutter gen-l10n`.
3. Dùng trong code: `AppLocalizations.of(context).tenKey`.

## Luồng đăng nhập

1. Mở app: nếu có token thì gọi `GET auth/profile`.
2. Chưa có token hoặc token hết hạn: vào màn hình đăng nhập.
3. `POST auth/login` trả `access_token`, app lưu vào secure storage.
4. Mọi request sau đó tự gắn header `Authorization: Bearer <token>`.
5. Server trả 401: xoá token và quay về đăng nhập.
6. Đăng ký xong: tự đăng nhập và chuyển sang thiết lập hồ sơ.

Email nhập trên màn hình được gửi lên server trong trường `username`.

## Tiến độ

- [x] Đăng nhập, đăng ký, đăng xuất
- [x] Điều hướng theo trạng thái đăng nhập
- [x] Giao diện splash, đăng nhập, đăng ký
- [x] Đa ngôn ngữ Việt, Anh
- [ ] Thiết lập hồ sơ (đã có giao diện, chưa lưu lên server)
- [ ] Quên mật khẩu
- [ ] Danh sách cuộc trò chuyện
- [ ] Màn hình chat và realtime
- [ ] Team và lời mời
- [ ] Gọi audio/video

## Kiểm tra code

```bash
flutter analyze
```