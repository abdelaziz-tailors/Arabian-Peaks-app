class Validator {
  /// ✅ التحقق من البريد الإلكتروني
  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'الرجاء إدخال البريد الإلكتروني';
    }
    final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return 'البريد الإلكتروني غير صالح';
    }
    return null;
  }

  /// ✅ التحقق من كلمة المرور (يجب أن تكون 6 أحرف على الأقل)
  static String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'الرجاء إدخال كلمة المرور';
    }
    if (password.length < 8) {
      return 'كلمة المرور يجب أن تكون 8 أحرف على الأقل';
    }
    return null;
  }

  /// ✅ التحقق من رقم الهاتف (يجب أن يحتوي فقط على أرقام ويكون بطول معين)
  static String? validatePhoneNumber(String? phone) {
    if (phone == null || phone.isEmpty) {
      return 'الرجاء إدخال رقم الهاتف';
    }
    final RegExp phoneRegex = RegExp(r'^[0-9]{10,15}$'); // تعديل حسب الحاجة
    if (!phoneRegex.hasMatch(phone)) {
      return 'رقم الهاتف غير صالح';
    }
    return null;
  }

  /// ✅ التحقق من اسم المستخدم (لا يكون فارغًا)
  static String? validateUsername(String? username) {
    if (username == null || username.isEmpty) {
      return 'الرجاء إدخال اسم ';
    }
    if (username.length < 2) {
      return 'يجب أن يحتوي الاسم على 2 أحرف على الأقل';
    }
    return null;
  }
  // التحقق من اسم القسم
  static String? validateDepartmentName(String? name) {
    if (name == null || name.isEmpty) {
      return 'الرجاء إدخال اسم القسم';
    }
    if (name.length < 2) {
      return 'يجب أن يحتوي اسم القسم على 2 أحرف على الأقل';
    }
    return null;
  }

  // التحقق من وصف القسم
  static String? validateDepartmentDescription(String? description) {
    if (description == null || description.isEmpty) {
      return 'الرجاء إدخال وصف للقسم';
    }
    if (description.length < 2) {
      return 'يجب أن يحتوي الوصف على 2 أحرف على الأقل';
    }
    return null;
  }

  static String? validateDescription(String? description) {
    if (description == null || description.isEmpty) {
      return 'الرجاء إدخال وصف';
    }
    if (description.length < 2) {
      return 'يجب أن يحتوي الوصف على 2 أحرف على الأقل';
    }
    return null;
  }

}
