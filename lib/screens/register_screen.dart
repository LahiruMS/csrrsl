// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../utils/app_theme.dart';

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _institutionController = TextEditingController();
//   String _selectedMembershipType = 'Full Member';
//   String _selectedSpecialty = 'Rheumatology';
//   bool _isLoading = false;

//   final List<String> _membershipTypes = [
//     'Full Member',
//     'Associate Member',
//     'Student Member',
//     'International Member',
//   ];

//   final List<String> _specialties = [
//     'Rheumatology',
//     'Internal Medicine',
//     'Orthopedics',
//     'Immunology',
//     'General Practice',
//     'Other',
//   ];

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _institutionController.dispose();
//     super.dispose();
//   }

//   Future<void> _submitRegistration() async {
//     if (!_formKey.currentState!.validate()) {
//       return;
//     }

//     setState(() {
//       _isLoading = true;
//     });

//     // Simulate form submission
//     await Future.delayed(const Duration(seconds: 2));

//     // Prepare email content
//     final String emailBody = '''
// Registration Request - Rheumatology Association Sri Lanka

// Name: ${_nameController.text}
// Email: ${_emailController.text}
// Phone: ${_phoneController.text}
// Institution: ${_institutionController.text}
// Membership Type: $_selectedMembershipType
// Specialty: $_selectedSpecialty

// Please process this membership application.

// Best regards,
// Mobile App Registration
// ''';

//     // Launch email
//     final Uri emailLaunchUri = Uri(
//       scheme: 'mailto',
//       path: 'registration@rheumatology.org.lk',
//       query: Uri.encodeQueryComponent('subject=Membership Registration Request&body=$emailBody'),
//     );

//     try {
//       if (await canLaunchUrl(emailLaunchUri)) {
//         await launchUrl(emailLaunchUri);
//         _showSuccessDialog();
//       } else {
//         _showErrorDialog('Could not open email app');
//       }
//     } catch (e) {
//       _showErrorDialog('An error occurred while processing your request');
//     }

//     setState(() {
//       _isLoading = false;
//     });
//   }

//   void _showSuccessDialog() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           title: const Row(
//             children: [
//               Icon(
//                 Icons.check_circle,
//                 color: Colors.green,
//                 size: 28,
//               ),
//               SizedBox(width: 12),
//               Text('Success!'),
//             ],
//           ),
//           content: const Text(
//             'Your registration request has been submitted successfully. You should receive a confirmation email shortly.',
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//                 _clearForm();
//               },
//               child: const Text('OK'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _showErrorDialog(String message) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           title: const Row(
//             children: [
//               Icon(
//                 Icons.error,
//                 color: AppTheme.errorColor,
//                 size: 28,
//               ),
//               SizedBox(width: 12),
//               Text('Error'),
//             ],
//           ),
//           content: Text(message),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: const Text('OK'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _clearForm() {
//     _nameController.clear();
//     _emailController.clear();
//     _phoneController.clear();
//     _institutionController.clear();
//     setState(() {
//       _selectedMembershipType = 'Full Member';
//       _selectedSpecialty = 'Rheumatology';
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.backgroundColor,
//       appBar: AppBar(
//         title: const Text('Register Now'),
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header Section
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(24),
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                     colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
//                   ),
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppTheme.primaryColor.withOpacity(0.3),
//                       blurRadius: 10,
//                       offset: const Offset(0, 5),
//                     ),
//                   ],
//                 ),
//                 child: const Column(
//                   children: [
//                     Icon(
//                       Icons.app_registration,
//                       size: 50,
//                       color: Colors.white,
//                     ),
//                     SizedBox(height: 16),
//                     Text(
//                       'Join Our Community',
//                       style: TextStyle(
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                     SizedBox(height: 8),
//                     Text(
//                       'Become a member of the Rheumatology Association of Sri Lanka',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: Colors.white70,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 32),

//               // Registration Form
//               Container(
//                 padding: const EdgeInsets.all(24),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.withOpacity(0.1),
//                       blurRadius: 10,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Personal Information',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     const SizedBox(height: 20),

//                     // Full Name
//                     _buildTextFormField(
//                       controller: _nameController,
//                       label: 'Full Name',
//                       icon: Icons.person,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter your full name';
//                         }
//                         return null;
//                       },
//                     ),

//                     const SizedBox(height: 16),

//                     // Email
//                     _buildTextFormField(
//                       controller: _emailController,
//                       label: 'Email Address',
//                       icon: Icons.email,
//                       keyboardType: TextInputType.emailAddress,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter your email address';
//                         }
//                         if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
//                           return 'Please enter a valid email address';
//                         }
//                         return null;
//                       },
//                     ),

//                     const SizedBox(height: 16),

//                     // Phone
//                     _buildTextFormField(
//                       controller: _phoneController,
//                       label: 'Phone Number',
//                       icon: Icons.phone,
//                       keyboardType: TextInputType.phone,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter your phone number';
//                         }
//                         return null;
//                       },
//                     ),

//                     const SizedBox(height: 16),

//                     // Institution
//                     _buildTextFormField(
//                       controller: _institutionController,
//                       label: 'Institution/Hospital',
//                       icon: Icons.business,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Please enter your institution';
//                         }
//                         return null;
//                       },
//                     ),

//                     const SizedBox(height: 24),

//                     const Text(
//                       'Professional Information',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     const SizedBox(height: 20),

//                     // Membership Type
//                     _buildDropdownField(
//                       label: 'Membership Type',
//                       icon: Icons.card_membership,
//                       value: _selectedMembershipType,
//                       items: _membershipTypes,
//                       onChanged: (value) {
//                         setState(() {
//                           _selectedMembershipType = value!;
//                         });
//                       },
//                     ),

//                     const SizedBox(height: 16),

//                     // Specialty
//                     _buildDropdownField(
//                       label: 'Medical Specialty',
//                       icon: Icons.medical_services,
//                       value: _selectedSpecialty,
//                       items: _specialties,
//                       onChanged: (value) {
//                         setState(() {
//                           _selectedSpecialty = value!;
//                         });
//                       },
//                     ),

//                     const SizedBox(height: 32),

//                     // Submit Button
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton.icon(
//                         onPressed: _isLoading ? null : _submitRegistration,
//                         icon: _isLoading
//                             ? const SizedBox(
//                                 width: 20,
//                                 height: 20,
//                                 child: CircularProgressIndicator(
//                                   strokeWidth: 2,
//                                   valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                                 ),
//                               )
//                             : const Icon(Icons.send),
//                         label: Text(_isLoading ? 'Submitting...' : 'Submit Registration'),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppTheme.primaryColor,
//                           foregroundColor: Colors.white,
//                           padding: const EdgeInsets.symmetric(vertical: 16),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           elevation: 2,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 24),

//               // Membership Benefits
//               Container(
//                 padding: const EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   color: AppTheme.accentColor.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(16),
//                   border: Border.all(
//                     color: AppTheme.accentColor.withOpacity(0.3),
//                     width: 1,
//                   ),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Row(
//                       children: [
//                         Icon(
//                           Icons.star,
//                           color: AppTheme.primaryColor,
//                           size: 24,
//                         ),
//                         SizedBox(width: 12),
//                         Text(
//                           'Membership Benefits',
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black87,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 16),
//                     _buildBenefitItem('Access to exclusive medical conferences and workshops'),
//                     _buildBenefitItem('Networking opportunities with leading rheumatologists'),
//                     _buildBenefitItem('Continuing medical education programs'),
//                     _buildBenefitItem('Research collaboration opportunities'),
//                     _buildBenefitItem('Clinical practice guidelines and resources'),
//                     _buildBenefitItem('Reduced fees for association events'),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTextFormField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     TextInputType? keyboardType,
//     String? Function(String?)? validator,
//   }) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: keyboardType,
//       validator: validator,
//       decoration: InputDecoration(
//         labelText: label,
//         prefixIcon: Icon(icon, color: AppTheme.primaryColor),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: Colors.grey.shade300),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: Colors.grey.shade300),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: AppTheme.primaryColor, width: 2),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: AppTheme.errorColor),
//         ),
//         filled: true,
//         fillColor: Colors.grey.shade50,
//       ),
//     );
//   }

//   Widget _buildDropdownField({
//     required String label,
//     required IconData icon,
//     required String value,
//     required List<String> items,
//     required void Function(String?) onChanged,
//   }) {
//     return DropdownButtonFormField<String>(
//       value: value,
//       onChanged: onChanged,
//       decoration: InputDecoration(
//         labelText: label,
//         prefixIcon: Icon(icon, color: AppTheme.primaryColor),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: Colors.grey.shade300),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: Colors.grey.shade300),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: AppTheme.primaryColor, width: 2),
//         ),
//         filled: true,
//         fillColor: Colors.grey.shade50,
//       ),
//       items: items.map((String item) {
//         return DropdownMenuItem<String>(
//           value: item,
//           child: Text(item),
//         );
//       }).toList(),
//     );
//   }

//   Widget _buildBenefitItem(String benefit) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Icon(
//             Icons.check_circle,
//             color: AppTheme.primaryColor,
//             size: 16,
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Text(
//               benefit,
//               style: const TextStyle(
//                 fontSize: 14,
//                 color: Colors.black87,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/registration/'))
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
//         title: const Text('Register'),
//         elevation: 0,
//       ),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/registration/'))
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
//         title: const Text('Register'),
//         elevation: 0,
//       ),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   late final WebViewController _controller;
//   bool _hasError = false;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onPageFinished: (url) {
//             if (!_hasError) {
//               _injectCSS();
//             }
//           },
//           onWebResourceError: (WebResourceError error) {
//             // If error code indicates page not found or similar issue
//             if (error.errorCode == 404 || error.description.contains("not found")) {
//               setState(() {
//                 _hasError = true;
//               });
//             }
//           },
//         ),
//       )
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/registration/'));
//   }

//   void _injectCSS() {
//     _controller.runJavaScript('''
//       (function() {
//         const style = document.createElement('style');
//         style.innerHTML = \`
//           header, #pix-page-footer,
//           a[href="#pix_popup_11633"],
//           a.pixfort-icon,
//           .btn-custom[data-popup-id=""],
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
//         title: const Text('Register'),
//         elevation: 0,
//       ),
//       body: _hasError
//           ? const Center(
//               child: Text(
//                 'Registration is currently closed.',
//                 style: TextStyle(fontSize: 18),
//               ),
//             )
//           : WebViewWidget(controller: _controller),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../utils/app_theme.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late final WebViewController _controller;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) {
            if (!_hasError) {
              _injectCSS();
            }
          },
          onWebResourceError: (WebResourceError error) {
            // If error code indicates page not found or similar issue
            if (error.errorCode == 404 || error.description.contains("not found")) {
              setState(() {
                _hasError = true;
              });
            }
          },
        ),
      )
      ..loadRequest(Uri.parse('https://rheumatology.org.lk/registration/'));
  }

  /// Injects responsive CSS for mobile + tablet/desktop views
  void _injectCSS() {
    _controller.runJavaScript('''
      (function() {
        const style = document.createElement('style');
        style.innerHTML = \`
          /* ===== MOBILE VIEW ===== */
          @media (max-width: 767px) {
            header {
              display: none !important;
            }
            #pix-page-footer {
              display: none !important;
            }
            a[href="#pix_popup_11633"],
            a.pixfort-icon,
            .btn-custom[data-popup-id=""],
            .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
              display: none !important;
            }
          }

          /* ===== TABLET & DESKTOP VIEW ===== */
          // @media (min-width: 768px) {
          //   /* Hide navigation menu bar */
          //   .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
          //     display: none !important;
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

          //   /* Optional: Center logo container */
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
            margin-right: 270px !important;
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
        title: const Text('Register'),
        elevation: 0,
      ),
      body: _hasError
          ? const Center(
              child: Text(
                'Registration is currently closed.',
                style: TextStyle(fontSize: 18),
              ),
            )
          : WebViewWidget(controller: _controller),
    );
  }
}
