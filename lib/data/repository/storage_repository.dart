import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final storageRepositoryProvider = Provider((ref) => StorageRepository());

class StorageRepository {
  final SupabaseClient _supabase = Supabase.instance.client;
  static const String _bucketName = 'files';

  Future<String?> uploadImage(
    Uint8List bytes, {
    String? folder,
  }) async {
    final user = _supabase.auth.currentUser;

    if (user == null) return null;

    try {
      final fileName =
          'cover-${DateTime.now().millisecondsSinceEpoch.toString()}.png';
      final fullPath = '${user.id}/$folder/$fileName';

      await _supabase.storage.from(_bucketName).uploadBinary(fullPath, bytes);

      String publicUrl = _supabase.storage
          .from(_bucketName)
          .getPublicUrl(fullPath);

      return publicUrl;
    } on StorageException catch (e) {
      throw Exception('image upload error: $e');
    } catch (e) {
      throw Exception('image upload error: $e');
    }
  }

  Future<void> deleteImage(
    String imageUrl,
  ) async {
    try {
      debugPrint('Удаляем фото...');
      final user = Supabase.instance.client.auth.currentUser;

      if (user == null) return;

      final Uri uri = Uri.parse(imageUrl);

      final segments = uri.pathSegments;
      final publicIndex = segments.indexOf('public');
      debugPrint('Public index: $publicIndex');
      if (publicIndex == -1 || publicIndex >= segments.length - 1) {
        debugPrint('Неверный формат URL');
        throw Exception('Неверный формат URL изображения');
      }

      final bucketIndex = publicIndex + 1;
      final filePath = segments.sublist(bucketIndex + 1).join('/');

      debugPrint('🔍 Извлеченный путь к файлу: $filePath');

      await _supabase.storage.from(_bucketName).remove([filePath]);

      debugPrint('Удалили успешно...');
    } on StorageException catch (e) {
      throw Exception('Exception delete image: ${e.message}');
    } catch (e) {
      throw Exception('Exception delete image: $e');
    }
  }
}
