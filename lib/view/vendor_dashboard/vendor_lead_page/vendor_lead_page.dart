import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class VendorLeadPage extends StatelessWidget {
  const VendorLeadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Vendor Leads'),
          bottom: const TabBar(
            indicatorColor: Colors.green,
            labelColor: Colors.green,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: 'All (25)'),
              Tab(text: 'Enquiries (4)'),
              Tab(text: 'Calls (8)'),
              Tab(text: 'Clicks (13)'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            LeadsList(tabType: 'All'),
            LeadsList(tabType: 'Enquiries'),
            LeadsList(tabType: 'Calls'),
            LeadsList(tabType: 'Clicks'),
          ],
        ),
      ),
    );
  }
}

class LeadsList extends StatelessWidget {
  final String tabType;

  const LeadsList({required this.tabType, super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> leads = [
      {
        'name': 'Stuti Ghoshal',
        'date': '08/09/2024',
        'status': 'Talks in progress',
        'message': 'hi',
        'additionalInfo': 'Customer enquired 5+ other vendors',
      },
      {
        'name': 'Arvind Srivastava',
        'date': '14/05/2023',
        'status': '',
        'message': '40 rooms 400PAX full wedding fu...',
        'additionalInfo': 'Customer enquired 10+ other vendors',
      },
      {
        'name': 'shubh Shagun Shehnai Group',
        'date': '01/11/2022',
        'status': '',
        'message': 'Hello sir am Shahenshah Khan She...',
        'additionalInfo': 'Customer enquired 10+ other vendors',
      },
      {
        'name': 'MetWedswedding Studio',
        'date': '16/05/2022',
        'status': '',
        'message': 'Hello sir/ma\'am we a Digital Mide...',
        'additionalInfo': 'Customer enquired 10+ other vendors',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: leads.length,
      itemBuilder: (context, index) {
        final lead = leads[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12.0),
            title: Row(
              children: [
                Text(
                  lead['name']!,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 5),
                const Icon(Icons.verified, color: Colors.blue, size: 16),
              ],
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (lead['status']!.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(top: 8.0, bottom: 4.0),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    child: Text(
                      lead['status']!,
                      style: const TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                Text(
                  lead['message']!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14.0),
                ),
                const SizedBox(height: 4),
                Text(
                  lead['additionalInfo']!,
                  style: const TextStyle(color: Colors.grey, fontSize: 12.0),
                ),
              ],
            ),
            trailing: Text(
              lead['date']!,
              style: const TextStyle(fontSize: 12.0, color: Colors.grey),
            ),
          ),
        );
      },
    );
  }
}


