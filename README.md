# chatappmobile

Ứng dụng Flutter làm việc nhóm: team, nhắn tin, gọi audio/video.
Backend là Team Chat API (NestJS + Prisma + MySQL + JWT).

## Công nghệ

| Gói | Dùng để |
|---|---|
| flutter_riverpod 3 | Quản lý state |
| go_router | Điều hướng |
| dio | Gọi REST API |
| flutter_secure_storage | Lưu access token |
| socket_io_client | Realtime (chưa dùng) |

## Yêu cầu

- Flutter có Dart SDK 3.11.5 trở lên
- Backend Team Chat API đang chạy

## Chạy dự án

```bash
flutter pub get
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
lib/
├── main.dart
├── core/
│   ├── constants/    # URL, màu, kiểu chữ
│   ├── models/       # BaseModel, enum, ApiResponse
│   ├── network/      # Dio client, AuthApiClient
│   ├── providers/    # provider dùng chung
│   ├── router/       # go_router
│   ├── storage/      # lưu token
│   └── utils/
├── features/
│   ├── auth/         # models, providers, screens
│   ├── home/         # screens
│   ├── chat/         # models
│   ├── conversation/ # models
│   ├── contacts/     # models
│   ├── team/         # models
│   └── call/         # models
└── l10n/             # chuỗi tiếng Việt, tiếng Anh
```

Quy ước: `screens/` là màn hình có route, `widgets/` là thành phần UI nhỏ, `providers/` là logic và state.

## Luồng đăng nhập

1. Mở app: nếu có token thì gọi `GET auth/profile`.
2. Chưa có token hoặc token hết hạn: vào màn hình đăng nhập.
3. `POST auth/login` trả `access_token`, app lưu vào secure storage.
4. Mọi request sau đó tự gắn header `Authorization: Bearer <token>`.
5. Server trả 401: xoá token và quay về đăng nhập.

## Tiến độ

- [x] Đăng nhập, đăng ký, đăng xuất
- [x] Điều hướng theo trạng thái đăng nhập
- [ ] Danh sách cuộc trò chuyện
- [ ] Màn hình chat và realtime
- [ ] Team và lời mời
- [ ] Gọi audio/video

## Kiểm tra code

```bash
flutter analyze
```
