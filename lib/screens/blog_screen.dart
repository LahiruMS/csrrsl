// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class BlogScreen extends StatefulWidget {
//   const BlogScreen({super.key});

//   @override
//   State<BlogScreen> createState() => _BlogScreenState();
// }

// class _BlogScreenState extends State<BlogScreen> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/blog/'))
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
//         title: const Text('Blog'),
//         elevation: 0,
//       ),
      
//       body: 
//       WebViewWidget(controller: _controller),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import '../utils/app_theme.dart';

// class BlogScreen extends StatefulWidget {
//   const BlogScreen({super.key});

//   @override
//   State<BlogScreen> createState() => _BlogScreenState();
// }

// class _BlogScreenState extends State<BlogScreen> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..loadRequest(Uri.parse('https://rheumatology.org.lk/blog/'))
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onPageFinished: (url) {
//             _injectCSS();
//           },
//         ),
//       );
//   }

//   /// Injects responsive CSS for mobile + tablet/desktop views
//   void _injectCSS() {
//     _controller.runJavaScript('''
//       (function() {
//         const style = document.createElement('style');
//         style.innerHTML = \`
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
//             .btn-custom[data-popup-id=""],
//             .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
//               display: none !important;
//             }
//           }

//           /* ===== TABLET & DESKTOP VIEW ===== */
//           // @media (min-width: 768px) {
//           //   /* Hide navigation menu bar */
//           //   .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
//           //     display: none !important;
//           //   }

//           //   /* Hide CTA button */
//           //   .btn.btn-primary.font-weight-bold.d-inline-flex.align-items-center.mr-0 {
//           //     display: none !important;
//           //   }

//           //   /* Center the logo */
//           //   .pix-logo {
//           //     display: block !important;
//           //     margin: 0 auto !important;
//           //     text-align: center !important;
//           //   }

//           //   /* Optional: Center logo container */
//           //   header .container, 
//           //   header .pix-header-inner {
//           //     display: flex !important;
//           //     justify-content: center !important;
//           //     align-items: center !important;
//           //   }
//           // }
//            @media (min-width: 768px) {
//           /* Hide navigation menu bar */
//           .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
//             display: none !important;
//           }



//           /* Add space between logo and cart button */
//           .pix-logo, .pix-logo-scroll {
//             margin-right: 270px !important;
//           }

//           /* Hide CTA button */
//           .btn.btn-primary.font-weight-bold.d-inline-flex.align-items-center.mr-0 {
//             display: none !important;
//           }

//           #pix-page-footer {
//             display: none !important;
//           }
//         }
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
//         title: const Text('Blog'),
//         elevation: 0,
//       ),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
// }





import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../utils/app_theme.dart';

class BlogScreen extends StatefulWidget {
  const BlogScreen({super.key});

  @override
  State<BlogScreen> createState() => _BlogScreenState();
}

class _BlogScreenState extends State<BlogScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse('https://rheumatology.org.lk/blog/'))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) {
            _injectCSS();
          },
        ),
      );
  }

  // void _injectCSS() {
  //   _controller.runJavaScript('''
  //     (function() {
  //       const style = document.createElement('style');
  //       style.innerHTML = \`
  //         header, #pix-page-footer {
  //           display: none !important;
  //         }
  //       \`;
  //       document.head.appendChild(style);
  //     })();
  //   ''');
  // }
  void _injectCSS() {
  _controller.runJavaScript('''
    (function() {
      const style = document.createElement('style');
      style.innerHTML = \`
        /* ===== MOBILE VIEW ===== */
        @media (max-width: 767px) {
          header { display: none !important; }
          #pix-page-footer { display: none !important; }
          a[href="#pix_popup_11633"],
          a.pixfort-icon,
          .btn-custom[data-popup-id=""],
          .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
            display: none !important;
          }
        }

        /* ===== TABLET & DESKTOP VIEW ===== */
        @media (min-width: 768px) {
          .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
            display: none !important;
          }
          .pix-logo, .pix-logo-scroll {
            margin-right: 270px !important;
          }
          .btn.btn-primary.font-weight-bold.d-inline-flex.align-items-center.mr-0 {
            display: none !important;
          }
          #pix-page-footer { display: none !important; }
        }
      \`;
      document.head.appendChild(style);
    })();
  ''');
}


  // void _showSources() {
  //   showModalBottomSheet(
  //     context: context,
  //     builder: (context) => Container(
  //       padding: const EdgeInsets.all(16),
  //       child: ListView(
  //         children: const [
  //           Text(
  //             "Sources",
  //             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
  //           ),
  //           SizedBox(height: 8),
  //           Text("• WHO – Healthy Diet: https://www.who.int/news-room/fact-sheets/detail/healthy-diet"),
  //           Text("• CDC – Physical Activity Guidelines: https://www.cdc.gov/physical-activity-basics"),
  //           Text("• National Kidney Foundation – Water & Kidneys: https://www.kidney.org/kidney-topics/water-kidneys-and-urine"),
  //           Text("• NCCIH – Ginger and Inflammation: https://www.nccih.nih.gov/health/ginger"),
  //           // Add more sources as needed
  //         ],
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Blog'),
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.info_outline),
        //     onPressed: _showSources,
        //   ),
        // ],
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
