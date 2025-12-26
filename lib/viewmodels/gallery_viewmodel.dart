import 'package:dio/dio.dart';
import '../core/base/base_list_viewmodel.dart';
import '../models/photo_model.dart';
import '../services/photo_service.dart';

/// 照片画廊 ViewModel
/// 演示如何使用网络层和取消请求
class GalleryViewModel extends BaseListViewModel<PhotoModel> {
  final PhotoService _photoService;
  CancelToken? _cancelToken;

  GalleryViewModel({PhotoService? photoService})
      : _photoService = photoService ?? PhotoService();

  @override
  Future<List<PhotoModel>> fetchPage({
    required int page,
    required int pageSize,
  }) async {
    // 创建新的 CancelToken
    _cancelToken = CancelToken();

    final response = await _photoService.getPhotos(
      page: page,
      limit: pageSize,
      cancelToken: _cancelToken,
    );

    if (response.isSuccess) {
      return response.data!;
    } else {
      throw Exception(response.message);
    }
  }

  /// 取消当前请求
  void cancelRequest() {
    _cancelToken?.cancel('用户取消请求');
  }

  @override
  void dispose() {
    // 清理时取消所有请求
    _cancelToken?.cancel();
    super.dispose();
  }
}
