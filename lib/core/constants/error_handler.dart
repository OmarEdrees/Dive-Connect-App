import 'dart:async';
import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';

class ErrorHandler {
  static String getErrorMessage(Object error) {
    // ===============================
    // 0. Null / Unknown
    // ===============================
    if (error == null) {
      return "Unexpected error occurred.";
    }

    // ===============================
    // 1. Format / Parsing Errors (FIRST)
    // ===============================
    if (error is FormatException) {
      return "Please enter valid numbers only.";
    }

    // ===============================
    // Null Safety Error
    // ===============================
    if (error.toString().contains('Null check')) {
      return "Some required data is missing. Please try again.";
    }

    // ===============================
    // 2. Network & Connection Errors
    // ===============================
    if (error is SocketException) {
      return "No internet connection. Please check your network.";
    }

    if (error is TimeoutException) {
      return "The request timed out. Please try again.";
    }

    // ===============================
    // 3. Wrapped PostgrestException (String / Exception)
    // ===============================
    final errorString = error.toString().toLowerCase();

    if (errorString.contains('postgrestexception')) {
      if (errorString.contains('22p02')) {
        return "Please enter valid numbers only.";
      }
      if (errorString.contains('23505')) {
        return "This item already exists.";
      }
      if (errorString.contains('23503')) {
        return "Related data not found.";
      }
      return "Invalid data sent. Please review your input.";
    }

    // ===============================
    // 4. Supabase Database Errors (Direct)
    // ===============================
    if (error is PostgrestException) {
      switch (error.code) {
        case '22P02':
          return "Please enter valid numbers only.";
        case '23505':
          return "This item already exists.";
        case '23503':
          return "Related data not found.";
        case '42P01':
          return "System error: Table not found.";
        case '42703':
          return "System error: Invalid database field.";
        case 'PGRST116':
          return "No data found.";
        default:
          return error.message.isNotEmpty
              ? error.message
              : "Database error occurred.";
      }
    }

    // ===============================
// Supabase Auth Errors
// ===============================
    if (error is AuthException) {
      final msg = error.message.toLowerCase();

      if (msg.contains('user_already_exists') ||
          msg.contains('already registered')) {
        return "This email is already registered. Please log in instead.";
      }

      if (msg.contains('invalid login credentials')) {
        return "Incorrect email or password.";
      }

      if (msg.contains('email not confirmed')) {
        return "Please verify your email address.";
      }

      if (msg.contains('jwt') || msg.contains('expired')) {
        return "Session expired. Please log in again.";
      }

      return error.message;
    }

    // ===============================
    // 6. Firebase Errors
    // ===============================
    if (errorString.contains('firebase')) {
      if (errorString.contains('network')) {
        return "Network error while connecting to Firebase.";
      }
      if (errorString.contains('permission')) {
        return "Permission denied.";
      }
      return "Firebase service error.";
    }

    // ===============================
    // 7. HTTP Status Codes
    // ===============================
    if (errorString.contains('400')) {
      return "Bad request. Please check your input.";
    }
    if (errorString.contains('401')) {
      return "Unauthorized. Please log in again.";
    }
    if (errorString.contains('403')) {
      return "Access denied.";
    }
    if (errorString.contains('404')) {
      return "Requested resource not found.";
    }
    if (errorString.contains('500')) {
      return "Server error. Please try again later.";
    }
    if (errorString.contains('503')) {
      return "Service temporarily unavailable.";
    }

    // ===============================
    // 8. Any Dart Exception
    // ===============================
    if (error is Exception) {
      if (errorString.contains('is incorrect.')) {
        return "The email or password is incorrect.";
      }
      if (errorString.contains('is invalid.')) {
        return "The email address entered is invalid.";
      }

      if (errorString.contains('stronger password.')) {
        return "The password is too weak. Please use a stronger password.";
      }
      // return "Unexpected error occurred. Please try again.";
    }

    // ===============================
    // 9. Fatal Errors
    // ===============================
    if (error is Error) {
      return "Application error occurred.";
    }

    // ===============================
    // 10. Fallback
    // ===============================
    return "Something went wrong. Please try again.";
  }
}
