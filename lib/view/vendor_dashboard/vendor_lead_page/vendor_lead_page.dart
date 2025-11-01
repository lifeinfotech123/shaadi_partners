import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';

import '../../../model/show_lead_according_lead_status.dart';
import '../../../provider/vendor_registration_provider.dart';
import '../vendor_lead_detail_page.dart';

class VendorLeadPage extends StatefulWidget {
  const VendorLeadPage({super.key});

  @override
  State<VendorLeadPage> createState() => _VendorLeadPageState();
}

class _VendorLeadPageState extends State<VendorLeadPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late VendorRegistrationProvider provider;

  @override
  void initState() {
    super.initState();
    provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(_onTabChanged);
    print(_onTabChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
      provider.getVendorShowleadaccordingleadstatusApi("0"); // Initial call for "All Leads"
    });
  }

  void _onTabChanged() {
    if (!_tabController.indexIsChanging) return; // Ensure it only triggers when the tab changes

    String status;
    switch (_tabController.index) {
      case 0:
        status = "0"; // All Leads
        break;
      case 1:
        status = "1"; // Confirm
        break;
      case 2:
        status = "2"; // Talk Now
        break;
      case 3:
        status = "3"; // Decline
        break;
      case 4:
        status = "4"; // Spam
        break;
      default:
        return;
    }

    provider.getVendorShowleadaccordingleadstatusApi(status);
  }


  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => VendorRegistrationProvider(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.pinkAccent,
          foregroundColor: Colors.white,
          title: const Text('Vendor Leads'),
          bottom: TabBar(
            controller: _tabController,
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            tabs: const [
              Tab(text: 'All Leads'),
              Tab(text: 'In Talk'),
              Tab(text: 'Confirm'),
              Tab(text: 'Decline'),
              Tab(text: 'Spam'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: const [
            LeadsTab(),
            Confirm(),
            INTalk(),
            DeclinedTab(),
            ReportsTab(),
          ],
        ),
        ),
    );
  }
}




// Common Lead Card Widget
Widget buildLeadCard(GetVendorShowleadaccordingleadstatusData lead) {
  return Card(
    margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
    elevation: 4,
    child: ListTile(
      onTap: () {
        Get.to(VendorLeadDetailPage(
          name: lead.name ?? 'N/A',
          phone: lead.number ?? 'N/A',
          email: lead.email ?? 'N/A',
          id: lead.vcid ?? 'N/A',
        ));
      },
      contentPadding: const EdgeInsets.all(12),
      leading: CircleAvatar(
        child: Text(lead.name?.isNotEmpty == true ? lead.name![0].toUpperCase() : '?'),
      ),
      title: Text(
        lead.name ?? 'No Name',
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('📧 Email: ${lead.email ?? "N/A"}'),
          Text('📱 Number: ${lead.number ?? "N/A"}'),
          Text('📅 Service Date: ${lead.serviceDate ?? "N/A"}'),
          Text('💰 Budget: ${lead.budget ?? "N/A"}'),
          Text('📝 Details: ${lead.details ?? "N/A"}'),
        ],
      ),
      trailing: lead.isTransferred == '1'
          ? const Icon(Icons.check_circle, color: Colors.green)
          : const Icon(Icons.pending, color: Colors.orange),
    ),
  );
}


class LeadsTab extends StatefulWidget {
  const LeadsTab({super.key});

  @override
  _LeadsTabState createState() => _LeadsTabState();
}

class _LeadsTabState extends State<LeadsTab> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<VendorRegistrationProvider>(context, listen: false)
            .fetchVendorLeads());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('All Leads')),
      body: Consumer<VendorRegistrationProvider>(
        builder: (context, provider, child) {
          if (provider.getVendorLeads == null) {
            return Center(child: Text("No leads found"));
          }

          if (provider.getVendorLeads!.data!.isEmpty) {
            return Center(child: Text('No leads found'));
          }

          return ListView.builder(
            itemCount: provider.getVendorLeads!.data!.length,
            itemBuilder: (context, index) {
              final lead = provider.getVendorLeads!.data![index];
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  onTap: (){
                    print('object');
                    Get.to(
                        VendorLeadDetailPage(name: lead.name.toString(), phone: lead.number.toString(),
                            email: lead.email.toString(), id: lead.vcid.toString()),
                    );
                  },
                  title: Text(lead.name.toString(), style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Phone: ${lead.number.toString()}'),
                      Text('Email: ${lead.email}'),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}







class Confirm extends StatefulWidget {
  const Confirm({super.key});

  @override
  _ConfirmState createState() => _ConfirmState();
}

class _ConfirmState extends State<Confirm> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<VendorRegistrationProvider>(context, listen: false)
            .getVendorShowleadaccordingleadstatusApi("2"));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        if (provider.getVendorLeads == null) {
          return const   Center(child: Text("No leads found"));
        }

        final leads = provider.getLeadsByStatus(2) ?? [];
        if (leads.isEmpty) {
          return const Center(child: Text('No Talk Now leads found'));
        }

        return ListView.builder(
          itemCount: leads.length,
          itemBuilder: (context, index) => buildLeadCard(leads[index]),
        );
      },
    );
  }
}

class INTalk extends StatefulWidget {
  const INTalk({super.key});

  @override
  _INTalkState createState() => _INTalkState();
}

class _INTalkState extends State<INTalk> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<VendorRegistrationProvider>(context, listen: false)
            .getVendorShowleadaccordingleadstatusApi("1"));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        if (provider.getVendorLeads == null) {
          return const   Center(child: Text("No leads found"));
        }

        final leads = provider.getLeadsByStatus(1) ?? [];
        if (leads.isEmpty) {
          return const Center(child: Text('No confirmed leads found'));
        }

        return ListView.builder(
          itemCount: leads.length,
          itemBuilder: (context, index) => buildLeadCard(leads[index]),
        );
      },
    );
  }
}


class DeclinedTab extends StatefulWidget {
  const DeclinedTab({super.key});

  @override
  _DeclinedTabState createState() => _DeclinedTabState();
}

class _DeclinedTabState extends State<DeclinedTab> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<VendorRegistrationProvider>(context, listen: false)
            .getVendorShowleadaccordingleadstatusApi("3"));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        if (provider.getVendorLeads == null) {
          return const   Center(child: Text("No leads found"));
        }

        final leads = provider.getLeadsByStatus(3) ?? [];
        if (leads.isEmpty) {
          return const Center(child: Text('No declined leads found'));
        }

        return ListView.builder(
          itemCount: leads.length,
          itemBuilder: (context, index) => buildLeadCard(leads[index]),
        );
      },
    );
  }
}

class ReportsTab extends StatefulWidget {
  const ReportsTab({super.key});

  @override
  _ReportsTabState createState() => _ReportsTabState();
}

class _ReportsTabState extends State<ReportsTab> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<VendorRegistrationProvider>(context, listen: false)
            .getVendorShowleadaccordingleadstatusApi("4"));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        if (provider.getVendorLeads == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final leads = provider.getLeadsByStatus(4) ?? [];
        if (leads.isEmpty) {
          return const   Center(child: Text("No leads found"));
        }

        return ListView.builder(
          itemCount: leads.length,
          itemBuilder: (context, index) => buildLeadCard(leads[index]),
        );
      },
    );
  }
}




