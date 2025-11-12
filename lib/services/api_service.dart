import 'package:bab5/models/field1_model.dart';
import 'package:bab5/models/field2_model.dart';
import 'package:bab5/models/field3_model.dart';
import 'package:dio/dio.dart';

class ApiService {
  Dio dio = Dio();

  final String readKey = "Q1R8E3YB72PNG6DX";

  String field1Url =
      "https://api.thingspeak.com/channels/3159217/fields/1/last.json?api_key=";
  String field2Url =
      "https://api.thingspeak.com/channels/3159217/fields/2/last.json?api_key=";
  String field3Url =
      "https://api.thingspeak.com/channels/3159217/fields/3/last.json?api_key=";

  Future<Field1Model> getField1() async {
    try {
      final response = await dio.get("$field1Url$readKey");
      return Field1Model.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<Field2Model> getField2() async {
    try {
      final response = await dio.get("$field2Url$readKey");
      return Field2Model.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<Field3Model> getField3() async {
    try {
      final response = await dio.get("$field3Url$readKey");
      return Field3Model.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
