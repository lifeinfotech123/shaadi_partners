import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/provider/payment_provider.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:shadi_flutter_master/provider/vendor_registration_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ShowPlanDataStepFour extends StatefulWidget {
  const ShowPlanDataStepFour({super.key});

  @override
  State<ShowPlanDataStepFour> createState() => _ShowPlanDataStepFourState();
}

class _ShowPlanDataStepFourState extends State<ShowPlanDataStepFour> {
  String? selectedPlanId;

  @override
  void initState() {
    super.initState();
    _loadSelectedPlan();
    WidgetsBinding.instance.addPostFrameCallback((_)async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      final vendorID = await prefs.getString("vendor_id");
      // Provider.of<VendorRegistrationProvider>(context, listen: false).fetchVendorPlanStepFour();
      Provider.of<PaymentProvider>(context, listen: false).fetchVendorPlanStepFour();
      Provider.of<VendorRegistrationProvider>(context, listen: false).getDetailByVendorId(vendorID!);
    });
  }


  Future<void> _loadSelectedPlan() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    setState(() {
      selectedPlanId = prefs.getString('selectedPlanId');
    });
  }

  Future<void> _saveSelectedPlan(String planId,) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedPlanId', planId);

    setState(() {
      selectedPlanId = planId;
    });
  }

  @override
  Widget build(BuildContext context) {
    final vendorRegistraionProvider =  Provider.of<PaymentProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        title: const Text('Choose Your Plan', style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          Expanded(
            child: Consumer<PaymentProvider>(
              builder: (context, provider, _) {
                if (provider.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFEC407A)),
                    ),
                  );
                }



                if (provider.stepperPlanModel?.data == null ||
                    provider.stepperPlanModel!.data!.isEmpty) {
                  return const Center(
                    child: Text(
                      'No plans available at the moment',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: provider.stepperPlanModel!.data!.length,
                  itemBuilder: (context, index) {
                    final plan = provider.stepperPlanModel!.data![index];
                    final bool isSelected = selectedPlanId == plan.pid.toString();


                    return AnimatedContainer(
                      duration: Duration(milliseconds: 300 + (index * 100)),
                      curve: Curves.easeInOut,
                      margin: const EdgeInsets.only(bottom: 20),
                      child: Card(
                        elevation: 8,
                        shadowColor: isSelected
                            ? Colors.green.withOpacity(0.2)
                            : Colors.pink.withOpacity(0.2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: isSelected
                                  ? [Colors.white, Colors.green.shade50]
                                  : [Colors.white, Colors.pink.shade50],
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: isSelected ? Colors.green.shade400 : Colors.pink.shade400,
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    topRight: Radius.circular(20),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            plan.packageName ?? 'No Package Name',
                                            style: const TextStyle(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                          if (isSelected)
                                            Padding(
                                              padding: const EdgeInsets.only(top: 8),
                                              child: Container(
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 12, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: Text(
                                                  'Selected Plan',
                                                  style: TextStyle(
                                                    color: Colors.green.shade700,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        plan.price ?? 'N/A',
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: isSelected ? Colors.green.shade400 : Colors.pink.shade400,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.timer, color: isSelected ? Colors.green.shade400 : Colors.pink.shade400),
                                        const SizedBox(width: 8),
                                        Text(
                                          'Duration: ${plan.planDuration  ?? 'N/A'} Months',
                                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Html(
                                      data: plan.description ?? 'No description available',
                                      style: {
                                        "body": Style(
                                          fontSize: FontSize(16),
                                          color: Colors.grey.shade700,
                                          lineHeight: LineHeight(1.5),
                                        ),
                                      },
                                    ),
                                  ],
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.all(20),
                                child: ElevatedButton(
                                  onPressed: () async {
                                    _saveSelectedPlan(plan.pid.toString());

                                    final paymentProvider = Provider.of<PaymentProvider>(context, listen: false);
                                    final vendorProvider = Provider.of<VendorRegistrationProvider>(context, listen: false);

                                    String? vendorId = await paymentProvider.getVendorID();
                                    if (vendorId != null) {
                                      vendorProvider.clearVendorData();
                                      await vendorProvider.getDetailByVendorId(vendorId);
                                    }

                                    final updatedVendorDetail = vendorProvider.getDataByVendorID;


                                    await paymentProvider.openCheckout(
                                      context: context,
                                      planId: plan.pid.toString(),
                                      price: plan.price?.replaceAll(RegExp(r'[^0-9.]'), '') ?? "100",
                                      phone: updatedVendorDetail!.data!.number ?? '',
                                      email: updatedVendorDetail.data!.email ?? '',
                                    );

                                    print("number:::::::${updatedVendorDetail.data!.number}");
                                    print("email::::::::${updatedVendorDetail.data!.email}");
                                  },




                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: isSelected ? Colors.green.shade400 : Colors.pink.shade400,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    elevation: 0,
                                  ),
                                  child: Text(
                                    isSelected ? 'Current Plan' : 'Select Plan',
                                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                  ),
                                )

                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
