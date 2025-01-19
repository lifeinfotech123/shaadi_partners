import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;
import '../../../model/vendor_category_api.dart';

class VendorsScreen extends StatefulWidget {
  @override
  _VendorsScreenState createState() => _VendorsScreenState();
}

class _VendorsScreenState extends State<VendorsScreen> {
  Future<VendorCategoryApi?>? _vendorData;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    fetchVendorCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          'Wedding Vendors',
          style: TextStyle(
            color: Colors.pink[400],
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.pink[400]),
            onPressed: () {
              // Implement search functionality
            },
          ),
        ],
      ),
      body: FutureBuilder<VendorCategoryApi?>(
        future: _vendorData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.pink[400]!),
              ),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 60, color: Colors.pink[300]),
                  SizedBox(height: 16),
                  Text(
                    'Oops! Something went wrong',
                    style: TextStyle(fontSize: 18, color: Colors.grey[800]),
                  ),
                  TextButton(
                    onPressed: () => fetchVendorCategories(),
                    child: Text('Try Again'),
                  ),
                ],
              ),
            );
          } else if (!snapshot.hasData || snapshot.data?.data == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox, size: 60, color: Colors.grey[400]),
                  SizedBox(height: 16),
                  Text(
                    'No Vendors Available',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }

          final categories = snapshot.data!.data!;
          return RefreshIndicator(
            color: Colors.pink[400],
            onRefresh: () => fetchVendorCategories(),
            child: GridView.builder(
              controller: _scrollController,
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return Hero(
                  tag: 'vendor_${category.adminCid}',
                  child: Material(
                    borderRadius: BorderRadius.circular(16),
                    elevation: 4,
                    child: InkWell(
                      onTap: () {
                        // Navigate to vendor details
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.white,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              flex: 3,
                              child: ClipRRect(
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(16),
                                ),
                                // child: CachedNetworkImage(
                                //   imageUrl: (category.pic ?? ''),
                                //   fit: BoxFit.cover,
                                //   placeholder: (context, url) => Container(
                                //     color: Colors.grey[200],
                                //     child: Center(
                                //       child: CircularProgressIndicator(
                                //         valueColor: AlwaysStoppedAnimation<Color>(
                                //           Colors.pink[200]!,
                                //         ),
                                //       ),
                                //     ),
                                //   ),
                                //   errorWidget: (context, url, error) => Container(
                                //     color: Colors.grey[200],
                                //     child: Icon(
                                //       Icons.image_not_supported,
                                //       color: Colors.grey[400],
                                //     ),
                                //   ),
                                // ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Padding(
                                padding: EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      category.adminCatname ?? 'No Name',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.grey[800],
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      'ID: ${category.adminCid ?? 'N/A'}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    Spacer(),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.calendar_today,
                                          size: 12,
                                          color: Colors.pink[300],
                                        ),
                                        SizedBox(width: 4),
                                        Expanded(
                                          child: Text(
                                            category.dor ?? '',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey[600],
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Future<void> fetchVendorCategories() async {
    try {
      final response = await http.get(
        Uri.parse('https://shaadipartners.com/api/vender-category-api.php'),
      );

      if (response.statusCode == 200) {
        setState(() {
          _vendorData = Future.value(
            VendorCategoryApi.fromJson(json.decode(response.body)),
          );
        });
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      setState(() {
        _vendorData = Future.error('Failed to load data');
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}