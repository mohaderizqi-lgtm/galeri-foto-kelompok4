import 'dart:async';
import 'package:image_picker/image_picker.dart';
import '../models/photo.dart';

abstract class PhotoService {
  Stream<List<Photo>> streamPhotos();

  Future<List<Photo>> getPhotos({String? keyword});

  Future<Photo> createPhoto({
    required String title,
    String? description,
    required XFile image,
  });

  Future<Photo> updatePhoto({
    required Photo photo,
    required String title,
    String? description,
    XFile? newImage,
  });

  Future<void> deletePhoto(Photo photo);
}
