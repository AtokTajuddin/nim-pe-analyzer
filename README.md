# PE Analyzer

A lightweight PE (Portable Executable) file analyzer written in **Nim**. 

Detects file format corruption and magic bytes manipulation in Windows executables. This is a simple project & still under development to make another feature.

## Features

- Validate PE file format
- Check magic bytes (MZ header)
- Locate PE header offset
- Simple menu-driven interface


## Requirements

- **Nim** 1.0 or higher
- Linux, macOS, or Windows


## Usage

How to compile ? :

```bash
nim c -r --verbosity:0 analyzer.nim
```

Run the compiled binary:

```bash
./analyzer
```

Follow the menu prompts:
```
Welcome to simple PE file analyzer
1. Analyze PE file
2. Exit
Choose: 
```

Enter the full path to your `.exe` file when prompted.

### Example Output

```
Enter your exe file + path here : 
/path/to/file.exe
Valid PE file, magic bytes same with MZ
PE Header Offset: 64
```

## What It Checks

- **Magic Bytes**: Verifies the file starts with `0x5A4D` (MZ header)
- **PE Header Location**: Reads the offset to the PE header from the DOS header
- **File Validity**: Confirms the file is a valid PE executable

## Use Cases

- Malware analysis
- File integrity verification
- Security scanning
- PE file validation

## Development

Modify `analyzer.nim` to add more PE analysis features:

```nim
# Current features:
- Magic bytes validation
- PE header offset detection

# Possible additions:
- Section header parsing
- Import table analysis
- Resource section inspection
```

## License

This project is licensed under the **Apache License 2.0** - see [LICENSE](LICENSE) file for details.

## Author

Atok Tajuddin (@AtokTajuddin)

## Contributing

Feel free to fork and submit pull requests!

---

**Disclaimer**: Use responsibly for legitimate security analysis only.
