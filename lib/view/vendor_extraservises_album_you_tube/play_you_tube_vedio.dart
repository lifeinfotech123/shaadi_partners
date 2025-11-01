import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../provider/vendor_registration_provider.dart';
import '../vendor_dashboard/bottom_navigation_bar.dart';

class YouTubePlayerScreen extends StatefulWidget {
  final String videoId;

  const YouTubePlayerScreen({Key? key, required this.videoId})
      : super(key: key);

  @override
  State<YouTubePlayerScreen> createState() => _YouTubePlayerScreenState();
}

class _YouTubePlayerScreenState extends State<YouTubePlayerScreen> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
      ),
    );
    _initializeData();
  }

  Future<void> _initializeData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? newsavedvendorId = prefs.getString('vendor_id');

    if (newsavedvendorId == null || newsavedvendorId.isEmpty) {
      print('Error: vendor_id is null or empty!');
      return;
    }

    final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
    print('vendorId::::newsavedvendorId:::::::: $newsavedvendorId');

    await provider.getVendorVendorsExtraServicesByVendorId(newsavedvendorId);
    // _showSuccessDialog(context);
    setState(() {});
    print("vendorId::::::::::$newsavedvendorId");
  }


  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("YouTube Video"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: YoutubePlayerBuilder(
        player: YoutubePlayer(controller: _controller),
        builder: (context, player) {
          return Column(
            children: [
              player,
              const SizedBox(height: 10),
              const Text(
                "Enjoy your video!",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          );
        },
      ),
    );
  }
}
