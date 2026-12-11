import 'package:hive/hive.dart';

import '../utils/json_reader.dart';
part 'person.g.dart';

@HiveType(typeId: 3)
class Person extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String? photoPath;

  @HiveField(2)
  String? upiId;

  Person({required this.name, this.photoPath, this.upiId});

  Map<String, dynamic> toJson() => {
        'name': name,
        'photoPath': photoPath,
        'upiId': upiId,
      };

  /// A detached copy, safe to store as a new record.
  Person copy() => Person(name: name, photoPath: photoPath, upiId: upiId);

  factory Person.fromJson(Map<String, dynamic> json) => Person(
        name: JsonReader.string(json, 'name'),
        photoPath: JsonReader.optionalString(json, 'photoPath'),
        upiId: JsonReader.optionalString(json, 'upiId'),
      );
}
