// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get login => 'Đăng nhập';

  @override
  String get password => 'Mật khẩu';

  @override
  String get sendMessage => 'Gửi tin nhắn';

  @override
  String get email => 'Email';

  @override
  String get workEmail => 'Email công việc';

  @override
  String get fullName => 'Họ và tên';

  @override
  String get confirmPassword => 'Xác nhận mật khẩu';

  @override
  String get showPassword => 'Hiện mật khẩu';

  @override
  String get hidePassword => 'Ẩn mật khẩu';

  @override
  String get loginSubtitle => 'Đăng nhập để kết nối cùng đội ngũ';

  @override
  String get loggingIn => 'Đang đăng nhập...';

  @override
  String get forgotPassword => 'Quên mật khẩu?';

  @override
  String get noAccount => 'Chưa có tài khoản?';

  @override
  String get registerNow => 'Đăng ký ngay';

  @override
  String get createAccount => 'Tạo tài khoản';

  @override
  String get registerSubtitle =>
      'Tham gia không gian làm việc cùng đồng nghiệp';

  @override
  String get register => 'Đăng ký';

  @override
  String get registering => 'Đang đăng ký...';

  @override
  String get haveAccount => 'Đã có tài khoản?';

  @override
  String agreeTerms(String appName) {
    return 'Tôi đồng ý với Điều khoản sử dụng và Chính sách bảo mật của $appName.';
  }

  @override
  String get mustAgreeTerms => 'Bạn cần đồng ý với Điều khoản sử dụng.';

  @override
  String get back => 'Quay lại';

  @override
  String get profileSetupTitle => 'Thiết lập hồ sơ';

  @override
  String get profileSetupSubtitle =>
      'Hoàn thiện thông tin để đồng nghiệp dễ dàng nhận ra bạn';

  @override
  String get choosePhoto => 'Chọn ảnh';

  @override
  String get uploadAvatar => 'Tải ảnh đại diện';

  @override
  String get displayName => 'Tên hiển thị';

  @override
  String get jobTitle => 'Chức danh';

  @override
  String get finish => 'Hoàn tất';

  @override
  String get comingSoon => 'Tính năng đang được phát triển';

  @override
  String get retry => 'Thử lại';

  @override
  String get cannotConnect => 'Không thể kết nối đến máy chủ';

  @override
  String get home => 'Trang chủ';

  @override
  String get logout => 'Đăng xuất';

  @override
  String hello(String name) {
    return 'Xin chào $name';
  }

  @override
  String get requiredField => 'Không được để trống';

  @override
  String get invalidEmail => 'Địa chỉ email chưa đúng định dạng';

  @override
  String get weakPassword => 'Mật khẩu yếu: cần ít nhất 8 ký tự gồm chữ và số';

  @override
  String get passwordMismatch => 'Mật khẩu xác nhận không khớp';

  @override
  String get wrongCredentials =>
      'Email hoặc mật khẩu không đúng. Vui lòng kiểm tra lại.';

  @override
  String get unknownError => 'Đã có lỗi xảy ra, vui lòng thử lại sau!';

  @override
  String get connectionError =>
      'Không thể kết nối đến máy chủ, vui lòng thử lại sau!';

  @override
  String get slowNetwork =>
      'Kết nối mạng quá chậm, vui lòng kiểm tra lại đường truyền!';

  @override
  String get badRequest => 'Dữ liệu yêu cầu không hợp lệ';

  @override
  String get sessionExpired =>
      'Phiên làm việc hết hạn, vui lòng đăng nhập lại!';

  @override
  String get forbidden => 'Bạn không có quyền thực hiện hành động này!';

  @override
  String get notFound => 'Không tìm thấy dữ liệu yêu cầu!';

  @override
  String get serverError => 'Máy chủ đang gặp sự cố, vui lòng thử lại sau!';

  @override
  String get networkConnectionError =>
      'Không thể kết nối đến máy chủ, vui lòng thử lại sau!';

  @override
  String get networkTimeoutError =>
      'Kết nối mạng đã hết thời gian chờ, vui lòng kiểm tra lại đường truyền!';

  @override
  String get invalidRequest => 'Dữ liệu yêu cầu không hợp lệ';

  @override
  String get permissionDenied => 'Bạn không có quyền thực hiện hành động này!';

  @override
  String get dataNotFound => 'Không tìm thấy dữ liệu yêu cầu!';

  @override
  String get genericError => 'Đã xảy ra lỗi, vui lòng thử lại sau!';

  @override
  String get teamsComingSoon => 'Đội nhóm: Đang phát triển';

  @override
  String get callsComingSoon => 'Cuộc gọi: Đang phát triển';

  @override
  String get teams => 'Đội nhóm';

  @override
  String get calls => 'Cuộc gọi';

  @override
  String get profile => 'Cá nhân';

  @override
  String get seen => 'Đã xem';

  @override
  String get sent => 'Đã gửi';

  @override
  String get missingAccessToken => 'Máy chủ không trả về access token.';

  @override
  String get featureNotSupported => 'Tính năng chưa được hỗ trợ';

  @override
  String get selectMembers => 'Chọn thành viên';

  @override
  String get searchByNameOrRole => 'Tìm theo tên hoặc vai trò...';

  @override
  String teamMembers(int count) {
    return 'Thành viên đội ngũ ($count)';
  }

  @override
  String confirmCreateGroup(int count) {
    return 'Xác nhận tạo nhóm ($count)';
  }

  @override
  String get startConversation => 'Bắt đầu trò chuyện';

  @override
  String get activeNow => 'Đang hoạt động';

  @override
  String get createConversationFailed => 'Không tạo được cuộc trò chuyện';
}
