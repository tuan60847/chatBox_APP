// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get login => 'Login';

  @override
  String get password => 'Password';

  @override
  String get sendMessage => 'Send message';

  @override
  String get email => 'Email';

  @override
  String get workEmail => 'Work email';

  @override
  String get fullName => 'Full name';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get loginSubtitle => 'Log in to connect with your team';

  @override
  String get loggingIn => 'Logging in...';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get registerNow => 'Sign up now';

  @override
  String get createAccount => 'Create account';

  @override
  String get registerSubtitle => 'Join the workspace with your colleagues';

  @override
  String get register => 'Sign up';

  @override
  String get registering => 'Signing up...';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String agreeTerms(String appName) {
    return 'I agree to $appName\'s Terms of Use and Privacy Policy.';
  }

  @override
  String get mustAgreeTerms => 'You must accept the Terms of Use.';

  @override
  String get back => 'Back';

  @override
  String get profileSetupTitle => 'Set up your profile';

  @override
  String get profileSetupSubtitle =>
      'Complete your info so colleagues can recognize you';

  @override
  String get choosePhoto => 'Choose photo';

  @override
  String get uploadAvatar => 'Upload avatar';

  @override
  String get displayName => 'Display name';

  @override
  String get jobTitle => 'Job title';

  @override
  String get finish => 'Finish';

  @override
  String get comingSoon => 'This feature is coming soon';

  @override
  String get retry => 'Retry';

  @override
  String get cannotConnect => 'Cannot connect to the server';

  @override
  String get home => 'Home';

  @override
  String get logout => 'Log out';

  @override
  String hello(String name) {
    return 'Hello $name';
  }

  @override
  String get requiredField => 'This field is required';

  @override
  String get invalidEmail => 'Invalid email address';

  @override
  String get weakPassword =>
      'Weak password: at least 8 characters with letters and numbers';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get wrongCredentials =>
      'Incorrect email or password. Please check again.';

  @override
  String get unknownError => 'Something went wrong, please try again later!';

  @override
  String get connectionError =>
      'Cannot connect to the server, please try again later!';

  @override
  String get slowNetwork =>
      'The network is too slow, please check your connection!';

  @override
  String get badRequest => 'Invalid request data';

  @override
  String get sessionExpired => 'Your session has expired, please log in again!';

  @override
  String get forbidden => 'You do not have permission to do this!';

  @override
  String get notFound => 'The requested data was not found!';

  @override
  String get serverError =>
      'The server is experiencing problems, please try again later!';

  @override
  String get networkConnectionError =>
      'Cannot connect to the server, please try again later!';

  @override
  String get networkTimeoutError =>
      'The network connection timed out, please check your connection!';

  @override
  String get invalidRequest => 'Invalid request data';

  @override
  String get permissionDenied =>
      'You do not have permission to perform this action!';

  @override
  String get dataNotFound => 'The requested data was not found!';

  @override
  String get genericError => 'Something went wrong, please try again later!';

  @override
  String get teamsComingSoon => 'Teams: Coming soon';

  @override
  String get callsComingSoon => 'Calls: Coming soon';

  @override
  String get teams => 'Teams';

  @override
  String get calls => 'Calls';

  @override
  String get profile => 'Profile';

  @override
  String get seen => 'Seen';

  @override
  String get sent => 'Sent';

  @override
  String get missingAccessToken => 'The server did not return an access token.';

  @override
  String get featureNotSupported => 'This feature is not supported yet.';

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
