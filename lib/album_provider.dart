import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:json_riverpod_practise/album_model.dart';

final albumProvider = FutureProvider<List<AlbumModel>>((ref) async {
  return fetchAlbums();
});

Future<List<AlbumModel>> fetchAlbums() async {
  try {
    final response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/posts"),
    );
    if (response.statusCode == 200) {
      final jsondata = jsonDecode(response.body);
      final albumData = List<AlbumModel>.from(
        jsondata.map((json) => AlbumModel.fromJson(json)),
      );
      return albumData;
    } else {
      throw Exception("Failed to load album data");
    }
  } catch (e) {
    throw Exception("Error fetching album data: $e");
  }
}
