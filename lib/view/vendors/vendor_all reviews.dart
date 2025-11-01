import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../model/GetVendorReviewApi.dart';
class VendorAllReviewScreen extends StatelessWidget {
  final List<Data> reviews;

  const VendorAllReviewScreen({Key? key, required this.reviews}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All Reviews'), backgroundColor: Colors.deepPurple[800]),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: reviews.length,
          itemBuilder: (context, index) => _buildReviewCard(reviews[index]),
        ),
      ),
    );
  }
  Widget _buildReviewCard(Data review) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Colors.deepPurple.shade50.withOpacity(0.3)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.deepPurple.shade100.withOpacity(0.5), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 3)),
        ],
      ),
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.deepPurple.shade200,
                    child: Text(
                      review.name?.substring(0, 1).toUpperCase() ?? '?',
                      style: TextStyle(color: Colors.deepPurple[800], fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      review.name ?? 'Anonymous',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16, color: Colors.deepPurple[900]),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                review.message ?? 'No message',
                style: TextStyle(color: Colors.blueGrey[700], fontSize: 14, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}