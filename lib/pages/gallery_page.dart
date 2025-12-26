import 'package:flutter/material.dart';
import '../core/base/base_list_page.dart';
import '../models/photo_model.dart';
import '../viewmodels/gallery_viewmodel.dart';

/// 照片画廊页面
/// 演示网络请求、列表分页、下拉刷新、取消请求
class GalleryPage extends BaseListPage<PhotoModel, GalleryViewModel> {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState
    extends BaseListPageState<PhotoModel, GalleryViewModel, GalleryPage> {
  @override
  GalleryViewModel createViewModel() => GalleryViewModel();

  @override
  String get title => '照片画廊';

  List<Widget>? buildActions() {
    return [
      // 取消请求按钮
      IconButton(
        icon: const Icon(Icons.cancel),
        onPressed: () {
          viewModel.cancelRequest();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('已取消请求')),
          );
        },
        tooltip: '取消请求',
      ),
    ];
  }

  @override
  Widget buildItem(BuildContext context, PhotoModel item, int index) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            item.thumbnailUrl,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 60,
                height: 60,
                color: Colors.grey[300],
                child: const Icon(Icons.error),
              );
            },
          ),
        ),
        title: Text(
          item.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text('ID: ${item.id}'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          // 跳转到详情页
          _showPhotoDetail(item);
        },
      ),
    );
  }

  void _showPhotoDetail(PhotoModel photo) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('照片 #${photo.id}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              photo.url,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 200,
                  color: Colors.grey[300],
                  child: const Center(child: Icon(Icons.error)),
                );
              },
            ),
            const SizedBox(height: 16),
            Text(
              photo.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('关闭'),
          ),
        ],
      ),
    );
  }
}
