import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'api_service.dart';
import 'api_provider.dart';

class ContentListScreen extends StatefulWidget {
  final String mediaType;
  final String categoryId;

  const ContentListScreen({
    super.key,
    required this.mediaType,
    required this.categoryId,
  });

  @override
  State<ContentListScreen> createState() => _ContentListScreenState();
}

class _ContentListScreenState extends State<ContentListScreen> {
  late Future<List<dynamic>> _contentFuture;
  ApiService? _apiService;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Obtain the ApiService from the provider
    _apiService = Provider.of<ApiProvider>(context).apiService;
    // Fetch content only if the ApiService is available
    if (_apiService != null) {
      _contentFuture = _fetchContent();
    } else {
      // Handle the case where the apiService is null
      _contentFuture = Future.error('API Service not available');
    }
  }

  Future<List<dynamic>> _fetchContent() {
    // Ensure we have a non-null ApiService before proceeding
    if (_apiService == null) {
      return Future.error('API Service not available');
    }

    switch (widget.mediaType) {
      case 'Live TV':
        return _apiService!.getLiveStreams(categoryId: widget.categoryId);
      case 'Movies':
        return _apiService!.getVodStreams(categoryId: widget.categoryId);
      case 'Series':
        return _apiService!.getSeries(categoryId: widget.categoryId);
      default:
        return Future.value([]);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_apiService == null) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.mediaType)),
        body: const Center(
          child: Text('Error: API Service is not initialized.'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mediaType),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _contentFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No content found.'));
          } else {
            final content = snapshot.data!;
            return ListView.builder(
              itemCount: content.length,
              itemBuilder: (context, index) {
                final item = content[index];
                return ListTile(
                  leading: item['stream_icon'] != null
                      ? Image.network(item['stream_icon'])
                      : const Icon(Icons.movie),
                  title: Text(item['name'] ?? 'No name'),
                  onTap: () {
                    final streamId = item['stream_id'].toString();
                    final streamType = widget.mediaType == 'Live TV'
                        ? 'live'
                        : (widget.mediaType == 'Movies' ? 'movie' : 'series');
                    final extension = item['container_extension'] ?? (widget.mediaType == 'Live TV' ? 'ts' : 'mp4');
                    final url =
                        '${_apiService!.baseUrl}/$streamType/${_apiService!.username}/${_apiService!.password}/$streamId.$extension';
                    context.go('/home/player', extra: {'videoUrl': url});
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
