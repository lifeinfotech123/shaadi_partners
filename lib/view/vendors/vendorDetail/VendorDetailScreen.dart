import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/widgets/custom_textfield.dart';
import 'package:shadi_flutter_master/widgets/main_app_button.dart';
import 'package:share_plus/share_plus.dart';
import '../../../model/get_data_by_vendorID.dart';
import '../../../provider/vendor_registration_provider.dart';
import 'package:url_launcher/url_launcher.dart';

void _launchURL(String url) async {
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}

String? _getYouTubeThumbnail(String? url) {
  if (url == null) return null;

  RegExp regExp = RegExp(
    r"(?:https?:\/\/)?(?:www\.)?(?:youtube\.com\/(?:[^\/\n\s]+\/\S+\/|(?:v|e(?:mbed)?)\/|.*[?&]v=)|youtu\.be\/)([a-zA-Z0-9_-]{11})",
    caseSensitive: false,
    multiLine: false,
  );

  var match = regExp.firstMatch(url);
  if (match != null && match.groupCount >= 1) {
    return "https://img.youtube.com/vi/${match.group(1)}/hqdefault.jpg";
  }

  return null;
}


class VendorDetailScreen extends StatefulWidget {
  final String vendorId;

  const VendorDetailScreen({Key? key, required this.vendorId,})
      : super(key: key);

  @override
  State<VendorDetailScreen> createState() => _VendorDetailScreenState();
}

class _VendorDetailScreenState extends State<VendorDetailScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
          Provider.of<VendorRegistrationProvider>(context, listen: false);
      provider.getDetailByVendorId(widget.vendorId);
      provider.getReviewByVendorId(widget.vendorId);
      provider.getVendorGalleryImagesByVendorId(widget.vendorId);
      provider.getVendorContactUsByVendorId(widget.vendorId);
        provider.getVendorVideosByVendorId(widget.vendorId);
      provider.getVendorVendorsExtraServicesByVendorId(widget.vendorId);
      provider.fetchDataForVendor(widget.vendorId);
    });

    setState(() {

    });
    super.initState();
  }

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileNoController = TextEditingController();
  final _budgetController = TextEditingController();
  final _serviceController = TextEditingController();
  final _dateController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              elevation: 0,
              backgroundColor: Colors.white,
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            body: Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.pinkAccent),
              ),
            ),
          );
        }

        if (provider.getDataByVendorID == null) {
          return Scaffold(
            appBar: AppBar(title: Text("Vendor Details",style: TextStyle(color: Colors.white),)),
            body: Center(child: Text("No data found.")),
          );
        }

        final vendorData = provider.getDataByVendorID;

        return Scaffold(
          backgroundColor: Colors.white,
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 250.0,
                floating: false,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(

                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        "https://shaadipartners.com/uplode/"+vendorData!.data!.pic.toString(),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(color: Colors.deepPurple[100]);
                        },
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0.5),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildListDelegate([
                  _buildDetailSection(vendorData),
                  _buildReviewSection(provider),
                  _buildGallerySection(provider),
                  // _buildContactUsSection(provider),
                  _buildVideosSection(provider),
                  _buildExtraServicesSection(provider),
                  _customerEnquiry(),
                  _submitReviewDesign(context),
                ]),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailSection(GetDataByVendorID vendorData) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white,
              Colors.blue.shade50.withOpacity(0.5),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.shade100.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAnimatedDetailRow(
                icon: Icons.person,
                label: "Name",
                value: vendorData.data!.name.toString(),
                iconColor: Colors.blue.shade700,
              ),
              const SizedBox(height: 12),
              _buildAnimatedDetailRow(
                icon: Icons.email,
                label: "Email",
                value: vendorData.data!.email.toString(),
                iconColor: Colors.green.shade700,
              ),
              const SizedBox(height: 12),

              const SizedBox(height: 12),
              _buildAnimatedDetailRow(
                icon: Icons.location_on,
                label: "Location",
                value: "${vendorData.data!.districtName.toString()}, ${vendorData.data!.state_name.toString()}",
                iconColor: Colors.red.shade700,
              ),
              const SizedBox(height: 12),
              _buildAnimatedDetailRow(
                icon: Icons.attach_money,
                label: "Price",
                value: vendorData.data!.price.toString(),
                iconColor: Colors.orange.shade700,
              ),
              if (vendorData.data!.aboutYou != null) ...[
                const SizedBox(height: 12),
                _buildAnimatedDetailRow(
                  icon: Icons.info,
                  label: "About",
                  value: vendorData.data!.aboutYou.toString(),
                  iconColor: Colors.teal.shade700,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedDetailRow({
    required IconData icon,
    required String label,
    required String value,
    required Color iconColor,
  }) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 300),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, opacity, child) {
        return Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: Offset(opacity * -10, 0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        value,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }



  Widget _buildReviewSection(VendorRegistrationProvider provider) {
    if (provider.reviewByVendorID?.data == null ||
        provider.reviewByVendorID!.data!.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Text(
            'No reviews available',
            style: TextStyle(
              color: Colors.blueGrey[600],
              fontSize: 16,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Customer Reviews',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.deepPurple[800],
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: provider.reviewByVendorID!.data!.length,
            itemBuilder: (context, index) {
              var review = provider.reviewByVendorID!.data![index];
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white,
                      Colors.deepPurple.shade50.withOpacity(0.3),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.shade100.withOpacity(0.5),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Card(
                  elevation: 0,
                  margin: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.deepPurple.shade100,
                                    Colors.deepPurple.shade200,
                                  ],
                                ),
                              ),
                              child: CircleAvatar(
                                backgroundColor: Colors.transparent,
                                child: Text(
                                  review.name?.substring(0, 1).toUpperCase() ?? '?',
                                  style: TextStyle(
                                    color: Colors.deepPurple[800],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    review.name ?? 'Anonymous',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                      color: Colors.deepPurple[900],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          review.message ?? 'No message',
                          style: TextStyle(
                            color: Colors.blueGrey[700],
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                      ],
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



  Widget _buildGallerySection(VendorRegistrationProvider provider) {
    // Check if the gallery data is null or empty
    if (provider.getVendorGalleryImagesByID == null ||
        provider.getVendorGalleryImagesByID!.data == null ||
        provider.getVendorGalleryImagesByID!.data!.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Text(
            'No gallery image found',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
          ),
        ),
      );
    }

    var galleryData = provider.getVendorGalleryImagesByID!.data;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Gallery',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16.0,
              mainAxisSpacing: 16.0,
              childAspectRatio: 1,
            ),
            itemCount: galleryData!.length,
            itemBuilder: (context, index) {
              var imageData = galleryData[index];
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      imageData.pic == null || imageData.pic!.isEmpty
                          ? Image.asset(
                              "assets/images/defaultimg.jpg",
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            )
                          : Image.network(
                              "https://shaadipartners.com/uplode/${imageData.pic}",
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  height: 200,
                                  color: Colors.grey[200],
                                  child: const Icon(
                                    Icons.image_not_supported,
                                    size: 50,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                            ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildContactUsSection(VendorRegistrationProvider provider) {
    if (provider.getVendorContactUsByID == null) {
      // If the data is null (e.g., due to 404), show "No Data Found"
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Text(
            'No Contact US Data Found',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
          ),
        ),
      );
    }

    if (provider.getVendorContactUsByID!.data == null ||
        provider.getVendorContactUsByID!.data!.isEmpty) {
      // If data is empty, show a loading indicator or other placeholder
      return _buildLoadingIndicator();
    }

    var contactData = provider.getVendorContactUsByID!.data![0];

    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade100.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Contact Information',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          SizedBox(height: 15),
          _buildContactInfoRow(
              Icons.person, "Vendor Name", contactData.name ?? 'N/A'),
          _buildContactInfoRow(
              Icons.email, "Email", contactData.email ?? 'N/A'),
          // _buildContactInfoRow(
          //     Icons.phone, "Phone Number", contactData.number ?? 'N/A'),
          _buildContactInfoRow(Icons.calendar_today, "Service Date",
              contactData.serviceDate ?? 'N/A'),
          _buildContactInfoRow(
              Icons.attach_money, "Budget", contactData.budget ?? 'N/A'),
        ],
      ),
    );
  }

  Widget _buildContactInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue.shade700, size: 24),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.blue.shade900,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideosSection(VendorRegistrationProvider provider) {
    if (provider.getVendorVideoByID == null) {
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

    if (provider.getVendorVideoByID!.data == null ||
        provider.getVendorVideoByID!.data!.isEmpty) {
      return _buildLoadingIndicator();
    }

    var videoDataList = provider.getVendorVideoByID!.data!;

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
              String? videoLink = videoData.videoLink;
              String? thumbnailUrl = _getYouTubeThumbnail(videoLink);

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: InkWell(
                  onTap: () {
                    if (videoLink != null) {
                      _launchURL(videoLink);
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
                            width: 80,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: thumbnailUrl != null
                                ? ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                thumbnailUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => Icon(
                                  Icons.video_library,
                                  color: Colors.green.shade700,
                                  size: 40,
                                ),
                              ),
                            )
                                : Icon(
                              Icons.video_library,
                              color: Colors.green.shade700,
                              size: 40,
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
                                  videoLink ?? "No link available",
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
                              if (videoLink != null) {
                                _launchURL(videoLink);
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




  Widget _buildExtraServicesSection(VendorRegistrationProvider provider) {
    if (provider.getVendorExtraServicesByID == null) {
      // Show "No Data Found" if the data is null due to 404
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Text(
            'No Extra Services Data Found',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
          ),
        ),
      );
    }

    if (provider.getVendorExtraServicesByID!.data == null ||
        provider.getVendorExtraServicesByID!.data!.isEmpty) {
      // If data is empty, show a loading indicator or placeholder
      return _buildLoadingIndicator();
    }

    var extraServicesList = provider.getVendorExtraServicesByID!.data!;

    return Container(
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.shade100.withOpacity(0.5),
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
              'Extra Services',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.purple.shade800,
              ),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: extraServicesList.length,
            itemBuilder: (context, index) {
              var serviceData = extraServicesList[index];
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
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
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.purple.shade100,
                      child: Icon(Icons.design_services,
                          color: Colors.purple.shade700),
                    ),
                    title: Text(
                      serviceData.service ?? "No service available",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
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

  Widget _buildLoadingIndicator() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
        ),
      ),
    );
  }

  Widget _customerEnquiry() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blue.shade50,
            Colors.pinkAccent.shade100,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Customer Enquiry',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.pinkAccent,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _nameController,
              labelText: 'Full Name',
              prefixIcon: Icons.person,
              validator: (value) =>
              (value == null || value.trim().isEmpty) ? 'Enter your full name' : null,
            ),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _emailController,
              labelText: 'Email Address',
              prefixIcon: Icons.email,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Enter your email';
                }
                final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                if (!emailRegex.hasMatch(value)) {
                  return 'Enter a valid email address';
                }
                return null;
              },
            ),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _mobileNoController,
              labelText: 'Mobile Number',
              prefixIcon: Icons.phone,
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Enter your mobile number';
                }
                if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                  return 'Enter a valid 10-digit mobile number';
                }
                return null;
              },
            ),
            const SizedBox(height: 8),
            _buildDateField(),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _budgetController.text.isNotEmpty ? _budgetController.text : null,
              decoration: InputDecoration(
                labelText: 'Budget',
                prefixIcon: Icon(Icons.money_outlined),
                border: OutlineInputBorder(),
              ),
              items: [
                '₹500000 to ₹1000000',
                '₹1000001 to ₹1500000',
                '₹1500001 to ₹2500000',
                '₹2500001 to ₹5000000',
                '₹5000001 to ₹7000000',
                '₹5000000+',
              ].map((range) {
                return DropdownMenuItem<String>(
                  value: range,
                  child: Text(range),
                );
              }).toList(),
              onChanged: (value) {
                _budgetController.text = value ?? '';
              },
              validator: (value) => value == null || value.isEmpty ? 'Select your budget' : null,
            ),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _serviceController,
              labelText: 'Service Type',
              prefixIcon: Icons.design_services,
              validator: (value) =>
              (value == null || value.trim().isEmpty) ? 'Enter service type' : null,
            ),
            const SizedBox(height: 16),
            MainAppButton(
              onPressed: () {
                if (_formKey.currentState?.validate() ?? false) {
                  final provider =
                  Provider.of<VendorRegistrationProvider>(context, listen: false);
                  provider.enquireForm(
                    context: context,
                    vendor_ID: widget.vendorId,
                    name: _nameController.text,
                    email: _emailController.text,
                    mobileNo: _mobileNoController.text,
                    details: _dateController.text,
                    budget: _budgetController.text,
                    service: _serviceController.text,
                  );
                }
              },
              text: 'Submit Enquiry',
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    required IconData prefixIcon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(prefixIcon, color: Colors.pinkAccent.shade700),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.pinkAccent.shade700, width: 2),
        ),
      ),
      keyboardType: keyboardType,
      validator: validator,
    );
  }

  Widget _buildDateField() {
    return TextFormField(
      controller: _dateController,
      readOnly: true,
      decoration: InputDecoration(
        labelText: 'Preferred Date',
        prefixIcon: Icon(Icons.calendar_today, color: Colors.pink.shade700),
        suffixIcon: Icon(Icons.calendar_month, color: Colors.pink.shade700),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
      onTap: () async {
        final pickedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime(2100),
          builder: (context, child) {
            return Theme(
              data: ThemeData.light().copyWith(
                colorScheme: ColorScheme.light(
                  primary: Colors.pink.shade700,
                ),
              ),
              child: child!,
            );
          },
        );

        if (pickedDate != null) {
          setState(() {
            _dateController.text = DateFormat('yyyy-MM-dd').format(pickedDate);
          });
        }
      },
    );
  }

  Widget _submitReviewDesign(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    final TextEditingController _nameController = TextEditingController();
    final TextEditingController _emailController = TextEditingController();
    final TextEditingController _mobileNoController = TextEditingController();
    final TextEditingController _messageController = TextEditingController();
    final TextEditingController _dateController = TextEditingController();
    double _rating = 3.0;

    // Name validation
    String? _validateName(String? value) {
      if (value == null || value.isEmpty) {
        return 'Please enter your name';
      }
      // Check if name contains only letters and spaces
      if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value)) {
        return 'Name should contain only letters';
      }
      // Minimum name length
      if (value.length < 2) {
        return 'Name must be at least 2 characters long';
      }
      return null;
    }

    // Email validation
    String? _validateEmail(String? value) {
      if (value == null || value.isEmpty) {
        return 'Please enter your email';
      }
      // Regular expression for email validation
      final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
      if (!emailRegex.hasMatch(value)) {
        return 'Please enter a valid email address';
      }
      return null;
    }

    // Mobile number validation
    String? _validateMobileNumber(String? value) {
      if (value == null || value.isEmpty) {
        return 'Please enter your mobile number';
      }
      // Remove any spaces or dashes
      final cleanedNumber = value.replaceAll(RegExp(r'[\s-]'), '');

      // Check if the number contains only digits
      if (!RegExp(r'^[0-9]+$').hasMatch(cleanedNumber)) {
        return 'Mobile number should contain only digits';
      }

      // Validate mobile number length (adjust based on your country's standards)
      if (cleanedNumber.length < 10 || cleanedNumber.length > 15) {
        return 'Please enter a valid mobile number';
      }

      return null;
    }

    return Column(
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 15,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(25),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "Vendor Review",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.pinkAccent,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Rate Your Experience",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey.shade800,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 15),
                  // Name TextField with validation
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(),
                      errorStyle: TextStyle(color: Colors.red),
                    ),
                    validator: _validateName,
                    keyboardType: TextInputType.name,
                  ),
                  SizedBox(height: 15),
                  // Email TextField with validation
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                      errorStyle: TextStyle(color: Colors.red),
                    ),
                    validator: _validateEmail,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 15),
                  // Mobile Number TextField with validation
                  TextFormField(
                    controller: _mobileNoController,
                    decoration: InputDecoration(
                      labelText: 'Mobile Number',
                      border: OutlineInputBorder(),
                      errorStyle: TextStyle(color: Colors.red),
                    ),
                    validator: _validateMobileNumber,
                    keyboardType: TextInputType.phone,

                  ),
                  SizedBox(height: 15),
                  Center(
                    child: RatingBar.builder(
                      initialRating: 3,
                      minRating: 1,
                      direction: Axis.horizontal,
                      allowHalfRating: true,
                      itemCount: 5,
                      itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                      itemBuilder: (context, _) => Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),
                      onRatingUpdate: (rating) {
                        _rating = rating;
                      },
                    ),
                  ),
                  SizedBox(height: 25),
                  _buildFeedbackTextField(_messageController),
                  SizedBox(height: 20),
                  _buildDatePickerTextField(_dateController, context),
                  SizedBox(height: 30),
                  MainAppButton(
                    text: 'Submit Review',
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final provider = Provider.of<VendorRegistrationProvider>(
                          context,
                          listen: false,
                        );
                        provider.submitTheReviewOfVendor(
                          context,
                          _nameController.text.trim(),
                          _mobileNoController.text.trim(),
                          _emailController.text.trim(),
                          _messageController.text,
                          _rating.toString(),
                          _dateController.text,
                        );
                      }
                    },
                  ),
                  OutlinedButton(
                      onPressed: () {
                        shareLink();
                      },
                      child: Text('Share for Review')
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }


  void shareLink() {
    Share.share('https://shaadipartners.com/subcatpage.php?id=${widget.vendorId}');
  }


  Widget _buildFeedbackTextField(TextEditingController controller) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: "Your Feedback",
        labelStyle: TextStyle(color: Colors.pinkAccent.shade400),
        prefixIcon: Icon(Icons.message_rounded, color: Colors.pinkAccent),
        border: _outlinedInputBorder(),
        enabledBorder: _outlinedInputBorder(),
        focusedBorder: _outlinedInputBorder(isFocused: true),
        errorBorder: _outlinedInputBorder(isError: true),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please share your feedback";
        }
        return null;
      },
      maxLines: 4,
      style: TextStyle(color: Colors.grey.shade800),
    );
  }

  Widget _buildDatePickerTextField(TextEditingController controller, BuildContext context) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      decoration: InputDecoration(
        labelText: "Event Date",
        labelStyle: TextStyle(color: Colors.pinkAccent),
        prefixIcon: Icon(Icons.calendar_today_rounded, color: Colors.pinkAccent),
        border: _outlinedInputBorder(),
        enabledBorder: _outlinedInputBorder(),
        focusedBorder: _outlinedInputBorder(isFocused: true),
        errorBorder: _outlinedInputBorder(isError: true),
        suffixIcon: IconButton(
          icon: Icon(Icons.calendar_month_rounded, color: Colors.pinkAccent),
          onPressed: () async {
            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2101),
            );
            if (pickedDate != null) {
              // Format the picked date as day-month-year
              String formattedDate = DateFormat('dd-MM-yyyy').format(pickedDate);
              controller.text = formattedDate;
            }
          },
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please select the event date";
        }
        return null;
      },
    );
  }

  OutlineInputBorder _outlinedInputBorder({bool isFocused = false, bool isError = false}) {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: isError ? Colors.red : (isFocused ? Colors.blue : Colors.grey),
        width: 2.0,
      ),
      borderRadius: BorderRadius.circular(8.0),
    );
  }


}
