import 'dart:convert';
import 'package:http/http.dart' as http;

import 'model/address_model.dart';


class ApiService {
static  Future<AddressModel?> getAddress(double lat,double lng) async {
    String key = "AIzaSyASt9XlE3yb6gaCFkqVh8epwUdSs0GjeEE";
    String url = "https://maps.googleapis.com/maps/api/geocode/json?latlng=$lat,$lng&key=$key";
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = jsonDecode(response.body);
       return AddressModel.fromJson(data);
      }
    } catch (e) {
      return null;
    } finally {}
    return null;
  }
}
