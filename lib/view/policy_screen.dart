import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class PolicyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Privacy Policy',style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.pink,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Shaadi Partners Online Wedding Privacy Policy',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.pinkAccent,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Shaadi Partners Privacy Policy',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Welcome to Shaadi Partners. Your privacy is important to us. This Privacy Policy outlines how we assess, use, discuss, and safeguard your information when you visit our website (www.shaadpartners.com) and can do an update.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              'Information We Collect',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '1. Personal Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'When you register on our platform, look around, or communicate with us, we may collect the following personal information:',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 8),
            Text('Vendors',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Name:\nParent address\nPhone number\nFeedback address\nPayment information\nOther official membership for providing our services',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              '2. Non-Personal Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'We may collect non-personal information about you, including:',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '- Servant Type:\nOperational system\nInternal personnel (IP) address\nNational person provider (BPS)\nOther local travel or work\nParent network\nCloudcenter cloud',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              '3. How We Use Your Information',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'We use the information we collect in this training work:',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '- To provide local materials our services\n- To promote forward access and message your clothes\n- To communicate with you, informing everything discrimination, kindness, technical matters, проблем, security ethics, and support and administration messages\n- To communicate and improve our services\n- To maintain a specific scope and interact to improve our website and services\n- To provide special introduction of unauthorized transactions\n- To comply with legal obligations and enforce our agreements',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              '4. How We Share Your Information',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'We do not ask, thank, or otherwise receive your personal information to outside parties except as described below:',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '- Who your consent\nIf a person provided such a problem with a word or an operation or/or verbatim, each offering our knowledge, or serving our users, we bring up those parties upon to keep that information confidential.\nIn response to a widespread, court order, or other legal process, or for solicitation or approval our legal rights or offered against legal claims.\nWhen we intend to reappoint by others information on underlying, present, or liquidation regarding illegal activities, suspected fraud, situational monitoring, potential threats to the proposed device or any premises, withdrawal or plan from all persons, or set opinions expressed by law.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              '5. Data Security',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'We implement a variety of security measures to establish the safety of your persons information. However, no method of transmission over the licence or electronic storage is IDSS tested, and we cannot guarantee its attacks directly.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              '6. Cookies and Tracking Technologies',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'We use cookies and online tracking technologies to check quality on our website and host certain information. You can conduct your browser to reduce all cookies or to indicate when it comes to being used. However, if you do not accept cookies, you may not be able to use these portions of our servers.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              '7. Your Rights',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'You have the following rights regarding your personal information:\nAccounts for, nor should you trust in the personal information we have about you.\nConfirmation for, nor should you see or correct any copies of your personal information.\nDelegation for, nor should you see or detect your personal information.\nDelegation for, nor would you hear or detect any other personal information.\nReinheritance for, nor should you see or detect any pertaining of your personal information.\nProbability for, nor should you see or predict any right or right person information in a structured, commonly used, and medium-resolution format.\nTo ensure timely contact, please refer to at www.shaadpartners.com.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              '8. Changes to This Privacy Policy',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'We may update our Privacy Policy from time to time. We will notify you of any changes for posting this new Privacy Policy on this page. You are exposed to review this Privacy Policy periodically for any changes.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              '9. Contact Us',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'If you have any questions about this Privacy Policy, please contact us:\nEmail: www.shaadpartners.com\nAcademic LOSS: Media & Digital Licences\nBy using our website and accounts, you consent to our Privacy Policy',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

