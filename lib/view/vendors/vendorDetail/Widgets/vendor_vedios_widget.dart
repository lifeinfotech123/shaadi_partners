
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provider/vendor_registration_provider.dart';
class VideosSection extends StatefulWidget {
  final VendorRegistrationProvider provider;

  const VideosSection({Key? key, required this.provider}) : super(key: key);

  @override
  State<VideosSection> createState() => _VideosSectionState();
}


class _VideosSectionState extends State<VideosSection> {
  @override
  void initState() {
    final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
    // print('vendorId::::newsavedvendorId:::::::: $newsavedvendorId');
    // provider.getVendorVendorsExtraServicesByVendorId();
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    if (widget.provider.getVendorVideoByID == null) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Text(
            "No Data Found. User hasn't uploaded any videos.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
          ),
        ),
      );
    }

    if (widget.provider.getVendorVideoByID!.data == null ||
        widget.provider.getVendorVideoByID!.data!.isEmpty) {
      return Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
        ),
      );
    }

    var videoDataList = widget.provider.getVendorVideoByID!.data!;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.green.shade50, Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.green.shade100.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Vendor Videos',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade900,
              ),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: videoDataList.length,
            itemBuilder: (context, index) {
              var videoData = videoDataList[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: InkWell(
                  onTap: () {
                    if (videoData.videoLink != null) {
                      // Uncomment to launch URL
                      // _launchURL(videoData.videoLink!);
                    }
                  },
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade200,
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.video_library,
                              color: Colors.green.shade700,
                              size: 30,
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Video ${index + 1}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 4),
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
                            icon: Icon(
                              Icons.play_circle_fill,
                              color: Colors.green.shade700,
                              size: 30,
                            ),
                            onPressed: () {
                              if (videoData.videoLink != null) {
                                // Uncomment to launch URL
                                // _launchURL(videoData.videoLink!);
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
}