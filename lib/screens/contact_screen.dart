// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../utils/app_theme.dart';

// class ContactScreen extends StatelessWidget {
//   const ContactScreen({super.key});

//   Future<void> _makePhoneCall(String phoneNumber) async {
//     final Uri launchUri = Uri(
//       scheme: 'tel',
//       path: phoneNumber,
//     );
//     if (await canLaunchUrl(launchUri)) {
//       await launchUrl(launchUri);
//     }
//   }

//   Future<void> _sendEmail(String email) async {
//     final Uri launchUri = Uri(
//       scheme: 'mailto',
//       path: email,
//       query: 'subject=Inquiry from Rheumatology App',
//     );
//     if (await canLaunchUrl(launchUri)) {
//       await launchUrl(launchUri);
//     }
//   }

//   Future<void> _openMap() async {
//     // Colombo, Sri Lanka coordinates (example)
//     const String googleMapsUrl = 'https://www.google.com/maps/search/?api=1&query=Colombo,Sri+Lanka';
//     final Uri launchUri = Uri.parse(googleMapsUrl);
//     if (await canLaunchUrl(launchUri)) {
//       await launchUrl(launchUri, mode: LaunchMode.externalApplication);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.backgroundColor,
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 20),
            
//             // Header Section
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(24),
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
//                 ),
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppTheme.primaryColor.withOpacity(0.3),
//                     blurRadius: 10,
//                     offset: const Offset(0, 5),
//                   ),
//                 ],
//               ),
//               child: const Column(
//                 children: [
//                   Icon(
//                     Icons.contact_phone,
//                     size: 50,
//                     color: Colors.white,
//                   ),
//                   SizedBox(height: 16),
//                   Text(
//                     'Contact Us',
//                     style: TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                   SizedBox(height: 8),
//                   Text(
//                     'Get in touch with us',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.white70,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 32),

//             // Contact Cards
//             _buildContactCard(
//               icon: Icons.phone,
//               title: 'Phone',
//               subtitle: '+94 11 269 1111',
//               description: 'Call us during office hours',
//               onTap: () => _makePhoneCall('+94112345678'),
//             ),

//             const SizedBox(height: 16),

//             _buildContactCard(
//               icon: Icons.email,
//               title: 'Email',
//               subtitle: 'info@rheumatology.org.lk',
//               description: 'Send us an email anytime',
//               onTap: () => _sendEmail('info@rheumatology.org.lk'),
//             ),

//             const SizedBox(height: 16),

//             _buildContactCard(
//               icon: Icons.location_on,
//               title: 'Location',
//               subtitle: 'No.6 Wijerama House, Wijerama Mawatha, Colombo 7',
//               description: 'Visit our office',
//               onTap: _openMap,
//             ),

//             const SizedBox(height: 32),

//             // Office Hours Section
//             // Container(
//             //   width: double.infinity,
//             //   padding: const EdgeInsets.all(20),
//             //   decoration: BoxDecoration(
//             //     color: Colors.white,
//             //     borderRadius: BorderRadius.circular(12),
//             //     boxShadow: [
//             //       BoxShadow(
//             //         color: Colors.grey.withOpacity(0.1),
//             //         blurRadius: 10,
//             //         offset: const Offset(0, 2),
//             //       ),
//             //     ],
//             //   ),
//             //   child: Column(
//             //     crossAxisAlignment: CrossAxisAlignment.start,
//             //     children: [
//             //       Row(
//             //         children: [
//             //           Container(
//             //             padding: const EdgeInsets.all(8),
//             //             decoration: BoxDecoration(
//             //               color: AppTheme.primaryColor.withOpacity(0.1),
//             //               borderRadius: BorderRadius.circular(8),
//             //             ),
//             //             child: const Icon(
//             //               Icons.access_time,
//             //               color: AppTheme.primaryColor,
//             //               size: 20,
//             //             ),
//             //           ),
//             //           const SizedBox(width: 12),
//             //           const Text(
//             //             'Office Hours',
//             //             style: TextStyle(
//             //               fontSize: 18,
//             //               fontWeight: FontWeight.bold,
//             //               color: Colors.black87,
//             //             ),
//             //           ),
//             //         ],
//             //       ),
//             //       const SizedBox(height: 16),
//             //       _buildOfficeHour('Monday - Friday', '9:00 AM - 5:00 PM'),
//             //       _buildOfficeHour('Saturday', '9:00 AM - 1:00 PM'),
//             //       _buildOfficeHour('Sunday', 'Closed'),
//             //     ],
//             //   ),
//             // ),

//             const SizedBox(height: 24),

//             // Emergency Contact
//             // Container(
//             //   width: double.infinity,
//             //   padding: const EdgeInsets.all(20),
//             //   decoration: BoxDecoration(
//             //     color: AppTheme.errorColor.withOpacity(0.1),
//             //     borderRadius: BorderRadius.circular(12),
//             //     border: Border.all(
//             //       color: AppTheme.errorColor.withOpacity(0.3),
//             //       width: 1,
//             //     ),
//             //   ),
//             //   child: Column(
//             //     crossAxisAlignment: CrossAxisAlignment.start,
//             //     children: [
//             //       Row(
//             //         children: [
//             //           const Icon(
//             //             Icons.emergency,
//             //             color: AppTheme.errorColor,
//             //             size: 24,
//             //           ),
//             //           const SizedBox(width: 8),
//             //           const Text(
//             //             'Emergency Contact',
//             //             style: TextStyle(
//             //               fontSize: 16,
//             //               fontWeight: FontWeight.bold,
//             //               color: AppTheme.errorColor,
//             //             ),
//             //           ),
//             //         ],
//             //       ),
//             //       const SizedBox(height: 8),
//             //       const Text(
//             //         'For medical emergencies, please call:',
//             //         style: TextStyle(fontSize: 14, color: Colors.black87),
//             //       ),
//             //       const SizedBox(height: 8),
//             //       GestureDetector(
//             //         onTap: () => _makePhoneCall('1990'),
//             //         child: const Text(
//             //           '1990 (Emergency Hotline)',
//             //           style: TextStyle(
//             //             fontSize: 16,
//             //             fontWeight: FontWeight.bold,
//             //             color: AppTheme.errorColor,
//             //             decoration: TextDecoration.underline,
//             //           ),
//             //         ),
//             //       ),
//             //     ],
//             //   ),
//             // ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildContactCard({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required String description,
//     required VoidCallback onTap,
//   }) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           onTap: onTap,
//           borderRadius: BorderRadius.circular(12),
//           child: Padding(
//             padding: const EdgeInsets.all(20),
//             child: Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: AppTheme.primaryColor.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Icon(
//                     icon,
//                     color: AppTheme.primaryColor,
//                     size: 24,
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         title,
//                         style: const TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black87,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         subtitle,
//                         style: const TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w500,
//                           color: AppTheme.primaryColor,
//                         ),
//                       ),
//                       const SizedBox(height: 2),
//                       Text(
//                         description,
//                         style: const TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const Icon(
//                   Icons.arrow_forward_ios,
//                   color: Colors.grey,
//                   size: 16,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildOfficeHour(String day, String time) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             day,
//             style: const TextStyle(
//               fontSize: 14,
//               color: Colors.black87,
//             ),
//           ),
//           Text(
//             time,
//             style: TextStyle(
//               fontSize: 14,
//               color: time == 'Closed' ? Colors.grey : AppTheme.primaryColor,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }





import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/app_theme.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  Future<void> _sendEmail(String email) async {
    final Uri launchUri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=Inquiry from Rheumatology App',
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  // Removed _openMap() as we don't want to launch maps

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryColor.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.contact_phone,
                    size: 50,
                    color: Colors.white,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Contact Us',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Get in touch with us',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Contact Cards
            _buildContactCard(
              icon: Icons.phone,
              title: 'Phone',
              subtitle: '+94 11 269 1111',
              description: 'Call us during office hours',
              onTap: () => _makePhoneCall('+94112345678'),
            ),

            const SizedBox(height: 16),

            _buildContactCard(
              icon: Icons.email,
              title: 'Email',
              subtitle: 'info@rheumatology.org.lk',
              description: 'Send us an email anytime',
              onTap: () => _sendEmail('info@rheumatology.org.lk'),
            ),

            const SizedBox(height: 16),

            // Location Card - now informational only
            _buildContactCard(
              icon: Icons.location_on,
              title: 'Location',
              subtitle: 'No.6 Wijerama House, Wijerama Mawatha, Colombo 7',
              description: ' ',
              onTap: null, // non-clickable
            ),

            const SizedBox(height: 32),

            // You can add other sections here like Office Hours or Emergency Contact
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String description,
    VoidCallback? onTap, // made nullable
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap, // can now be null
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: AppTheme.primaryColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                if (onTap != null) // only show arrow if clickable
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.grey,
                    size: 16,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
