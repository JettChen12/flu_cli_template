import 'package:dio/dio.dart';

import '../models/photo_model.dart';
import '../utils/http/api_response.dart';
import '../utils/http/http_util.dart';

/// 照片服务示例
/// 演示如何使用 HttpUtil 进行网络请求
class PhotoService {
  final HttpUtil _http;

  PhotoService({HttpUtil? httpUtil}) : _http = httpUtil ?? HttpUtil();

  /// 获取照片列表
  /// 支持分页和取消请求
  Future<ApiResponse<List<PhotoModel>>> getPhotos({
    int page = 1,
    int limit = 20,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _http.get(
        '/photos',
        queryParameters: {
          '_page': page,
          '_limit': limit,
        },
        cancelToken: cancelToken,
      );

      final List<dynamic> data = response.data as List;
      final photos = data.map((json) => PhotoModel.fromJson(json)).toList();

      return ApiResponse.success(photos);
    } on DioException catch (e) {
      return ApiResponse.error(e.message ?? '获取照片列表失败');
    } catch (e) {
      return ApiResponse.error('未知错误: $e');
    }
  }

  /// 获取单个照片详情
  Future<ApiResponse<PhotoModel>> getPhotoById(
    int id, {
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _http.get(
        '/photos/$id',
        cancelToken: cancelToken,
      );

      final photo = PhotoModel.fromJson(response.data);
      return ApiResponse.success(photo);
    } on DioException catch (e) {
      return ApiResponse.error(e.message ?? '获取照片详情失败');
    } catch (e) {
      return ApiResponse.error('未知错误: $e');
    }
  }

  /// 下载照片
  /// 支持进度回调
  Future<ApiResponse<String>> downloadPhoto(
    String url,
    String savePath, {
    ProgressCallback? onProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      await _http.download(
        url,
        savePath,
        onProgress: onProgress,
        cancelToken: cancelToken,
      );

      return ApiResponse.success(savePath);
    } on DioException catch (e) {
      return ApiResponse.error(e.message ?? '下载失败');
    } catch (e) {
      return ApiResponse.error('未知错误: $e');
    }
  }
}
