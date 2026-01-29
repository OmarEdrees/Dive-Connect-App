import 'package:supabase_flutter/supabase_flutter.dart';

String handleAuthError(AuthException e) {
  if (e.message.contains('Invalid login credentials')) {
    return  "البريد الإلكتروني أو كلمة المرور غير صحيحة.";
  } else if (e.message.contains('Password should be at least')) {
    return "كلمة المرور ضعيفة. يرجى استخدام كلمة مرور أقوى.";
  } else if (e.message.contains('User already registered')) {
    return "هذا البريد الإلكتروني مسجل بالفعل.";
  } else if (e.message.contains('Network request failed')) {
    return "تأكد من اتصالك بالإنترنت.";
  }
  return e.message;
}
