/// Dữ liệu hiển thị một người trong danh bạ / thành viên nhóm.
class ContactItem {
  final int id;
  final String fullName;
  final String title;
  final bool isOnline;
  final bool isAdmin;

  const ContactItem({
    required this.id,
    required this.fullName,
    required this.title,
    this.isOnline = false,
    this.isAdmin = false,
  });
}
