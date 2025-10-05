// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../utils/app_theme.dart';

// class CustomDrawer extends StatelessWidget {
//   const CustomDrawer({super.key});

//   Future<void> _launchUrl(String url) async {
//     final Uri uri = Uri.parse(url);
//     if (!await launchUrl(uri, mode: LaunchMode.inAppWebView)) {
//       throw Exception('Could not launch $url');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: Column(
//         children: [
//           Container(
//             height: 200,
//             width: double.infinity,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   AppTheme.primaryColor,
//                   AppTheme.secondaryColor,
//                 ],
//               ),
//             ),
//             child: const Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 CircleAvatar(
//                   radius: 40,
//                   backgroundColor: Colors.white,
//                   child: Icon(
//                     Icons.healing,
//                     size: 40,
//                     color: AppTheme.primaryColor,
//                   ),
//                 ),
//                 SizedBox(height: 16),
//                 Text(
//                   'CSRRSL',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   'Sri Lanka',
//                   style: TextStyle(
//                     color: Colors.white70,
//                     fontSize: 16,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: ListView(
//               padding: EdgeInsets.zero,
//               children: [
//                 _buildDrawerItem(
//                   icon: Icons.info_outline,
//                   title: 'About',
//                   onTap: () => _launchUrl('https://rheumatology.org.lk/about'),
//                 ),
//                 // _buildDrawerItem(
//                 //   icon: Icons.card_membership,
//                 //   title: 'Membership',
//                 //   onTap: () => _launchUrl('https://rheumatology.org.lk/membership'),
//                 // ),
//                 _buildDrawerItem(
//                   icon: Icons.app_registration,
//                   title: 'Register Now',
//                   onTap: () => _launchUrl('https://rheumatology.org.lk/register'),
//                 ),
//                 const Divider(),
//                 _buildDrawerItem(
//                   icon: Icons.share,
//                   title: 'Share App',
//                   onTap: () => _shareApp(context),
//                 ),
//                 _buildDrawerItem(
//                   icon: Icons.star_rate,
//                   title: 'Rate App',
//                   onTap: () => _rateApp(),
//                 ),
//                 _buildDrawerItem(
//                   icon: Icons.privacy_tip,
//                   title: 'Privacy Policy',
//                   onTap: () => _launchUrl('https://rheumatology.org.lk/privacy'),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             padding: const EdgeInsets.all(16),
//             child: const Text(
//               'Version 1.0.0',
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 12,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDrawerItem({
//     required IconData icon,
//     required String title,
//     required VoidCallback onTap,
//   }) {
//     return ListTile(
//       leading: Icon(icon, color: AppTheme.primaryColor),
//       title: Text(title),
//       onTap: onTap,
//       dense: true,
//     );
//   }

//   void _shareApp(BuildContext context) {
//     // Implement share functionality
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Share functionality coming soon!')),
//     );
//   }

//   void _rateApp() {
//     // Implement rate app functionality
//     _launchUrl('https://play.google.com/store/apps/details?id=your.app.id');
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:rheumatology_app/screens/blog_screen.dart';
// import 'package:rheumatology_app/screens/privacy_policy_screen.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../screens/about_screen.dart';
// import '../screens/register_screen.dart';
// import '../utils/app_theme.dart';

// class CustomDrawer extends StatelessWidget {
//   const CustomDrawer({super.key});

//   Future<void> _launchUrl(String url) async {
//     final Uri uri = Uri.parse(url);
//     if (!await launchUrl(uri, mode: LaunchMode.inAppWebView)) {
//       throw Exception('Could not launch $url');
//     }
//   }

//   void _navigateToScreen(BuildContext context, Widget screen) {
//     Navigator.of(context).pop(); // Close drawer
//     Navigator.of(context).push(
//       MaterialPageRoute(builder: (context) => screen),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: Column(
//         children: [
//           Container(
//             height: 200,
//             width: double.infinity,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [
//                   AppTheme.primaryColor,
//                   AppTheme.secondaryColor,
//                 ],
//               ),
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 CircleAvatar(
//                   radius: 40,
//                   backgroundColor: Colors.white,
//                   // child: Icon(
//                   //   Icons.healing,
//                   //   size: 40,
//                   //   color: AppTheme.primaryColor,
//                   // ),
//                   child: ClipOval(
//                           child: Image.asset(
//                             'assets/images/logo.png',
//                             width: 100,  // bigger to fill circle nicely
//                             height: 100,
//                             fit: BoxFit.cover, // make sure it covers circle bounds
//                           ),
//                         ),
//                 ),
//                 SizedBox(height: 16),
//                 Text(
//                   'CSRRSL',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 // Text(
//                 //   'Sri Lanka',
//                 //   style: TextStyle(
//                 //     color: Colors.white70,
//                 //     fontSize: 16,
//                 //   ),
//                 // ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: ListView(
//               padding: EdgeInsets.zero,
//               children: [
//                 // Register Now Button (Prominent)
//                 Container(
//                   margin: const EdgeInsets.all(16),
//                   child: ElevatedButton.icon(
//                     onPressed: () => _navigateToScreen(context, const RegisterScreen()),
//                     icon: const Icon(Icons.app_registration, size: 20),
//                     label: const Text(
//                       'Register Now',
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: AppTheme.secondaryColor,
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 24,
//                         vertical: 16,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       elevation: 3,
//                     ),
//                   ),
//                 ),
                
//                 const Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 16),
//                   child: Divider(),
//                 ),
                
//                 // Menu Items
//                 // _buildDrawerItem(
//                 //   icon: Icons.info_outline,
//                 //   title: 'About',
//                 //   onTap: () => _navigateToScreen(context, const AboutScreen()),
//                 // ),
//                 // _buildDrawerItem(
//                 //   icon: Icons.info_outline,
//                 //   title: 'Privacy Policy',
//                 //   onTap: () => _navigateToScreen(context, const PrivacyPolicyScreen()),
//                 // ),
//                 // _buildDrawerItem(
//                 //   icon: Icons.info_outline,
//                 //   title: 'Blog',
//                 //   onTap: () => _navigateToScreen(context, const BlogScreen()),
//                 // ),

//                 _buildDrawerItem(
//                   icon: Icons.info_outline, // Good match
//                   title: 'About',
//                   onTap: () => _navigateToScreen(context, const AboutScreen()),
//                 ),

//                 _buildDrawerItem(
//                   icon: Icons.privacy_tip_outlined, // Better match than info_outline
//                   title: 'Privacy Policy',
//                   onTap: () => _navigateToScreen(context, const PrivacyPolicyScreen()),
//                 ),

//                 _buildDrawerItem(
//                   icon: Icons.article_outlined, // Represents a blog/article
//                   title: 'Blog',
//                   onTap: () => _navigateToScreen(context, const BlogScreen()),
//                 ),

//                 // _buildDrawerItem(
//                 //   icon: Icons.card_membership,
//                 //   title: 'Membership',
//                 //   onTap: () {
//                 //     Navigator.pop(context);
//                 //     _launchUrl('https://rheumatology.org.lk/membership');
//                 //   },
//                 // ),
//                 const Divider(),
//                 // _buildDrawerItem(
//                 //   icon: Icons.share,
//                 //   title: 'Share App',
//                 //   onTap: () => _shareApp(context),
//                 // ),
//                 // _buildDrawerItem(
//                 //   icon: Icons.star_rate,
//                 //   title: 'Rate App',
//                 //   onTap: () => _rateApp(),
//                 // ),
//                 // _buildDrawerItem(
//                 //   icon: Icons.privacy_tip,
//                 //   title: 'Privacy Policy',
//                 //   onTap: () {
//                 //     Navigator.pop(context);
//                 //     _launchUrl('https://rheumatology.org.lk/privacy');
//                 //   },
//                 // ),
//               ],
//             ),
//           ),
//           Container(
//             padding: const EdgeInsets.all(16),
//             child: const Text(
//               'Version 1.0.0',
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 12,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDrawerItem({
//     required IconData icon,
//     required String title,
//     required VoidCallback onTap,
//   }) {
//     return ListTile(
//       leading: Icon(icon, color: AppTheme.primaryColor),
//       title: Text(title),
//       onTap: onTap,
//       dense: true,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(8),
//       ),
//     );
//   }

//   void _shareApp(BuildContext context) {
//     Navigator.pop(context);
//     // Implement share functionality
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Share functionality coming soon!')),
//     );
//   }

//   void _rateApp() {
//     // Implement rate app functionality
//     _launchUrl('https://play.google.com/store/apps/details?id=your.app.id');
//   }
// }




import 'package:flutter/material.dart';
import 'package:rheumatology_app/screens/become_a_medical_rheumatologist.dart';
import 'package:rheumatology_app/screens/become_a_rheumatologist.dart';
import 'package:rheumatology_app/screens/blog_screen.dart';
import 'package:rheumatology_app/screens/diseases_and_medicines_screen.dart';
import 'package:rheumatology_app/screens/president_and_council_member.dart';

import 'package:rheumatology_app/screens/privacy_policy_screen.dart';
import 'package:rheumatology_app/screens/rehabilitation_hospitals_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import '../screens/about_screen.dart';
import '../screens/register_screen.dart';
import '../utils/app_theme.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.inAppWebView)) {
      throw Exception('Could not launch $url');
    }
  }

  void _navigateToScreen(BuildContext context, Widget screen) {
    Navigator.of(context).pop(); // Close drawer
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  void _showDisclaimerDialog(BuildContext context) {
    Navigator.of(context).pop(); // Close drawer first
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Medical Disclaimer"),
          content: const SingleChildScrollView(
            child: Text(
              "The content provided in this app is for informational purposes only "
              "and should not be considered medical advice, diagnosis, or treatment. "
              "Always seek the advice of your physician or other qualified health provider "
              "with any questions you may have regarding a medical condition.",
              style: TextStyle(fontSize: 14),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Close"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Drawer Header
          Container(
            height: 200,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.primaryColor,
                  AppTheme.secondaryColor,
                ],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white,
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/logo.png',
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'CSRRSL',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Drawer Items
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // Register Now Button
                Container(
                  margin: const EdgeInsets.all(16),
                  child: ElevatedButton.icon(
                    onPressed: () => _navigateToScreen(context, const RegisterScreen()),
                    icon: const Icon(Icons.app_registration, size: 20),
                    label: const Text(
                      'Register Now',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.secondaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 3,
                    ),
                  ),
                ),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Divider(),
                ),

                // Main Navigation
                _buildDrawerItem(
                  icon: Icons.info_outline,
                  title: 'About',
                  onTap: () => _navigateToScreen(context, const AboutScreen()),
                ),
                _buildDrawerItem(
                  icon: Icons.privacy_tip_outlined,
                  title: 'Privacy Policy',
                  onTap: () => _navigateToScreen(context, const PrivacyPolicyScreen()),
                ),
                _buildDrawerItem(
                  icon: Icons.article_outlined,
                  title: 'Presidents & Council Members',
                  onTap: () => _navigateToScreen(context, const MembersScreen()),
                ),

                // Inside ListView children (replace or add after other items)
ExpansionTile(
  leading: Icon(Icons.people, color: AppTheme.primaryColor),
  title: const Text(
    'For Patients',
    style: TextStyle(
      fontWeight: FontWeight.bold,
    ),
  ),
  children: [
    ListTile(
      leading: const Icon(Icons.chevron_right, color: Colors.grey),
      title: const Text('Rehabilitation Hospitals'),
      onTap: () {
        _navigateToScreen(context, const RehabilitationHospitalsScreen()); // replace with your screen
      },
    ),
    ListTile(
      leading: const Icon(Icons.chevron_right, color: Colors.grey),
      title: const Text('Diseases and Medicines'),
      onTap: () {
        _navigateToScreen(context, const DiseasesAndMedicinesScreen()); // replace with your screen
      },
    ),
    ListTile(
      leading: const Icon(Icons.chevron_right, color: Colors.grey),
      title: const Text('Blog'),
      onTap: () {
        _navigateToScreen(context, const BlogScreen()); // replace with your screen
      },
    ),
  ],
),

// Inside ListView children (replace or add after other items)
ExpansionTile(
  leading: Icon(Icons.people, color: AppTheme.primaryColor),
  title: const Text(
    'Membership',
    style: TextStyle(
      fontWeight: FontWeight.bold,
    ),
  ),
  children: [
    ListTile(
      leading: const Icon(Icons.chevron_right, color: Colors.grey),
      title: const Text('Become a Rheumatologist'),
      onTap: () {
        _navigateToScreen(context, const BecomeRheumatologist()); // replace with your screen
      },
    ),
    ListTile(
      leading: const Icon(Icons.chevron_right, color: Colors.grey),
      title: const Text('Become a Medical Rheumatologist'),
      onTap: () {
        _navigateToScreen(context, const BecomeMedicalRheumatologist()); // replace with your screen
      },
    ),
  ],
),



                const Divider(),

                // NEW DISCLAIMER ITEM
                _buildDrawerItem(
                  icon: Icons.health_and_safety_outlined,
                  title: 'Medical Disclaimer',
                  onTap: () => _showDisclaimerDialog(context),
                ),
              ],
            ),
          ),

          // Footer
          Container(
            padding: const EdgeInsets.all(16),
            child: const Text(
              'Version 1.0.0',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryColor),
      title: Text(title),
      onTap: onTap,
      dense: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  void _shareApp(BuildContext context) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Share functionality coming soon!')),
    );
  }

  void _rateApp() {
    _launchUrl('https://play.google.com/store/apps/details?id=your.app.id');
  }
}
