# ULID Generator API - Dart/Flutter Client

ULID Generator creates Universally Unique Lexicographically Sortable Identifiers that order records chronologically. Pass an optional batch count and timestamp (Unix milliseconds or seconds, or an ISO 8601 date) to produce 26-character collision-resistant unique IDs with format details.

[![pub package](https://img.shields.io/pub/v/apiverve_ulidgenerator.svg)](https://pub.dev/packages/apiverve_ulidgenerator)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [ULID Generator API](https://apiverve.com/marketplace/ulidgenerator?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_ulidgenerator: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_ulidgenerator/apiverve_ulidgenerator.dart';

void main() async {
  final client = UlidgeneratorClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'count': 1,
      'timestamp': '1609459200000'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "ulids": [
      "01M9E94C2WMS65NKBJR964DBPW",
      "01M9E94C2WMS65NKBJR964DBPX",
      "01M9E94C2WMS65NKBJR964DBPY",
      "01M9E94C2WMS65NKBJR964DBPZ",
      "01M9E94C2WMS65NKBJR964DBQ0"
    ],
    "count": 5,
    "timestamp": 1796849414236,
    "timestamp_unit": "milliseconds",
    "format": "26 characters (10 timestamp + 16 random)",
    "sortable": true,
    "case_insensitive": true
  }
}
```

## API Reference

- **API Home:** [ULID Generator API](https://apiverve.com/marketplace/ulidgenerator?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/ulidgenerator](https://docs.apiverve.com/ref/ulidgenerator?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
