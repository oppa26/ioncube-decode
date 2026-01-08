# ioncube-decode

CLI tool to decode IonCube-encoded PHP files using the [decodephp.io](https://decodephp.io) service.

## Supported Versions

- **IonCube**: 14, 15
- **PHP**: 8.1, 8.2, 8.3, 8.4

If you've been looking for a decoder that handles IonCube 14/15 or PHP 8.1+, this is it. Most public decoders out there stopped at IonCube 13 and PHP 7.4.

## Install

```bash
# from source
git clone https://github.com/youruser/ioncube-decode
cd ioncube-decode
make build

# or download a binary from releases
```

## Usage

Get your API key from [decodephp.io](https://decodephp.io) (it's your 16-digit account number).

```bash
# single file
./ioncube-decode -k YOUR_API_KEY encoded.php

# entire directory (recursive)
./ioncube-decode -k YOUR_API_KEY ./src

# overwrite originals instead of creating *_decoded.php files
./ioncube-decode -k YOUR_API_KEY -o ./src

# or use env var
export IONCUBE_API_KEY=YOUR_API_KEY
./ioncube-decode ./src
```

The tool automatically detects which files are actually IonCube encoded and skips the rest.

## Options

| Flag | Description | Default |
|------|-------------|---------|
| `-k` | API key (or set `IONCUBE_API_KEY`) | - |
| `-o` | Overwrite original files | false |
| `-w` | Concurrent workers | 4 |
| `-u` | API base URL | https://console.decodephp.io |

## Build

```bash
make build       # current platform
make linux       # linux amd64
make windows     # windows amd64
make mac         # darwin amd64
make all         # all platforms
```

## License

MIT
