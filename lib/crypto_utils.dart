import 'package:encrypt/encrypt.dart' as enc;

/// Utility class for AES encryption and decryption operations
class CryptoUtils {
  /// Encrypts a plain text string using AES encryption
  /// 
  /// Parameters:
  /// - [plainText]: The text to encrypt
  /// - [keyString]: The encryption key (must be 16, 24, or 32 characters)
  /// - [ivString]: The initialization vector (must be 16 characters)
  /// 
  /// Returns: Base64 encoded encrypted string
  static String encryptAES(String plainText, String keyString, String ivString) {
    final key = enc.Key.fromUtf8(keyString);
    final iv = enc.IV.fromUtf8(ivString);
    final encrypter = enc.Encrypter(enc.AES(key));
    
    final encrypted = encrypter.encrypt(plainText, iv: iv);
    return encrypted.base64;
  }

  /// Decrypts an encrypted string using AES decryption
  /// 
  /// Parameters:
  /// - [encryptedBase64]: The Base64 encoded encrypted text
  /// - [keyBase64]: The encryption key in Base64 format
  /// - [ivBase64]: The initialization vector in Base64 format
  /// 
  /// Returns: Decrypted plain text string
  static String decryptAES(String encryptedBase64, String keyBase64, String ivBase64) {
    final key = enc.Key.fromBase64(keyBase64);
    final iv = enc.IV.fromBase64(ivBase64);
    final encrypter = enc.Encrypter(enc.AES(key));
    
    final decrypted = encrypter.decrypt(enc.Encrypted.fromBase64(encryptedBase64), iv: iv);
    return decrypted;
  }

  /// Decrypts an encrypted string using plain text key and IV
  /// 
  /// Parameters:
  /// - [encryptedBase64]: The Base64 encoded encrypted text
  /// - [keyString]: The encryption key as plain text (16, 24, or 32 characters)
  /// - [ivString]: The initialization vector as plain text (16 characters)
  /// 
  /// Returns: Decrypted plain text string
  static String decryptAESFromPlainKey(String encryptedBase64, String keyString, String ivString) {
    final key = enc.Key.fromUtf8(keyString);
    final iv = enc.IV.fromUtf8(ivString);
    final encrypter = enc.Encrypter(enc.AES(key));
    
    final decrypted = encrypter.decrypt(enc.Encrypted.fromBase64(encryptedBase64), iv: iv);
    return decrypted;
  }

  /// Converts a UTF-8 string to Base64
  static String stringToBase64(String text) {
    return enc.Key.fromUtf8(text).base64;
  }

  /// Validates if a key length is valid for AES encryption
  /// Valid lengths: 16 (AES-128), 24 (AES-192), 32 (AES-256)
  static bool isValidKeyLength(String key) {
    return key.length == 16 || key.length == 24 || key.length == 32;
  }

  /// Validates if an IV length is valid (must be 16 characters)
  static bool isValidIVLength(String iv) {
    return iv.length == 16;
  }
}
