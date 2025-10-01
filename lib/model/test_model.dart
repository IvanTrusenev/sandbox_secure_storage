import 'package:json_annotation/json_annotation.dart';

part 'test_model.g.dart';

@JsonSerializable()
class TestModel {
  const TestModel({this.secret = ''});

  factory TestModel.fromJson(Map<String, dynamic> json) =>
      _$TestModelFromJson(json);

  final String secret;

  Map<String, dynamic> toJson() => _$TestModelToJson(this);
}
