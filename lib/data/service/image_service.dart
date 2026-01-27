import 'dart:typed_data';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_picker_for_web/image_picker_for_web.dart';

final imageServiceProvider = Provider((ref) => ImageService());

class ImageService {
  final _picker = ImagePickerPlugin();

  Future<Uint8List?> pickAndCompressImage({
    int quailty = 50,
    int minWidth = 1000,
    int minHeight = 1000,
  }) async {
    try {
      final pickedImage = await _picker.getImageFromSource(
        source: ImageSource.gallery,
      );

      if (pickedImage == null) return null;

      final bytes = await pickedImage.readAsBytes();
      final compressedBytes = await FlutterImageCompress.compressWithList(
        bytes,
        minHeight: minHeight,
        minWidth: minWidth,
        quality: quailty,
      );

      return Uint8List.fromList(compressedBytes);
    } catch (e) {
      throw Exception('image pick error: $e');
    }
  }
}
