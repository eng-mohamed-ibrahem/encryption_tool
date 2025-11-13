# AES Encryption/Decryption Tool

A command-line Dart application for encrypting and decrypting text using AES (Advanced Encryption Standard) algorithm.

## Features

- **Encrypt Text**: Convert plain text to encrypted Base64 format
- **Decrypt Text**: Convert encrypted Base64 text back to plain text
- **AES Encryption**: Uses industry-standard AES algorithm
- **Flexible Key Sizes**: Supports AES-128, AES-192, and AES-256
- **Interactive CLI**: User-friendly command-line interface

## Algorithm Details

This tool uses the same encryption algorithm found in your Flutter application:
- **Algorithm**: AES (Advanced Encryption Standard)
- **Mode**: CBC (Cipher Block Chaining)
- **Encoding**: Base64 for encrypted output
- **Key Sizes**: 16, 24, or 32 characters (AES-128, AES-192, AES-256)
- **IV Size**: 16 characters (required for CBC mode)

## Installation

1. Make sure you have Dart SDK installed (version 3.0.0 or higher)
2. Navigate to the project directory:
   ```bash
   cd encryption_tool
   ```
3. Get dependencies:
   ```bash
   dart pub get
   ```

## Usage

### Running the Application

```bash
dart run bin/encryption_tool.dart
```

### Encryption Process

1. Choose option `1` for encryption
2. Enter the plain text you want to encrypt
3. Choose input method:
   - Option 1: Enter key and IV as plain text (16 characters each)
   - Option 2: Enter key and IV as Base64
4. Enter the key and IV (based on your choice in step 3)
5. The tool will display:
   - Original text
   - Encrypted text (Base64)
   - Key (Base64)
   - IV (Base64)

**Example with Plain Text Keys:**
```
Enter the text to encrypt: Hello World
Choose key/IV input method:
1. Enter key and IV as plain text (16 characters each)
2. Enter key and IV as Base64
Enter your choice (1-2): 1
Enter encryption key (16, 24, or 32 characters): mySecretKey12345
Enter IV (16 characters): myInitVector1234

--- ENCRYPTION RESULTS ---
Original Text: Hello World
Encrypted (Base64): xYz123ABC...
```

**Example with Base64 Keys:**
```
Enter the text to encrypt: Hello World
Choose key/IV input method:
1. Enter key and IV as plain text (16 characters each)
2. Enter key and IV as Base64
Enter your choice (1-2): 2
Enter encryption key (Base64): bXlTZWNyZXRLZXkxMjM0NQ==
Enter IV (Base64): bXlJbml0VmVjdG9yMTIzNA==

--- ENCRYPTION RESULTS ---
Original Text: Hello World
Encrypted (Base64): xYz123ABC...
```

### Decryption Process

1. Choose option `2` for decryption
2. Enter the encrypted text (Base64 format)
3. Choose input method:
   - Option 1: Enter key and IV as plain text
   - Option 2: Enter key and IV as Base64
4. Enter the key and IV
5. The tool will display the decrypted plain text

**Example:**
```
Enter the encrypted text (Base64): xYz123ABC...
Choose key/IV input method:
1. Enter key and IV as plain text
2. Enter key and IV as Base64
Enter your choice: 2

Enter decryption key (Base64): bXlTZWNyZXRLZXkxMjM0NQ==
Enter IV (Base64): bXlJbml0VmVjdG9yMTIzNA==

--- DECRYPTION RESULTS ---
Encrypted Text: xYz123ABC...
Decrypted Text: Hello World
```

## Using as a Library

You can also use the `CryptoUtils` class in your own Dart code:

```dart
import 'package:encryption_tool/crypto_utils.dart';

void main() {
  // Encryption
  String encrypted = CryptoUtils.encryptAES(
    'Hello World',
    'mySecretKey12345',
    'myInitVector1234'
  );
  print('Encrypted: $encrypted');

  // Decryption with Base64 key/IV
  String decrypted = CryptoUtils.decryptAES(
    encrypted,
    'bXlTZWNyZXRLZXkxMjM0NQ==',
    'bXlJbml0VmVjdG9yMTIzNA=='
  );
  print('Decrypted: $decrypted');

  // Decryption with plain text key/IV
  String decrypted2 = CryptoUtils.decryptAESFromPlainKey(
    encrypted,
    'mySecretKey12345',
    'myInitVector1234'
  );
  print('Decrypted: $decrypted2');
}
```

## Important Notes

### Key and IV Requirements

- **Key Length**: Must be exactly 16, 24, or 32 characters
  - 16 characters = AES-128 (128-bit encryption)
  - 24 characters = AES-192 (192-bit encryption)
  - 32 characters = AES-256 (256-bit encryption)
- **IV Length**: Must be exactly 16 characters
- **Security**: Keep your keys and IVs secret and secure
- **Same Key/IV**: You must use the same key and IV for decryption that were used for encryption

### Compatibility

This tool is compatible with the encryption used in your Flutter application files:
- Uses the same `encrypt` package
- Implements the same AES algorithm
- Supports Base64 encoding/decoding

## Project Structure

```
encryption_tool/
├── bin/
│   └── encryption_tool.dart   # Main CLI application
├── lib/
│   └── crypto_utils.dart      # Reusable encryption utilities
├── pubspec.yaml               # Project configuration
└── README.md                  # This file
```

## Dependencies

- `encrypt: ^5.0.3` - AES encryption implementation
- `args: ^2.4.2` - Command-line argument parsing

## Security Recommendations

1. **Never hardcode keys**: Always prompt for keys or load them from secure storage
2. **Use strong keys**: Generate random keys with sufficient entropy
3. **Unique IVs**: Use a different IV for each encryption operation
4. **Secure storage**: Store keys securely (not in plain text files)
5. **HTTPS**: When transmitting encrypted data, still use secure channels

## License

This is a utility tool created for demonstration purposes.
