import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../utils/app_theme.dart';

class BecomeMedicalRheumatologist extends StatefulWidget {
  const BecomeMedicalRheumatologist({super.key});

  @override
  State<BecomeMedicalRheumatologist> createState() => _BecomeMedicalRheumatologistState();
}

class _BecomeMedicalRheumatologistState extends State<BecomeMedicalRheumatologist> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse('https://rheumatology.org.lk/how-to-become-a-specialist-in-medical-rehabilitation/'))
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
        title: const Text('Become a Medical Rheumatologist'),
        elevation: 0,
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
