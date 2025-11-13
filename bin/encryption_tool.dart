import 'dart:io';
import 'package:encrypt/encrypt.dart' as enc;

void main() {
  print('===========================================');
  print('   AES Encryption/Decryption Tool');
  print('===========================================\n');

  while (true) {
    print('Choose an option:');
    print('1. Encrypt text');
    print('2. Decrypt text');
    print('3. Exit');
    stdout.write('\nEnter your choice (1-3): ');
    
    String? choice = stdin.readLineSync();
    print('');

    switch (choice) {
      case '1':
        encryptText();
        break;
      case '2':
        decryptText();
        break;
      case '3':
        print('Goodbye!');
        exit(0);
      default:
        print('Invalid choice. Please try again.\n');
    }
  }
}

void encryptText() {
  print('--- ENCRYPTION MODE ---\n');
  
  // Get plain text
  stdout.write('Enter the text to encrypt: ');
  String? plainText = stdin.readLineSync();
  
  if (plainText == null || plainText.isEmpty) {
    print('Error: Text cannot be empty.\n');
    return;
  }

  print('\nChoose key/IV input method:');
  print('1. Enter key and IV as plain text (16 characters each)');
  print('2. Enter key and IV as Base64');
  stdout.write('Enter your choice (1-2): ');
  
  String? inputMethod = stdin.readLineSync();
  print('');

  try {
    enc.Key key;
    enc.IV iv;

    if (inputMethod == '1') {
      // Plain text input
      stdout.write('Enter encryption key (16, 24, or 32 characters): ');
      String? keyString = stdin.readLineSync();
      
      if (keyString == null || keyString.isEmpty) {
        print('Error: Key cannot be empty.\n');
        return;
      }

      stdout.write('Enter IV (16 characters): ');
      String? ivString = stdin.readLineSync();
      
      if (ivString == null || ivString.isEmpty) {
        print('Error: IV cannot be empty.\n');
        return;
      }

      // Validate lengths
      if (keyString.length != 16 && keyString.length != 24 && keyString.length != 32) {
        print('Error: Key must be 16, 24, or 32 characters long.\n');
        return;
      }

      if (ivString.length != 16) {
        print('Error: IV must be 16 characters long.\n');
        return;
      }

      key = enc.Key.fromUtf8(keyString);
      iv = enc.IV.fromUtf8(ivString);
      
    } else if (inputMethod == '2') {
      // Base64 input
      stdout.write('Enter encryption key (Base64): ');
      String? keyBase64 = stdin.readLineSync();
      
      if (keyBase64 == null || keyBase64.isEmpty) {
        print('Error: Key cannot be empty.\n');
        return;
      }

      stdout.write('Enter IV (Base64): ');
      String? ivBase64 = stdin.readLineSync();
      
      if (ivBase64 == null || ivBase64.isEmpty) {
        print('Error: IV cannot be empty.\n');
        return;
      }

      key = enc.Key.fromBase64(keyBase64);
      iv = enc.IV.fromBase64(ivBase64);
      
    } else {
      print('Invalid choice.\n');
      return;
    }

    // Create encrypter
    final encrypter = enc.Encrypter(enc.AES(key));
    
    // Encrypt the text
    final encrypted = encrypter.encrypt(plainText, iv: iv);
    
    print('\n--- ENCRYPTION RESULTS ---');
    print('Original Text: $plainText');
    print('Encrypted (Base64): ${encrypted.base64}');
    print('Key (Base64): ${key.base64}');
    print('IV (Base64): ${iv.base64}');
    print('---------------------------\n');
    
  } catch (e) {
    print('Error during encryption: $e');
    print('Make sure the key and IV are correct.\n');
  }
}

void decryptText() {
  print('--- DECRYPTION MODE ---\n');
  
  // Get encrypted text (Base64)
  stdout.write('Enter the encrypted text (Base64): ');
  String? encryptedText = stdin.readLineSync();
  
  if (encryptedText == null || encryptedText.isEmpty) {
    print('Error: Encrypted text cannot be empty.\n');
    return;
  }

  print('\nChoose key/IV input method:');
  print('1. Enter key and IV as plain text (16 characters each)');
  print('2. Enter key and IV as Base64');
  stdout.write('Enter your choice (1-2): ');
  
  String? inputMethod = stdin.readLineSync();
  print('');

  try {
    enc.Key key;
    enc.IV iv;

    if (inputMethod == '1') {
      // Plain text input
      stdout.write('Enter decryption key (16, 24, or 32 characters): ');
      String? keyString = stdin.readLineSync();
      
      if (keyString == null || keyString.isEmpty) {
        print('Error: Key cannot be empty.\n');
        return;
      }

      stdout.write('Enter IV (16 characters): ');
      String? ivString = stdin.readLineSync();
      
      if (ivString == null || ivString.isEmpty) {
        print('Error: IV cannot be empty.\n');
        return;
      }

      // Validate lengths
      if (keyString.length != 16 && keyString.length != 24 && keyString.length != 32) {
        print('Error: Key must be 16, 24, or 32 characters long.\n');
        return;
      }

      if (ivString.length != 16) {
        print('Error: IV must be 16 characters long.\n');
        return;
      }

      key = enc.Key.fromUtf8(keyString);
      iv = enc.IV.fromUtf8(ivString);
      
    } else if (inputMethod == '2') {
      // Base64 input
      stdout.write('Enter decryption key (Base64): ');
      String? keyBase64 = stdin.readLineSync();
      
      if (keyBase64 == null || keyBase64.isEmpty) {
        print('Error: Key cannot be empty.\n');
        return;
      }

      stdout.write('Enter IV (Base64): ');
      String? ivBase64 = stdin.readLineSync();
      
      if (ivBase64 == null || ivBase64.isEmpty) {
        print('Error: IV cannot be empty.\n');
        return;
      }

      key = enc.Key.fromBase64(keyBase64);
      iv = enc.IV.fromBase64(ivBase64);
      
    } else {
      print('Invalid choice.\n');
      return;
    }

    // Create encrypter
    final encrypter = enc.Encrypter(enc.AES(key));
    
    // Decrypt the text
    final decrypted = encrypter.decrypt(enc.Encrypted.fromBase64(encryptedText), iv: iv);
    
    print('\n--- DECRYPTION RESULTS ---');
    print('Encrypted Text: $encryptedText');
    print('Decrypted Text: $decrypted');
    print('---------------------------\n');
    
  } catch (e) {
    print('Error during decryption: $e');
    print('Make sure the encrypted text, key, and IV are correct.\n');
  }
}
