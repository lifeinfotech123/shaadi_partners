import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../model/GetVendorReviewApi.dart';
import '../../../provider/vendor_registration_provider.dart';


class VendorReviewPage extends StatefulWidget {
  const VendorReviewPage({super.key});

  @override
  State<VendorReviewPage> createState() => _VendorReviewPageState();
}

class _VendorReviewPageState extends State<VendorReviewPage> {
  String vendorId = '';

  @override
  void initState() {
    super.initState();
    final vendorProvider = Provider.of<VendorRegistrationProvider>(context, listen: false);
    vendorProvider.fetchVendorReviews();
    initialize();
  }

  void initialize() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      vendorId = prefs.getString('vendor_id') ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => VendorRegistrationProvider()..fetchVendorReviews(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.keyboard_backspace, color: Colors.white),
          ),
          elevation: 0,
          backgroundColor: Colors.pink,
          title: const Text(
            'Vendor Reviews',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        body: SingleChildScrollView(
          child: Consumer<VendorRegistrationProvider>(
            builder: (context, vendorProvider, child) {
              if (vendorProvider.getVendorReview == null) {
                return const Center(child: CircularProgressIndicator());
              } else if (vendorProvider.getVendorReview!.data == null ||
                  vendorProvider.getVendorReview!.data!.isEmpty) {
                return _buildNoReviewWidget();
              } else {
                final reviews = vendorProvider.getVendorReview!.data!;
                return Column(
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(12),
                      itemCount: reviews.length,
                      itemBuilder: (context, index) {
                        final review = reviews[index];
                        return _buildReviewCard(review);
                      },
                    ),
                    // Add padding at the bottom
                    const SizedBox(height: 80), // You can adjust this value as needed
                  ],
                );
              }
            },
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: Colors.white,
          elevation: 8,
          child: Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: shareLink,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  icon: const Icon(Icons.share),
                  label: const Text(
                    'Share Vendor Profile',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Rest of the code remains the same...
  Widget _buildNoReviewWidget() {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.rate_review_outlined, size: 64, color: Colors.grey[400]),
              const SizedBox(height: 16),
              Text(
                provider.noReviewMessage, // Fetch the message dynamically
                style: TextStyle(fontSize: 18, color: Colors.grey[600], fontWeight: FontWeight.w500),
              ),
            ],
          ),
        );
      },
    );
  }

  void shareLink() {
    Share.share('https://shaadipartners.com/subcatpage.php?id=${vendorId}');
  }

  Widget _buildReviewCard(Data review) {
    double? rating = review.rating != null ? double.tryParse(review.rating!) : null;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blue[100],
                  child: Text(
                    (review.name != null && review.name!.isNotEmpty
                        ? review.name![0].toUpperCase()
                        : 'A'),
                    style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        review.name ?? 'Anonymous',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        _formatDate(review.date),
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                if (rating != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getRatingColor(rating),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star, size: 16, color: Colors.white),
                        const SizedBox(width: 4),
                        Text(
                          '${rating.toStringAsFixed(1)}',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            if (review.message != null && review.message!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                review.message!,
                style: TextStyle(fontSize: 14, color: Colors.grey[800], height: 1.4),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getRatingColor(double rating) {
    if (rating >= 4.5) return Colors.green;
    if (rating >= 3.5) return Colors.blue;
    if (rating >= 2.5) return Colors.orange;
    return Colors.red;
  }

  String _formatDate(String? date) {
    if (date == null) return 'Unknown date';
    try {
      final DateTime parsedDate = DateTime.parse(date);
      return DateFormat('MMM d, yyyy').format(parsedDate);
    } catch (e) {
      return date;
    }
  }
}