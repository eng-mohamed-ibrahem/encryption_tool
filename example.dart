import 'lib/crypto_utils.dart';

/// Example usage of the CryptoUtils library
void main() {
  print('=== AES Encryption/Decryption Example ===\n');

  // Example 1: Basic encryption and decryption
  print('Example 1: Basic Usage');
  print('-' * 40);
  
  String plainText = 'This is a secret message!';
  String key = 'mySecretKey12345'; // 16 characters for AES-128
  String iv = 'myInitVector1234';  // 16 characters
  
  print('Original Text: $plainText');
  print('Key: $key');
  print('IV: $iv\n');
  
  // Encrypt
  String encrypted = CryptoUtils.encryptAES(plainText, key, iv);
  print('Encrypted (Base64): $encrypted\n');
  
  // Decrypt using Base64 key/IV
  String keyBase64 = CryptoUtils.stringToBase64(key);
  String ivBase64 = CryptoUtils.stringToBase64(iv);
  
  print('Key (Base64): $keyBase64');
  print('IV (Base64): $ivBase64\n');
  
  String decrypted = CryptoUtils.decryptAES(encrypted, keyBase64, ivBase64);
  print('Decrypted Text: $decrypted\n');
  
  // Example 2: Using Base64 keys (like with Flutter app keys)
  print('\nExample 2: Base64 Key/IV Usage');\n  print('-' * 40);\n  \n  String text2 = 'Using Base64 keys from Flutter app';\n  \n  // Convert our existing keys to Base64\n  String keyBase64Example = CryptoUtils.stringToBase64(key);\n  String ivBase64Example = CryptoUtils.stringToBase64(iv);\n  \n  print('Original Text: $text2');\n  print('Key (Base64): $keyBase64Example');\n  print('IV (Base64): $ivBase64Example\\n');\n  \n  // This shows what you would do in the CLI tool:\n  print('In the CLI tool, you would:');\n  print('1. Choose option 1 (Encrypt text)');\n  print('2. Choose option 2 (Enter key and IV as Base64)');\n  print('3. Enter the Base64 key and IV above\\n');\n  \n  // Simulate the encryption with Base64 inputs (for demonstration)\n  // Note: In the library function, we still need plain text, but this shows the concept\n  print('Key usage in CLI:');\n  print('- Plain text key: $key');\n  print('- Base64 key: $keyBase64Example');\n  print('\\nYou can use either format in the CLI tool!');\n  print('- Option 1: Plain text keys (16/24/32 chars for key, 16 chars for IV)');\n  print('- Option 2: Base64 encoded keys (both key and IV)\\n');\n\n  // Example 3: Connection string encryption (like in your Flutter app)
  print('\nExample 3: Connection String Encryption');
  print('-' * 40);
  
  String connectionString = 'Server=myserver;Database=mydb;User Id=admin;Password=pass123;';
  print('Connection String: $connectionString');
  
  String encryptedConnection = CryptoUtils.encryptAES(connectionString, key, iv);
  print('Encrypted Connection: $encryptedConnection');
  
  String decryptedConnection = CryptoUtils.decryptAESFromPlainKey(
    encryptedConnection, 
    key, 
    iv
  );
  print('Decrypted Connection: $decryptedConnection\n');
  
  // Example 4: Key validation
  print('\nExample 4: Key Validation');
  print('-' * 40);
  
  String validKey16 = '1234567890123456';   // AES-128
  String validKey24 = '123456789012345678901234'; // AES-192
  String validKey32 = '12345678901234567890123456789012'; // AES-256
  String invalidKey = '12345';
  
  print('Key "$validKey16" (16 chars): ${CryptoUtils.isValidKeyLength(validKey16) ? 'Valid (AES-128)' : 'Invalid'}');
  print('Key "$validKey24" (24 chars): ${CryptoUtils.isValidKeyLength(validKey24) ? 'Valid (AES-192)' : 'Invalid'}');
  print('Key "$validKey32" (32 chars): ${CryptoUtils.isValidKeyLength(validKey32) ? 'Valid (AES-256)' : 'Invalid'}');
  print('Key "$invalidKey" (5 chars): ${CryptoUtils.isValidKeyLength(invalidKey) ? 'Valid' : 'Invalid'}');
  
  String validIV = '1234567890123456';
  String invalidIV = '12345';
  print('\nIV "$validIV" (16 chars): ${CryptoUtils.isValidIVLength(validIV) ? 'Valid' : 'Invalid'}');
  print('IV "$invalidIV" (5 chars): ${CryptoUtils.isValidIVLength(invalidIV) ? 'Valid' : 'Invalid'}');
  
  print('\n=== End of Examples ===');
}
