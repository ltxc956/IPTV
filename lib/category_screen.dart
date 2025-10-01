import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'api_provider.dart';
import 'api_service.dart';

class CategoryScreen extends StatefulWidget {
  final String mediaType;

  const CategoryScreen({super.key, required this.mediaType});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  late Future<List<dynamic>> _categoryFuture;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final apiService = Provider.of<ApiProvider>(context).apiService;
    if (apiService != null) {
      _categoryFuture = _fetchCategories(apiService);
    } else {
      // Handle the case where the apiService is null, maybe pop the route
      // or show an error.
      _categoryFuture = Future.error('API Service not available');
    }
  }

  Future<List<dynamic>> _fetchCategories(ApiService apiService) {
    switch (widget.mediaType) {
      case 'Live TV':
        return apiService.getLiveStreamCategories();
      case 'Movies':
        return apiService.getVodCategories();
      case 'Series':
        return apiService.getSeriesCategories();
      default:
        return Future.value([]); // Return empty list for unknown types
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.mediaType} Categories'),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _categoryFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No categories found.'));
          } else {
            final categories = snapshot.data!;
            return ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final categoryId = category['category_id'].toString();
                final categoryName = category['category_name'] as String;

                return ListTile(
                  title: Text(categoryName),
                  onTap: () {
                    context.go('/home/category/${widget.mediaType}/content/$categoryId');
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}
