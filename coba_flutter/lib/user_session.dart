class UserSession {
  static int? userId;
  static String username = "Guest";
  static String email = "";
  static String token = "";

  static void saveSession(Map<String, dynamic> data) {
    final info = data["user_info"];
    if (info != null) {
      userId = info["id"];
      username = info["username"] ?? "Guest";
      email = info["email"] ?? "";
    }
    token = data["token"] ?? "";
  }

  static void clear() {
    userId = null;
    username = "Guest";
    email = "";
    token = "";
  }
}