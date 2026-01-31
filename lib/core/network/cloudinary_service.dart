import 'dart:io';

import 'package:cloudinary_public/cloudinary_public.dart';

/// Service to handle uploads to Cloudinary.
///
/// Only student images are uploaded. If the upload fails a local copy is
/// stored instead.
class CloudinaryService {
  final CloudinaryPublic _cloudinary;
  CloudinaryService() : _cloudinary = CloudinaryPublic('', '', cache: false);

  /// Upload an image to Cloudinary and return the secure URL.
  ///
  /// Returns `null` if the upload fails.
  Future<String?> uploadImage(File image) async {
    try {
      final response = await _cloudinary.uploadFile(
        CloudinaryFile.fromFile(
          image.path,
          resourceType: CloudinaryResourceType.Image,
        ),
      );
      return response.secureUrl;
    } catch (e) {
      return null;
    }
  }
}
