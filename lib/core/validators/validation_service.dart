import 'package:flutter/material.dart';

class ValidationService {
  // Email validation
  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'Email is required';
    }
    
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    
    if (!emailRegex.hasMatch(email)) {
      return 'Enter a valid email address';
    }
    
    if (email.length > 100) {
      return 'Email is too long';
    }
    
    return null;
  }
  
  // Password validation
  static String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Password is required';
    }
    
    if (password.length < 8) {
      return 'Password must be at least 8 characters';
    }
    
    if (password.length > 50) {
      return 'Password is too long';
    }
    
    // Check for uppercase
    if (!password.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }
    
    // Check for lowercase
    if (!password.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }
    
    // Check for numbers
    if (!password.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }
    
    // Check for special characters
    if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character';
    }
    
    return null;
  }
  
  // Confirm password validation
  static String? validateConfirmPassword(String? password, String? confirmPassword) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }
    
    if (password != confirmPassword) {
      return 'Passwords do not match';
    }
    
    return null;
  }
  
  // Phone number validation
  static String? validatePhone(String? phone) {
    if (phone == null || phone.isEmpty) {
      return 'Phone number is required';
    }
    
    final phoneRegex = RegExp(r'^[0-9]{10}$');
    if (!phoneRegex.hasMatch(phone)) {
      return 'Enter a valid 10-digit phone number';
    }
    
    return null;
  }
  
  // Name validation
  static String? validateName(String? name, {String field = 'Name'}) {
    if (name == null || name.isEmpty) {
      return '$field is required';
    }
    
    if (name.length < 2) {
      return '$field must be at least 2 characters';
    }
    
    if (name.length > 50) {
      return '$field is too long';
    }
    
    // No special characters
    final nameRegex = RegExp(r'^[a-zA-Z\s]+$');
    if (!nameRegex.hasMatch(name)) {
      return '$field can only contain letters and spaces';
    }
    
    return null;
  }
  
  // Address validation
  static String? validateAddress(String? address) {
    if (address == null || address.isEmpty) {
      return 'Address is required';
    }
    
    if (address.length < 10) {
      return 'Please enter a complete address';
    }
    
    if (address.length > 200) {
      return 'Address is too long';
    }
    
    return null;
  }
  
  // Pincode validation
  static String? validatePincode(String? pincode) {
    if (pincode == null || pincode.isEmpty) {
      return 'Pincode is required';
    }
    
    final pincodeRegex = RegExp(r'^[0-9]{6}$');
    if (!pincodeRegex.hasMatch(pincode)) {
      return 'Enter a valid 6-digit pincode';
    }
    
    return null;
  }
  
  // Card number validation (Luhn algorithm)
  static String? validateCardNumber(String? cardNumber) {
    if (cardNumber == null || cardNumber.isEmpty) {
      return 'Card number is required';
    }
    
    final cleaned = cardNumber.replaceAll(RegExp(r'\s+'), '');
    if (cleaned.length < 13 || cleaned.length > 19) {
      return 'Enter a valid card number';
    }
    
    if (!_isValidLuhn(cleaned)) {
      return 'Invalid card number';
    }
    
    return null;
  }
  
  // CVV validation
  static String? validateCVV(String? cvv) {
    if (cvv == null || cvv.isEmpty) {
      return 'CVV is required';
    }
    
    final cvvRegex = RegExp(r'^[0-9]{3,4}$');
    if (!cvvRegex.hasMatch(cvv)) {
      return 'Enter a valid CVV';
    }
    
    return null;
  }
  
  // Expiry date validation
  static String? validateExpiryDate(String? expiry) {
    if (expiry == null || expiry.isEmpty) {
      return 'Expiry date is required';
    }
    
    final expiryRegex = RegExp(r'^(0[1-9]|1[0-2])\/?([0-9]{2})$');
    if (!expiryRegex.hasMatch(expiry)) {
      return 'Enter MM/YY format';
    }
    
    final parts = expiry.split('/');
    if (parts.length == 2) {
      final month = int.parse(parts[0]);
      final year = int.parse(parts[1]) + 2000;
      final now = DateTime.now();
      final expiryDate = DateTime(year, month);
      
      if (expiryDate.isBefore(now)) {
        return 'Card has expired';
      }
    }
    
    return null;
  }
  
  // Luhn algorithm for card validation
  static bool _isValidLuhn(String cardNumber) {
    int sum = 0;
    bool alternate = false;
    
    for (int i = cardNumber.length - 1; i >= 0; i--) {
      int digit = int.parse(cardNumber[i]);
      if (alternate) {
        digit *= 2;
        if (digit > 9) {
          digit = (digit % 10) + 1;
        }
      }
      sum += digit;
      alternate = !alternate;
    }
    return (sum % 10) == 0;
  }
  
  // XSS prevention - sanitize input
  static String sanitizeInput(String input) {
    return input
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&#x27;')
        .replaceAll('&', '&amp;');
  }
  
  // SQL Injection prevention - escape special characters
  static String escapeSqlString(String input) {
    return input
        .replaceAll("'", "''")
        .replaceAll('\\', '\\\\');
  }
}
