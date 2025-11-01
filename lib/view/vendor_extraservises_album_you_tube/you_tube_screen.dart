import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/view/vendor_extraservises_album_you_tube/play_you_tube_vedio.dart';
import 'package:shadi_flutter_master/widgets/main_app_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../provider/vendor_registration_provider.dart';
import '../vendor_dashboard/bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class YouTubeScreen extends StatefulWidget {
  const YouTubeScreen({super.key});

  @override
  State<YouTubeScreen> createState() => _YouTubeScreenState();
}

class _YouTubeScreenState extends State<YouTubeScreen> {
  final TextEditingController _youtubeUrlController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? newsavedvendorId = prefs.getString('vendor_id');

    final provider =
    Provider.of<VendorRegistrationProvider>(context, listen: false);
    print('vendorId::::newsavedvendorId::::::::${newsavedvendorId ?? ""}');
    provider.getVendorVideosByVendorId(newsavedvendorId!);
  }

  Future<void> _refreshData() async {
    await _initializeData();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<VendorRegistrationProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: const Text(
          'YouTube',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: _buildVideosSection(provider),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: MainAppButton(
                text: 'Upload Video',
                onPressed: () {
                  _showYouTubeDialog(provider);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showYouTubeDialog(VendorRegistrationProvider provider) async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Text(
            'Enter YouTube URL',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: TextField(
            controller: _youtubeUrlController,
            decoration: const InputDecoration(
              labelText: 'YouTube URL',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final url = _youtubeUrlController.text.trim();
                if (url.isNotEmpty) {
                  provider.uploadYouTubeVedios(context, url);
                  scaffoldMessenger.showSnackBar(
                    const SnackBar(
                      content: Text('Video Uploaded Successfully'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  _showSuccessDialog(context);
                }
                Navigator.of(context).pop();
              },
              child: const Text('Submit'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildVideosSection(VendorRegistrationProvider provider) {
    if (provider.getVendorVideoByID == null) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            "No Data Found. User hasn't uploaded any videos.",
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
        ),
      );
    }

    if (provider.getVendorVideoByID!.data == null ||
        provider.getVendorVideoByID!.data!.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.pinkAccent),
      );
    }

    var videoDataList = provider.getVendorVideoByID!.data!;

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Vendor Videos',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.pinkAccent,
              ),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: videoDataList.length,
            itemBuilder: (context, index) {
              var videoData = videoDataList[index];
              String? videoId = _extractYouTubeVideoId(videoData.videoLink ?? '');

              return Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: InkWell(
                    onTap: () {
                      if (videoId != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                YouTubePlayerScreen(videoId: videoId),
                          ),
                        );
                      }
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.pink.shade50,
                              borderRadius: BorderRadius.circular(10),
                              image: videoId != null
                                  ? DecorationImage(
                                image: NetworkImage(
                                  'https://img.youtube.com/vi/$videoId/0.jpg',
                                ),
                                fit: BoxFit.cover,
                              )
                                  : null,
                            ),
                            child: videoId == null
                                ? const Icon(Icons.broken_image,
                                color: Colors.grey)
                                : null,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Video ${index + 1}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  videoData.videoLink ?? "No link available",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.play_circle_fill,
                              color: Colors.pinkAccent,
                              size: 30,
                            ),
                            onPressed: () {
                              if (videoId != null) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        YouTubePlayerScreen(videoId: videoId),
                                  ),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Success', style: TextStyle(fontWeight: FontWeight.bold)),
          content: const Text('Video loaded successfully!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => VendorBottomNavigationBar()),
                );
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  String? _extractYouTubeVideoId(String url) {
    final regExp = RegExp(
        r'(?:(?:https?:\/\/)?(?:www\.)?(?:youtube\.com\/(?:watch\?v=|embed\/|v\/|.+?\/)|youtu\.be\/))([a-zA-Z0-9_-]{11})');
    final match = regExp.firstMatch(url);
    return match?.group(1);
  }
}
