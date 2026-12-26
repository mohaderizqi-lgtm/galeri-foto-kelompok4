import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/photo.dart';

class PhotoService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Stream<List<Photo>> streamPhotos() {
    return _supabase
        .from('photos')
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: false)
        .map((data) => data.map((item) => Photo.fromMap(item)).toList());
  }

  Future<List<Photo>> getPhotos({String? keyword}) async {
    var query = _supabase.from('photos').select();

    if (keyword != null && keyword.isNotEmpty) {
      query = query.ilike('title', '%$keyword%');
    }

    final data = await query.order('created_at', ascending: false);

    return data.map((item) => Photo.fromMap(item)).toList();
  }

  Future<Photo> createPhoto({
    required String title,
    String? description,
    required String imageUrl,
    required String imagePath,
  }) async {
    final data = await _supabase
        .from('photos')
        .insert({
          'title': title,
          'description': description,
          'image_url': imageUrl,
          'image_path': imagePath,
        })
        .select()
        .single();

    return Photo.fromMap(data);
  }

  Future<Photo> updatePhoto({
    required Photo photo,
    required String title,
    String? description,
    String? imageUrl,
    String? imagePath,
  }) async {
    final data = await _supabase
        .from('photos')
        .update({
          'title': title,
          'description': description,
          if (imageUrl != null) 'image_url': imageUrl,
          if (imagePath != null) 'image_path': imagePath,
        })
        .eq('id', photo.id)
        .select()
        .single();

    return Photo.fromMap(data);
  }

  Future<void> deletePhoto(Photo photo) async {
    await _supabase
        .from('photos')
        .delete()
        .eq('id', photo.id);
  }
}
