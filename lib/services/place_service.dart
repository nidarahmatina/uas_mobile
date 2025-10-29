import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/place_model.dart';

class PlaceService {
  Future<List<Place>> loadPlaces() async {
    final jsonString = await rootBundle.loadString('assets/data/places.json');
    final List<dynamic> jsonData = json.decode(jsonString);
    return jsonData.map((e) => Place.fromJson(e)).toList();
  }
}
