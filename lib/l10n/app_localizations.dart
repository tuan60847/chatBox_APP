import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @login.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập'**
  String get login;

  /// No description provided for @password.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu'**
  String get password;

  /// No description provided for @sendMessage.
  ///
  /// In vi, this message translates to:
  /// **'Gửi tin nhắn'**
  String get sendMessage;

  /// No description provided for @email.
  ///
  /// In vi, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @workEmail.
  ///
  /// In vi, this message translates to:
  /// **'Email công việc'**
  String get workEmail;

  /// No description provided for @fullName.
  ///
  /// In vi, this message translates to:
  /// **'Họ và tên'**
  String get fullName;

  /// No description provided for @confirmPassword.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận mật khẩu'**
  String get confirmPassword;

  /// No description provided for @showPassword.
  ///
  /// In vi, this message translates to:
  /// **'Hiện mật khẩu'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In vi, this message translates to:
  /// **'Ẩn mật khẩu'**
  String get hidePassword;

  /// No description provided for @loginSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập để kết nối cùng đội ngũ'**
  String get loginSubtitle;

  /// No description provided for @loggingIn.
  ///
  /// In vi, this message translates to:
  /// **'Đang đăng nhập...'**
  String get loggingIn;

  /// No description provided for @forgotPassword.
  ///
  /// In vi, this message translates to:
  /// **'Quên mật khẩu?'**
  String get forgotPassword;

  /// No description provided for @noAccount.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có tài khoản?'**
  String get noAccount;

  /// No description provided for @registerNow.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký ngay'**
  String get registerNow;

  /// No description provided for @createAccount.
  ///
  /// In vi, this message translates to:
  /// **'Tạo tài khoản'**
  String get createAccount;

  /// No description provided for @registerSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Tham gia không gian làm việc cùng đồng nghiệp'**
  String get registerSubtitle;

  /// No description provided for @register.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký'**
  String get register;

  /// No description provided for @registering.
  ///
  /// In vi, this message translates to:
  /// **'Đang đăng ký...'**
  String get registering;

  /// No description provided for @haveAccount.
  ///
  /// In vi, this message translates to:
  /// **'Đã có tài khoản?'**
  String get haveAccount;

  /// No description provided for @agreeTerms.
  ///
  /// In vi, this message translates to:
  /// **'Tôi đồng ý với Điều khoản sử dụng và Chính sách bảo mật của {appName}.'**
  String agreeTerms(String appName);

  /// No description provided for @mustAgreeTerms.
  ///
  /// In vi, this message translates to:
  /// **'Bạn cần đồng ý với Điều khoản sử dụng.'**
  String get mustAgreeTerms;

  /// No description provided for @back.
  ///
  /// In vi, this message translates to:
  /// **'Quay lại'**
  String get back;

  /// No description provided for @profileSetupTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thiết lập hồ sơ'**
  String get profileSetupTitle;

  /// No description provided for @profileSetupSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn thiện thông tin để đồng nghiệp dễ dàng nhận ra bạn'**
  String get profileSetupSubtitle;

  /// No description provided for @choosePhoto.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ảnh'**
  String get choosePhoto;

  /// No description provided for @uploadAvatar.
  ///
  /// In vi, this message translates to:
  /// **'Tải ảnh đại diện'**
  String get uploadAvatar;

  /// No description provided for @displayName.
  ///
  /// In vi, this message translates to:
  /// **'Tên hiển thị'**
  String get displayName;

  /// No description provided for @jobTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chức danh'**
  String get jobTitle;

  /// No description provided for @finish.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tất'**
  String get finish;

  /// No description provided for @comingSoon.
  ///
  /// In vi, this message translates to:
  /// **'Tính năng đang được phát triển'**
  String get comingSoon;

  /// No description provided for @retry.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại'**
  String get retry;

  /// No description provided for @cannotConnect.
  ///
  /// In vi, this message translates to:
  /// **'Không thể kết nối đến máy chủ'**
  String get cannotConnect;

  /// No description provided for @home.
  ///
  /// In vi, this message translates to:
  /// **'Trang chủ'**
  String get home;

  /// No description provided for @logout.
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất'**
  String get logout;

  /// No description provided for @hello.
  ///
  /// In vi, this message translates to:
  /// **'Xin chào {name}'**
  String hello(String name);

  /// No description provided for @requiredField.
  ///
  /// In vi, this message translates to:
  /// **'Không được để trống'**
  String get requiredField;

  /// No description provided for @invalidEmail.
  ///
  /// In vi, this message translates to:
  /// **'Địa chỉ email chưa đúng định dạng'**
  String get invalidEmail;

  /// No description provided for @weakPassword.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu yếu: cần ít nhất 8 ký tự gồm chữ và số'**
  String get weakPassword;

  /// No description provided for @passwordMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu xác nhận không khớp'**
  String get passwordMismatch;

  /// No description provided for @wrongCredentials.
  ///
  /// In vi, this message translates to:
  /// **'Email hoặc mật khẩu không đúng. Vui lòng kiểm tra lại.'**
  String get wrongCredentials;

  /// No description provided for @unknownError.
  ///
  /// In vi, this message translates to:
  /// **'Đã có lỗi xảy ra, vui lòng thử lại sau!'**
  String get unknownError;

  /// No description provided for @connectionError.
  ///
  /// In vi, this message translates to:
  /// **'Không thể kết nối đến máy chủ, vui lòng thử lại sau!'**
  String get connectionError;

  /// No description provided for @slowNetwork.
  ///
  /// In vi, this message translates to:
  /// **'Kết nối mạng quá chậm, vui lòng kiểm tra lại đường truyền!'**
  String get slowNetwork;

  /// No description provided for @badRequest.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu yêu cầu không hợp lệ'**
  String get badRequest;

  /// No description provided for @sessionExpired.
  ///
  /// In vi, this message translates to:
  /// **'Phiên làm việc hết hạn, vui lòng đăng nhập lại!'**
  String get sessionExpired;

  /// No description provided for @forbidden.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền thực hiện hành động này!'**
  String get forbidden;

  /// No description provided for @notFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy dữ liệu yêu cầu!'**
  String get notFound;

  /// No description provided for @serverError.
  ///
  /// In vi, this message translates to:
  /// **'Máy chủ đang gặp sự cố, vui lòng thử lại sau!'**
  String get serverError;

  /// No description provided for @networkConnectionError.
  ///
  /// In vi, this message translates to:
  /// **'Không thể kết nối đến máy chủ, vui lòng thử lại sau!'**
  String get networkConnectionError;

  /// No description provided for @networkTimeoutError.
  ///
  /// In vi, this message translates to:
  /// **'Kết nối mạng đã hết thời gian chờ, vui lòng kiểm tra lại đường truyền!'**
  String get networkTimeoutError;

  /// No description provided for @invalidRequest.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu yêu cầu không hợp lệ'**
  String get invalidRequest;

  /// No description provided for @permissionDenied.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không có quyền thực hiện hành động này!'**
  String get permissionDenied;

  /// No description provided for @dataNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy dữ liệu yêu cầu!'**
  String get dataNotFound;

  /// No description provided for @genericError.
  ///
  /// In vi, this message translates to:
  /// **'Đã xảy ra lỗi, vui lòng thử lại sau!'**
  String get genericError;

  /// No description provided for @teamsComingSoon.
  ///
  /// In vi, this message translates to:
  /// **'Đội nhóm: Đang phát triển'**
  String get teamsComingSoon;

  /// No description provided for @callsComingSoon.
  ///
  /// In vi, this message translates to:
  /// **'Cuộc gọi: Đang phát triển'**
  String get callsComingSoon;

  /// No description provided for @teams.
  ///
  /// In vi, this message translates to:
  /// **'Đội nhóm'**
  String get teams;

  /// No description provided for @calls.
  ///
  /// In vi, this message translates to:
  /// **'Cuộc gọi'**
  String get calls;

  /// No description provided for @profile.
  ///
  /// In vi, this message translates to:
  /// **'Cá nhân'**
  String get profile;

  /// No description provided for @seen.
  ///
  /// In vi, this message translates to:
  /// **'Đã xem'**
  String get seen;

  /// No description provided for @sent.
  ///
  /// In vi, this message translates to:
  /// **'Đã gửi'**
  String get sent;

  /// No description provided for @missingAccessToken.
  ///
  /// In vi, this message translates to:
  /// **'Máy chủ không trả về access token.'**
  String get missingAccessToken;

  /// No description provided for @featureNotSupported.
  ///
  /// In vi, this message translates to:
  /// **'Tính năng chưa được hỗ trợ'**
  String get featureNotSupported;

  /// No description provided for @selectMembers.
  ///
  /// In vi, this message translates to:
  /// **'Chọn thành viên'**
  String get selectMembers;

  /// No description provided for @searchByNameOrRole.
  ///
  /// In vi, this message translates to:
  /// **'Tìm theo tên hoặc vai trò...'**
  String get searchByNameOrRole;

  /// No description provided for @teamMembers.
  ///
  /// In vi, this message translates to:
  /// **'Thành viên đội ngũ ({count})'**
  String teamMembers(int count);

  /// No description provided for @confirmCreateGroup.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận tạo nhóm ({count})'**
  String confirmCreateGroup(int count);

  /// No description provided for @startConversation.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu trò chuyện'**
  String get startConversation;

  /// No description provided for @activeNow.
  ///
  /// In vi, this message translates to:
  /// **'Đang hoạt động'**
  String get activeNow;

  /// No description provided for @createConversationFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không tạo được cuộc trò chuyện'**
  String get createConversationFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
