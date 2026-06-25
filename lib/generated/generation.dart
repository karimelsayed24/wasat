import 'dart:convert';
import 'dart:io';

class PostmanItem {
  final String name;
  final String method;
  final String url;
  final Map<String, dynamic>? body;
  final Map<String, dynamic>? exampleResponse;

  PostmanItem({
    required this.name,
    required this.method,
    required this.url,
    this.body,
    this.exampleResponse,
  });
}

Future<void> main() async {
  // 👇 تحديد الملف من فولدر assets
  // final collectionName = args.isNotEmpty ? args[0] : "postman_collection.json";
  final file = File("assets/One.postman_collection.json");

  if (!file.existsSync()) {
    print("❌ File not found in assets/");
    exit(1);
  }

  final jsonContent = jsonDecode(file.readAsStringSync());
  final items = _extractItems(jsonContent);

  // 1️⃣ Generate ApiEndpoints
  final endpointsFile = File("lib/endpoints/api_endpoints.dart");
  final endpointsContent = _generateEndpointsClass(items);
  endpointsFile.createSync(recursive: true);
  endpointsFile.writeAsStringSync(endpointsContent);

  // 2️⃣ Generate Cubits, Params, and Models
  for (final item in items) {
    final baseName = _toPascalCase(item.name);

    // Cubit
    final cubitFile = File("lib/cubits/${_toSnakeCase(item.name)}_cubit.dart");
    final cubitContent = _generateCubit(item, baseName);
    cubitFile.createSync(recursive: true);
    cubitFile.writeAsStringSync(cubitContent);

    // Params
    final paramsFile = File("lib/models/${_toSnakeCase(baseName)}_params.dart");
    final paramsContent = _generateParams(item, baseName);
    paramsFile.createSync(recursive: true);
    paramsFile.writeAsStringSync(paramsContent);

    // Model
    final modelFile = File("lib/models/${_toSnakeCase(baseName)}_model.dart");
    final modelContent = _generateModel(item, baseName);
    modelFile.createSync(recursive: true);
    modelFile.writeAsStringSync(modelContent);
  }

  print("✅ Generation completed: ${items.length} endpoints processed");
}

// 🛠️ نفس الدوال المساعدة زي ما عملنا قبل
List<PostmanItem> _extractItems(dynamic json) {
  final List<PostmanItem> items = [];
  for (var item in json["item"]) {
    if (item["request"] != null) {
      final request = item["request"];
      final method = request["method"];
      final url = request["url"];
      final raw =
          url is Map && url.containsKey("raw") ? url["raw"] : url.toString();

      Map<String, dynamic>? body;
      if (request["body"] != null && request["body"]["raw"] != null) {
        try {
          body = jsonDecode(request["body"]["raw"]);
        } catch (_) {}
      }

      Map<String, dynamic>? exampleResponse;
      if (item["response"] != null && item["response"].isNotEmpty) {
        try {
          final rawResp = item["response"][0]["body"];
          exampleResponse = jsonDecode(rawResp);
        } catch (_) {}
      }

      items.add(
        PostmanItem(
          name: item["name"],
          method: method,
          url: raw,
          body: body,
          exampleResponse: exampleResponse,
        ),
      );
    } else if (item["item"] != null) {
      items.addAll(_extractItems(item)); // recursive
    }
  }
  return items;
}

String _generateEndpointsClass(List<PostmanItem> items) {
  final buffer = StringBuffer();
  buffer.writeln("class ApiEndpoints {");
  for (final item in items) {
    buffer.writeln(
      "  static const String ${_toCamelCase(item.name)} = \"${item.url}\";",
    );
  }
  buffer.writeln("}");
  return buffer.toString();
}

String _generateCubit(PostmanItem item, String baseName) {
  final className = "${baseName}Cubit";
  final apiName = _toCamelCase(item.name);

  return '''

import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/${_toSnakeCase(baseName)}_params.dart';
import '../models/${_toSnakeCase(baseName)}_model.dart';

class $className extends AsyncCubit<${baseName}Model?> {
  $className() : super(null);

  Future<void> $apiName(${baseName}Params params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<${baseName}Model>(
        CrudBaseParams(
          api: ApiEndpoints.$apiName,
          httpRequestType: HttpRequestType.${item.method.toLowerCase()},
          body: params.toJson(),
          mapper: (json) => ${baseName}Model.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ ${item.name}");
      },
    );
  }
}
''';
}

String _generateParams(PostmanItem item, String baseName) {
  if (item.body == null || item.body!.isEmpty) {
    return '''
class ${baseName}Params {
  Map<String, dynamic> toJson() => {};
}
''';
  }

  final buffer = StringBuffer();
  buffer.writeln("class ${baseName}Params {");

  // Fields
  item.body!.forEach((key, value) {
    final type = _inferType(value);
    buffer.writeln("  final $type $key;");
  });

  // Constructor
  buffer.writeln("\n  ${baseName}Params({");
  item.body!.forEach((key, _) {
    buffer.writeln("    required this.$key,");
  });
  buffer.writeln("  });");

  // toJson
  buffer.writeln("\n  Map<String, dynamic> toJson() => {");
  item.body!.forEach((key, _) {
    buffer.writeln('    "$key": $key,');
  });
  buffer.writeln("  };");

  buffer.writeln("}");
  return buffer.toString();
}

String _generateModel(PostmanItem item, String baseName) {
  if (item.exampleResponse == null || item.exampleResponse!.isEmpty) {
    return '''
class ${baseName}Model {
  ${baseName}Model();

  factory ${baseName}Model.fromJson(Map<String, dynamic> json) =>
      ${baseName}Model();
}
''';
  }

  final buffer = StringBuffer();
  buffer.writeln("class ${baseName}Model {");

  // Fields
  item.exampleResponse!.forEach((key, value) {
    final type = _inferType(value);
    buffer.writeln("  final $type $key;");
  });

  // Constructor
  buffer.writeln("\n  ${baseName}Model({");
  item.exampleResponse!.forEach((key, _) {
    buffer.writeln("    required this.$key,");
  });
  buffer.writeln("  });");

  // fromJson
  buffer.writeln(
    "\n  factory ${baseName}Model.fromJson(Map<String, dynamic> json) => ${baseName}Model(",
  );
  item.exampleResponse!.forEach((key, value) {
    buffer.writeln('    $key: json["$key"],');
  });
  buffer.writeln("  );");

  buffer.writeln("}");
  return buffer.toString();
}

String _inferType(dynamic value) {
  if (value is int) return "int";
  if (value is double) return "double";
  if (value is bool) return "bool";
  if (value is Map) return "Map<String, dynamic>";
  if (value is List) return "List<dynamic>";
  return "String";
}

String _toCamelCase(String input) {
  input = _sanitizeName(input);
  final words =
      input.split(RegExp(r'[_\s]+')).where((w) => w.isNotEmpty).toList();
  if (words.isEmpty) return '';
  return words.first.toLowerCase() +
      words.skip(1).map((w) => '${w[0].toUpperCase()}${w.substring(1)}').join();
}

String _toPascalCase(String input) {
  input = _sanitizeName(input);
  final words =
      input.split(RegExp(r'[_\s]+')).where((w) => w.isNotEmpty).toList();
  return words.map((w) => '${w[0].toUpperCase()}${w.substring(1)}').join();
}

String _toSnakeCase(String input) {
  input = _sanitizeName(input);
  return input
      .replaceAllMapped(RegExp(r'([a-z0-9])([A-Z])'),
          (match) => '${match.group(1)}_${match.group(2)}')
      .toLowerCase();
}

String _sanitizeName(String input) {
  // Replace /, -, and spaces with underscores
  var name = input.replaceAll(RegExp(r'[/\-\s]+'), '_');

  // Remove any remaining invalid characters (keep letters, digits, _)
  name = name.replaceAll(RegExp(r'[^A-Za-z0-9_]'), '');

  // Ensure it doesn't start with a number (prepend underscore if it does)
  if (RegExp(r'^[0-9]').hasMatch(name)) {
    name = '_$name';
  }

  return name;
}
