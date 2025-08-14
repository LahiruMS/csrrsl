// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../utils/app_theme.dart';

// class AboutScreen extends StatelessWidget {
//   const AboutScreen({super.key});

//   Future<void> _launchUrl(String url) async {
//     final Uri uri = Uri.parse(url);
//     if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
//       throw Exception('Could not launch $url');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.backgroundColor,
//       appBar: AppBar(
//         title: const Text('About Us'),
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header Section with Logo
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(32),
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
//                 ),
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppTheme.primaryColor.withOpacity(0.3),
//                     blurRadius: 15,
//                     offset: const Offset(0, 8),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 children: [
//                   Container(
//                     width: 80,
//                     height: 80,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(20),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           blurRadius: 10,
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: const Icon(
//                       Icons.healing,
//                       size: 40,
//                       color: AppTheme.primaryColor,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   const Text(
//                     'Rheumatology Association\nof Sri Lanka',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                       height: 1.3,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   const Text(
//                     'Advancing Rheumatology Care Since 1995',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Colors.white70,
//                       fontStyle: FontStyle.italic,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 32),

//             // Mission Section
//             _buildInfoCard(
//               icon: Icons.flag,
//               title: 'Our Mission',
//               content: 'To advance the field of rheumatology in Sri Lanka by promoting excellence in patient care, education, research, and professional development. We strive to improve the lives of patients with rheumatic diseases through evidence-based medicine and compassionate care.',
//             ),

//             const SizedBox(height: 20),

//             // Vision Section
//             _buildInfoCard(
//               icon: Icons.visibility,
//               title: 'Our Vision',
//               content: 'To be the leading organization in Sri Lanka for rheumatology, recognized for excellence in clinical care, research innovation, and medical education, while fostering collaboration among healthcare professionals.',
//             ),

//             const SizedBox(height: 20),

//             // Services Section
//             _buildInfoCard(
//               icon: Icons.medical_services,
//               title: 'Our Services',
//               content: '• Patient Education Programs\n• Medical Professional Training\n• Research & Clinical Studies\n• Annual Conferences & Workshops\n• Clinical Practice Guidelines\n• Community Outreach Programs',
//             ),

//             const SizedBox(height: 32),

//             // Statistics Section
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(24),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.withOpacity(0.1),
//                     blurRadius: 10,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Row(
//                     children: [
//                       Icon(
//                         Icons.analytics,
//                         color: AppTheme.primaryColor,
//                         size: 24,
//                       ),
//                       SizedBox(width: 12),
//                       Text(
//                         'Our Impact',
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black87,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: _buildStatItem('500+', 'Members'),
//                       ),
//                       Expanded(
//                         child: _buildStatItem('25+', 'Years'),
//                       ),
//                       Expanded(
//                         child: _buildStatItem('50+', 'Events'),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 32),

//             // Leadership Section
//             _buildInfoCard(
//               icon: Icons.groups,
//               title: 'Leadership Team',
//               content: 'Our association is led by distinguished rheumatologists and healthcare professionals committed to advancing rheumatology in Sri Lanka. Our executive committee brings together expertise from leading medical institutions across the country.',
//             ),

//             const SizedBox(height: 20),

//             // Contact CTA Section
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(24),
//               decoration: BoxDecoration(
//                 color: AppTheme.accentColor.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(16),
//                 border: Border.all(
//                   color: AppTheme.accentColor.withOpacity(0.3),
//                   width: 1,
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   const Icon(
//                     Icons.connect_without_contact,
//                     size: 40,
//                     color: AppTheme.primaryColor,
//                   ),
//                   const SizedBox(height: 16),
//                   const Text(
//                     'Get Connected',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   const Text(
//                     'Join our community of healthcare professionals',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Colors.grey,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: ElevatedButton.icon(
//                           onPressed: () => Navigator.pop(context),
//                           icon: const Icon(Icons.contact_phone),
//                           label: const Text('Contact Us'),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: AppTheme.primaryColor,
//                             foregroundColor: Colors.white,
//                             padding: const EdgeInsets.symmetric(vertical: 12),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: OutlinedButton.icon(
//                           onPressed: () => _launchUrl('https://rheumatology.org.lk'),
//                           icon: const Icon(Icons.web),
//                           label: const Text('Visit Website'),
//                           style: OutlinedButton.styleFrom(
//                             foregroundColor: AppTheme.primaryColor,
//                             side: const BorderSide(color: AppTheme.primaryColor),
//                             padding: const EdgeInsets.symmetric(vertical: 12),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildInfoCard({
//     required IconData icon,
//     required String title,
//     required String content,
//   }) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: AppTheme.primaryColor.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Icon(
//                   icon,
//                   color: AppTheme.primaryColor,
//                   size: 20,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           Text(
//             content,
//             style: const TextStyle(
//               fontSize: 14,
//               color: Colors.black87,
//               height: 1.6,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatItem(String number, String label) {
//     return Column(
//       children: [
//         Text(
//           number,
//           style: const TextStyle(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//             color: AppTheme.primaryColor,
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 12,
//             color: Colors.grey,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class AboutScreen extends StatefulWidget {
//   const AboutScreen({super.key});

//   @override
//   State<AboutScreen> createState() => _AboutScreenState();
// }

// class _AboutScreenState extends State<AboutScreen> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/about-us/'))
//       ..setNavigationDelegate(NavigationDelegate(
//         onPageFinished: (url) {
//           _injectCSS(); // Hide unwanted parts like nav/footer
//         },
//       ));
//   }

//   // Optional: Inject CSS to hide header/footer if needed
//   void _injectCSS() {
//     _controller.runJavaScript('''
//       // Hide header and footer if possible
//       const header = document.querySelector('header');
//       if (header) header.style.display = 'none';
      
//       const footer = document.querySelector('footer');
//       if (footer) footer.style.display = 'none';
      
//       document.body.style.paddingTop = '0px';
//     ''');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.backgroundColor,
//       appBar: AppBar(
//         title: const Text('About Us'),
//         elevation: 0,
//       ),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class AboutScreen extends StatefulWidget {
//   const AboutScreen({super.key});

//   @override
//   State<AboutScreen> createState() => _AboutScreenState();
// }

// class _AboutScreenState extends State<AboutScreen> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/about-us/'))
//       ..setNavigationDelegate(NavigationDelegate(
//         onPageFinished: (url) {
//           _injectCSS(); // Inject CSS after page loads
//         },
//       ));
//   }

//   /// ✅ Inject custom CSS into the WebView to hide header, footer, and homebrew icon
//   void _injectCSS() {
//     _controller.runJavaScript('''
//       (function() {
//         // Hide header and footer
//         const header = document.querySelector('header');
//         if (header) header.style.display = 'none';

//         const footer = document.querySelector('footer');
//         if (footer) footer.style.display = 'none';

//         document.body.style.paddingTop = '0px';

//         // ✅ Hide the Homebrew icon/menu button
//         const style = document.createElement('style');
//         style.innerHTML = \`
//           a[href="#pix_popup_11633"],
//           a.pixfort-icon,
//           .btn-custom[data-popup-id=""] {
//             display: none !important;
//           }
//         \`;
//         document.head.appendChild(style);
//       })();
//     ''');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.backgroundColor,
//       appBar: AppBar(
//         title: const Text('About Us'),
//         elevation: 0,
//       ),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
// }




// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class AboutScreen extends StatefulWidget {
//   const AboutScreen({super.key});

//   @override
//   State<AboutScreen> createState() => _AboutScreenState();
// }

// class _AboutScreenState extends State<AboutScreen> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/about-us/'))
//       ..setNavigationDelegate(NavigationDelegate(
//         onPageFinished: (url) {
//           _injectCSS();
//         },
//       ));
//   }

//   void _injectCSS() {
//     _controller.runJavaScript('''
//       (function() {
//         // Hide header if you want (optional)
//         const header = document.querySelector('header');
//         if (header) header.style.display = 'none';

//         // Hide WordPress footer by id pix-page-footer
//         const footer = document.querySelector('#pix-page-footer');
//         if (footer) footer.style.display = 'none';

//         document.body.style.paddingTop = '0px';

//         // Hide Homebrew menu icon/button
//         const style = document.createElement('style');
//         style.innerHTML = \`
//           a[href="#pix_popup_11633"],
//           a.pixfort-icon,
//           .btn-custom[data-popup-id=""] {
//             display: none !important;
//           }
//         \`;
//         document.head.appendChild(style);
//       })();
//     ''');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.backgroundColor,
//       appBar: AppBar(
//         title: const Text('About Us'),
//         elevation: 0,
//       ),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class AboutScreen extends StatefulWidget {
//   const AboutScreen({super.key});

//   @override
//   State<AboutScreen> createState() => _AboutScreenState();
// }

// class _AboutScreenState extends State<AboutScreen> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/about-us/'))
//       ..setNavigationDelegate(NavigationDelegate(
//         onPageFinished: (url) {
//           _injectCSS();
//         },
//       ));
//   }

//   void _injectCSS() {
//     _controller.runJavaScript('''
//       (function() {
//         const style = document.createElement('style');
//         style.innerHTML = \`
//           header {
//             display: none !important;
//           }

//           #pix-page-footer {
//             display: none !important;
//           }

//           a[href="#pix_popup_11633"],
//           a.pixfort-icon,
//           .btn-custom[data-popup-id=""] {
//             display: none !important;
//           }

//           .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
//             display: none !important;
//           }
//         \`;
//         document.head.appendChild(style);
//       })();
//     ''');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.backgroundColor,
//       appBar: AppBar(
//         title: const Text('About Us'),
//         elevation: 0,
//       ),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class AboutScreen extends StatefulWidget {
//   const AboutScreen({super.key});

//   @override
//   State<AboutScreen> createState() => _AboutScreenState();
// }

// class _AboutScreenState extends State<AboutScreen> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/about-us/'))
//       ..setNavigationDelegate(NavigationDelegate(
//         onPageFinished: (url) {
//           _injectCSS();
//         },
//       ));
//   }

//   void _injectCSS() {
//     _controller.runJavaScript('''
//       (function() {
//         const style = document.createElement('style');
//         style.innerHTML = \`
//           /* Hide default header and footer */
//           header,
//           #pix-page-footer {
//             display: none !important;
//           }

//           /* Hide popups and extra links/buttons */
//           a[href="#pix_popup_11633"],
//           a.pixfort-icon,
//           .btn-custom[data-popup-id=""] {
//             display: none !important;
//           }

//           /* Hide breadcrumb or unwanted top text */
//           .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
//             display: none !important;
//           }

//           /* Hide navigation tab menu */
//           .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
//             display: none !important;
//           }

//           /* Hide cart/sidebar button */
//           .btn.pix-header-btn.btn-link.m-0.p-0.pix-header-text.pix-px-10.pix-cart-btn.pix-open-sidebar.text-dark-opacity-8.d-inline-flex.align-items-center.pix-waiting.pix-animate.animated {
//             display: none !important;
//           }

//           /* Hide primary action button */
//           .btn.btn-primary.font-weight-bold.d-inline-flex.align-items-center.mr-0 {
//             display: none !important;
//           }

//           /* Optional: prevent scrolling bounce on iOS */
//           body {
//             overscroll-behavior: none;
//           }
//         \`;
//         document.head.appendChild(style);
//       })();
//     ''');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.backgroundColor,
//       appBar: AppBar(
//         title: const Text('About Us'),
//         elevation: 0,
//       ),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class AboutScreen extends StatefulWidget {
//   const AboutScreen({super.key});

//   @override
//   State<AboutScreen> createState() => _AboutScreenState();
// }

// class _AboutScreenState extends State<AboutScreen> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/about-us/'))
//       ..setNavigationDelegate(NavigationDelegate(
//         onPageFinished: (url) {
//           _injectCSS();
//         },
//       ));
//   }

//   /// Injects custom CSS for both mobile and tablet/desktop views
//   void _injectCSS() {
//     _controller.runJavaScript('''
//       (function() {
//         const style = document.createElement('style');
//         style.innerHTML = \`
//           /* ===== MOBILE VIEW CUSTOMIZATIONS ===== */
//           @media (max-width: 767px) {
//             header {
//               display: none !important;
//             }
//             #pix-page-footer {
//               display: none !important;
//             }
//             a[href="#pix_popup_11633"],
//             a.pixfort-icon,
//             .btn-custom[data-popup-id=""] {
//               display: none !important;
//             }
//             .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
//               display: none !important;
//             }
//           }

//           /* ===== TABLET & DESKTOP CUSTOMIZATIONS ===== */
//           @media (min-width: 768px) {
//             /* Hide navigation menu bar */
//             .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
//               display: none !important;
//             }

//             /* Hide CTA button */
//             .btn.btn-primary.font-weight-bold.d-inline-flex.align-items-center.mr-0 {
//               display: none !important;
//             }

//             /* Center the logo */
//             .pix-logo {
//               display: block !important;
//               margin: 0 auto !important;
//               text-align: center !important;
//             }

//             /* Optional: Center logo's container */
//             header .container, 
//             header .pix-header-inner {
//               display: flex !important;
//               justify-content: center !important;
//               align-items: center !important;
//             }
//           }
//         \`;
//         document.head.appendChild(style);
//       })();
//     ''');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.backgroundColor,
//       appBar: AppBar(
//         title: const Text('About Us'),
//         elevation: 0,
//       ),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class AboutScreen extends StatefulWidget {
//   const AboutScreen({super.key});

//   @override
//   State<AboutScreen> createState() => _AboutScreenState();
// }

// class _AboutScreenState extends State<AboutScreen> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/about-us/'))
//       ..setNavigationDelegate(NavigationDelegate(
//         onPageFinished: (url) {
//           _injectCSS();
//         },
//       ));
//   }

//   /// Injects custom CSS for both mobile and tablet/desktop views
//   void _injectCSS() {
//     _controller.runJavaScript('''
//       (function() {
//         const style = document.createElement('style');
//         style.innerHTML = \`
//           /* ===== MOBILE VIEW CUSTOMIZATIONS ===== */
//           @media (max-width: 767px) {
//             header {
//               display: none !important;
//             }
//             #pix-page-footer {
//               display: none !important;
//             }
//             a[href="#pix_popup_11633"],
//             a.pixfort-icon,
//             .btn-custom[data-popup-id=""] {
//               display: none !important;
//             }
//             .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
//               display: none !important;
//             }
//           }

//           /* ===== TABLET & DESKTOP CUSTOMIZATIONS ===== */
//           @media (min-width: 768px) {
//             /* Hide navigation menu bar */
//             .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
//               display: none !important;
//             }

//             /* Keep cart button visible and align to right */
//             .pix-cart-btn {
//               margin-left: auto !important;
//               order: 999 !important;
//             }

//             /* Hide CTA button */
//             .btn.btn-primary.font-weight-bold.d-inline-flex.align-items-center.mr-0 {
//               display: none !important;
//             }

//             /* Ensure header layout for centering logo & pushing cart right */
//             header .pix-header-inner,
//             header .container {
//               display: flex !important;
//               align-items: center !important;
//               justify-content: space-between !important;
//             }

//             /* Center the logo */
//             .pix-logo {
//               display: block !important;
//               margin: 0 auto !important;
//               text-align: center !important;
//             }
//           }
//         \`;
//         document.head.appendChild(style);
//       })();
//     ''');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.backgroundColor,
//       appBar: AppBar(
//         title: const Text('About Us'),
//         elevation: 0,
//       ),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class AboutScreen extends StatefulWidget {
//   const AboutScreen({super.key});

//   @override
//   State<AboutScreen> createState() => _AboutScreenState();
// }

// class _AboutScreenState extends State<AboutScreen> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/about-us/'))
//       ..setNavigationDelegate(NavigationDelegate(
//         onPageFinished: (url) {
//           _injectCSS();
//         },
//       ));
//   }

//   /// Injects custom CSS for both mobile and tablet/desktop views
//   void _injectCSS() {
//     _controller.runJavaScript('''
//       (function() {
//         const style = document.createElement('style');
//         style.innerHTML = \`
//           /* ===== MOBILE VIEW CUSTOMIZATIONS ===== */
//           @media (max-width: 767px) {
//             header {
//               display: none !important;
//             }
//             #pix-page-footer {
//               display: none !important;
//             }
//             a[href="#pix_popup_11633"],
//             a.pixfort-icon,
//             .btn-custom[data-popup-id=""] {
//               display: none !important;
//             }
//             .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
//               display: none !important;
//             }
//           }

//           /* ===== TABLET & DESKTOP CUSTOMIZATIONS ===== */
//           @media (min-width: 768px) {
//             /* Hide navigation menu bar */
//             .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
//               display: none !important;
//             }

//             /* Hide CTA button */
//             .btn.btn-primary.font-weight-bold.d-inline-flex.align-items-center.mr-0 {
//               display: none !important;
//             }

//             /* Ensure header position for absolute child placement */
//             header {
//               position: relative !important;
//             }

//             /* Absolutely position the cart button to top-right */
//             .pix-cart-btn {
//               position: absolute !important;
//               right: 15px !important;
//               top: 50% !important;
//               transform: translateY(-50%) !important;
//               z-index: 9999 !important;
//             }

//             /* Center the logo */
//             .pix-logo {
//               display: block !important;
//               margin: 0 auto !important;
//               text-align: center !important;
//             }

//             /* Make sure container allows logo centering */
//             header .pix-header-inner,
//             header .container {
//               display: flex !important;
//               justify-content: center !important;
//               align-items: center !important;
//             }
//           }
//         \`;
//         document.head.appendChild(style);
//       })();
//     ''');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.backgroundColor,
//       appBar: AppBar(
//         title: const Text('About Us'),
//         elevation: 0,
//       ),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class AboutScreen extends StatefulWidget {
//   const AboutScreen({super.key});

//   @override
//   State<AboutScreen> createState() => _AboutScreenState();
// }

// class _AboutScreenState extends State<AboutScreen> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/about-us/'))
//       ..setNavigationDelegate(NavigationDelegate(
//         onPageFinished: (url) {
//           _injectCSS();
//         },
//       ));
//   }

//   void _injectCSS() {
//     _controller.runJavaScript(r'''
//       (function() {
//         const style = document.createElement('style');
//         style.innerHTML = `
//           /* ===== MOBILE VIEW ===== */
//           @media (max-width: 767px) {
//             header {
//               display: none !important;
//             }
//             #pix-page-footer {
//               display: none !important;
//             }
//             a[href="#pix_popup_11633"],
//             a.pixfort-icon,
//             .btn-custom[data-popup-id=""] {
//               display: none !important;
//             }
//             .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
//               display: none !important;
//             }
//           }

//           /* ===== TABLET & DESKTOP ===== */
//           @media (min-width: 768px) {
//             /* Hide menu */
//             .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
//               display: none !important;
//             }

//             /* Hide CTA button */
//             .btn.btn-primary.font-weight-bold.d-inline-flex.align-items-center.mr-0 {
//               display: none !important;
//             }

//             /* Make header relative */
//             header {
//               position: relative !important;
//             }

//             /* Move cart button to far right */
//             .btn.pix-header-btn.btn-link.m-0.p-0.pix-header-text.pix-px-10.pix-cart-btn.pix-open-sidebar.text-dark-opacity-8.d-inline-flex.align-items-center.pix-waiting.pix-animate.animated {
//               position: absolute !important;
//               right: 20px !important;
//               top: 50% !important;
//               transform: translateY(-50%) !important;
//               margin: 0 !important;
//             }

//             /* Center logo */
//             .pix-logo {
//               display: block !important;
//               margin: 0 auto !important;
//               text-align: center !important;
//             }

//             header .pix-header-inner,
//             header .container {
//               display: flex !important;
//               justify-content: center !important;
//               align-items: center !important;
//             }
//           }
//         `;
//         document.head.appendChild(style);
//       })();
//     ''');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.backgroundColor,
//       appBar: AppBar(
//         title: const Text('About Us'),
//         elevation: 0,
//       ),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../utils/app_theme.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse('https://rheumatology.org.lk/about-us/'))
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: (url) {
          _injectCSS();
        },
      ));
  }

  /// Injects custom CSS for both mobile and tablet/desktop views
  void _injectCSS() {
    _controller.runJavaScript('''
      (function() {
        const style = document.createElement('style');
        style.innerHTML = \`
          /* ===== MOBILE VIEW CUSTOMIZATIONS ===== */
          @media (max-width: 767px) {
            header {
              display: none !important;
            }
            #pix-page-footer {
              display: none !important;
            }
            a[href="#pix_popup_11633"],
            a.pixfort-icon,
            .btn-custom[data-popup-id=""] {
              display: none !important;
            }
            .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
              display: none !important;
            }
          }

          /* ===== TABLET & DESKTOP CUSTOMIZATIONS ===== */
          // @media (min-width: 768px) {
          //   /* Hide navigation menu bar */
          //   .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
          //     display: none !important;
          //   }

          //   /* Keep cart button but add spacing */
          //   .btn.pix-header-btn.btn-link.m-0.p-0.pix-header-text.pix-px-10.pix-cart-btn.pix-open-sidebar.text-dark-opacity-8.d-inline-flex.align-items-center.pix-waiting.pix-animate.animated {
          //     margin-left: 20px !important; /* spacing between logo and cart */
          //   }

          //   /* Hide CTA button */
          //   .btn.btn-primary.font-weight-bold.d-inline-flex.align-items-center.mr-0 {
          //     display: none !important;
          //   }

          //   /* Center the logo */
          //   .pix-logo {
          //     display: block !important;
          //     margin: 0 auto !important;
          //     text-align: center !important;
          //   }

          //   /* Center logo's container & space with cart */
          //   header .container, 
          //   header .pix-header-inner {
          //     display: flex !important;
          //     justify-content: center !important;
          //     align-items: center !important;
          //   }
          // }
          @media (min-width: 768px) {
          /* Hide navigation menu bar */
          .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
            display: none !important;
          }



          /* Add space between logo and cart button */
          .pix-logo, .pix-logo-scroll {
            margin-right: 390px !important;
          }

          /* Hide CTA button */
          .btn.btn-primary.font-weight-bold.d-inline-flex.align-items-center.mr-0 {
            display: none !important;
          }

          #pix-page-footer {
            display: none !important;
          }
        }
        \`;
        document.head.appendChild(style);
      })();
    ''');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('About Us'),
        elevation: 0,
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
