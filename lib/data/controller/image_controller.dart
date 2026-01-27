import 'dart:typed_data';

import 'package:flutter_riverpod/legacy.dart';
import 'package:rayenglish/data/repository/storage_repository.dart';
import 'package:rayenglish/data/service/image_service.dart';

class ImageUploadState {
  final bool isLoading;
  final String? imageUrl;
  final double? uploadProgress;
  final String? errorMessage;
  final Uint8List? localImageBytes; // Для предпросмотра до загрузки

  ImageUploadState({
    this.isLoading = false,
    this.imageUrl,
    this.uploadProgress,
    this.errorMessage,
    this.localImageBytes,
  });

  ImageUploadState copyWith({
    bool? isLoading,
    String? imageUrl,
    double? uploadProgress,
    String? errorMessage,
    Uint8List? localImageBytes,
  }) {
    return ImageUploadState(
      isLoading: isLoading ?? this.isLoading,
      imageUrl: imageUrl ?? this.imageUrl,
      uploadProgress: uploadProgress ?? this.uploadProgress,
      errorMessage: errorMessage ?? this.errorMessage,
      localImageBytes: localImageBytes ?? this.localImageBytes,
    );
  }
}

final imageControllerProvider =
    StateNotifierProvider<ImageController, ImageUploadState>((ref) {
      return ImageController(
        ref.watch(storageRepositoryProvider),
        ref.watch(imageServiceProvider),
      );
    });

class ImageController extends StateNotifier<ImageUploadState> {
  ImageController(this._storageRepository, this._imageService)
    : super(ImageUploadState());
  final StorageRepository _storageRepository;
  final ImageService _imageService;

  Future<void> pickImage({
    int quailty = 50,
    int maxWidth = 1000,
    int maxHeight = 1000,
  }) async {
    try {
      state = state.copyWith(
        isLoading: true,
        errorMessage: null,
        uploadProgress: 0,
      );

      final compressedBytes = await _imageService.pickAndCompressImage(
        quailty: quailty,
        minHeight: maxHeight,
        minWidth: maxWidth,
      );

      if (compressedBytes == null) {
        state = state.copyWith(isLoading: false);
        return;
      }

      state = state.copyWith(
        isLoading: false,
        localImageBytes: compressedBytes,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
        localImageBytes: null,
      );
      throw Exception(e);
    }
  }

  Future<String?> uploadImage({String? folder}) async {
    final bytes = state.localImageBytes;

    if (bytes == null) return null;

    try {
      state = state.copyWith(
        isLoading: true,
        uploadProgress: 0,
      );

      final imageUrl = await _storageRepository.uploadImage(bytes);

      state = state.copyWith(
        isLoading: false,
        imageUrl: imageUrl,
        errorMessage: null,
        uploadProgress: 100,
      );

      return imageUrl;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<void> deleteImage(String imageUrl) async {
    try {
      state = state.copyWith(
        isLoading: true,
        errorMessage: null,
      );

      await _storageRepository.deleteImage(imageUrl);

      state.copyWith(
        isLoading: false,
      );
    } catch (e) {
      state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      throw Exception(e);
    }
  }
}
