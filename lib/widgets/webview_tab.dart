// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'dart:async';
// import '../screens/no_internet_screen.dart';
// import '../utils/app_theme.dart';

// class WebViewTab extends StatefulWidget {
//   final String url;
  
//   const WebViewTab({
//     super.key,
//     required this.url,
//   });

//   @override
//   State<WebViewTab> createState() => _WebViewTabState();
// }

// class _WebViewTabState extends State<WebViewTab> {
//   late WebViewController _controller;
//   bool _isLoading = true;
//   bool _hasError = false;
//   bool _isConnected = true;
//   StreamSubscription<ConnectivityResult>? _connectivitySubscription;

//   @override
//   void initState() {
//     super.initState();
//     _initializeWebView();
//     _checkConnectivity();
//     _listenToConnectivity();
//   }

//   void _initializeWebView() {
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onProgress: (int progress) {
//             if (progress == 100) {
//               setState(() {
//                 _isLoading = false;
//               });
//             }
//           },
//           onPageStarted: (String url) {
//             setState(() {
//               _isLoading = true;
//               _hasError = false;
//             });
//           },
//           onPageFinished: (String url) {
//             setState(() {
//               _isLoading = false;
//             });
//           },
//           onWebResourceError: (WebResourceError error) {
//             setState(() {
//               _hasError = true;
//               _isLoading = false;
//             });
//           },
//         ),
//       );
//   }

//   Future<void> _checkConnectivity() async {
//     final connectivityResult = await Connectivity().checkConnectivity();
//     setState(() {
//       _isConnected = connectivityResult != ConnectivityResult.none;
//     });
    
//     if (_isConnected) {
//       _loadUrl();
//     }
//   }

//   void _listenToConnectivity() {
//     _connectivitySubscription = Connectivity().onConnectivityChanged.listen(
//       (ConnectivityResult result) {
//         setState(() {
//           _isConnected = result != ConnectivityResult.none;
//         });
        
//         if (_isConnected && (_hasError || !_isLoading)) {
//           _loadUrl();
//         }
//       },
//     );
//   }

//   void _loadUrl() {
//     _controller.loadRequest(Uri.parse(widget.url));
//   }

//   void _retry() {
//     setState(() {
//       _hasError = false;
//       _isLoading = true;
//     });
//     _checkConnectivity();
//   }

//   @override
//   void dispose() {
//     _connectivitySubscription?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!_isConnected) {
//       return NoInternetScreen(onRetry: _retry);
//     }

//     if (_hasError) {
//       return _buildErrorScreen();
//     }

//     return Stack(
//       children: [
//         WebViewWidget(controller: _controller),
//         if (_isLoading)
//           Container(
//             color: Colors.white,
//             child: const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(
//                     valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
//                   ),
//                   SizedBox(height: 16),
//                   Text(
//                     'Loading...',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: AppTheme.primaryColor,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//       ],
//     );
//   }

//   Widget _buildErrorScreen() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(
//               Icons.error_outline,
//               size: 80,
//               color: AppTheme.errorColor,
//             ),
//             const SizedBox(height: 24),
//             const Text(
//               'Failed to Load Page',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: AppTheme.errorColor,
//               ),
//             ),
//             const SizedBox(height: 12),
//             const Text(
//               'Something went wrong while loading the page. Please check your internet connection and try again.',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Colors.grey,
//               ),
//             ),
//             const SizedBox(height: 32),
//             ElevatedButton.icon(
//               onPressed: _retry,
//               icon: const Icon(Icons.refresh),
//               label: const Text('Retry'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppTheme.primaryColor,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 24,
//                   vertical: 12,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'dart:async';
// import '../screens/no_internet_screen.dart';
// import '../utils/app_theme.dart';

// class WebViewTab extends StatefulWidget {
//   final String url;

//   const WebViewTab({
//     super.key,
//     required this.url,
//   });

//   @override
//   State<WebViewTab> createState() => _WebViewTabState();
// }

// class _WebViewTabState extends State<WebViewTab> {
//   late WebViewController _controller;
//   bool _isLoading = true;
//   bool _hasError = false;
//   bool _isConnected = true;
//   StreamSubscription<ConnectivityResult>? _connectivitySubscription;

//   @override
//   void initState() {
//     super.initState();
//     _initializeWebView();
//     _checkConnectivity();
//     _listenToConnectivity();
//   }

//   void _initializeWebView() {
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onProgress: (int progress) {
//             if (progress == 100) {
//               setState(() {
//                 _isLoading = false;
//               });
//             }
//           },
//           onPageStarted: (String url) {
//             setState(() {
//               _isLoading = true;
//               _hasError = false;
//             });
//           },
//           onPageFinished: (String url) {
//             setState(() {
//               _isLoading = false;
//             });

//             // ✅ Inject JavaScript to hide the Homebrew icon
//             _injectHideHomebrewIcon();
//           },
//           onWebResourceError: (WebResourceError error) {
//             setState(() {
//               _hasError = true;
//               _isLoading = false;
//             });
//           },
//         ),
//       );
//   }

//   /// ✅ Inject CSS to hide the Homebrew icon via JavaScript
//   void _injectHideHomebrewIcon() {
//     _controller.runJavaScript('''
//       (function() {
//         var style = document.createElement('style');
//         style.innerHTML = `
//           a[href="#pix_popup_11633"],
//           a.pixfort-icon,
//           .btn-custom[data-popup-id=""] {
//             display: none !important;
//           }
//         `;
//         document.head.appendChild(style);
//       })();
//     ''');
//   }

//   Future<void> _checkConnectivity() async {
//     final connectivityResult = await Connectivity().checkConnectivity();
//     setState(() {
//       _isConnected = connectivityResult != ConnectivityResult.none;
//     });

//     if (_isConnected) {
//       _loadUrl();
//     }
//   }

//   void _listenToConnectivity() {
//     _connectivitySubscription = Connectivity().onConnectivityChanged.listen(
//       (ConnectivityResult result) {
//         setState(() {
//           _isConnected = result != ConnectivityResult.none;
//         });

//         if (_isConnected && (_hasError || !_isLoading)) {
//           _loadUrl();
//         }
//       },
//     );
//   }

//   void _loadUrl() {
//     _controller.loadRequest(Uri.parse(widget.url));
//   }

//   void _retry() {
//     setState(() {
//       _hasError = false;
//       _isLoading = true;
//     });
//     _checkConnectivity();
//   }

//   @override
//   void dispose() {
//     _connectivitySubscription?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!_isConnected) {
//       return NoInternetScreen(onRetry: _retry);
//     }

//     if (_hasError) {
//       return _buildErrorScreen();
//     }

//     return Stack(
//       children: [
//         WebViewWidget(controller: _controller),
//         if (_isLoading)
//           Container(
//             color: Colors.white,
//             child: const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(
//                     valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
//                   ),
//                   SizedBox(height: 16),
//                   Text(
//                     'Loading...',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: AppTheme.primaryColor,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//       ],
//     );
//   }

//   Widget _buildErrorScreen() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(
//               Icons.error_outline,
//               size: 80,
//               color: AppTheme.errorColor,
//             ),
//             const SizedBox(height: 24),
//             const Text(
//               'Failed to Load Page',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: AppTheme.errorColor,
//               ),
//             ),
//             const SizedBox(height: 12),
//             const Text(
//               'Something went wrong while loading the page. Please check your internet connection and try again.',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Colors.grey,
//               ),
//             ),
//             const SizedBox(height: 32),
//             ElevatedButton.icon(
//               onPressed: _retry,
//               icon: const Icon(Icons.refresh),
//               label: const Text('Retry'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppTheme.primaryColor,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 24,
//                   vertical: 12,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'dart:async';
// import '../screens/no_internet_screen.dart';
// import '../utils/app_theme.dart';

// class WebViewTab extends StatefulWidget {
//   final String url;

//   const WebViewTab({
//     super.key,
//     required this.url,
//   });

//   @override
//   State<WebViewTab> createState() => _WebViewTabState();
// }

// class _WebViewTabState extends State<WebViewTab> {
//   late WebViewController _controller;
//   bool _isLoading = true;
//   bool _hasError = false;
//   bool _isConnected = true;
//   StreamSubscription<ConnectivityResult>? _connectivitySubscription;

//   @override
//   void initState() {
//     super.initState();
//     _initializeWebView();
//     _checkConnectivity();
//     _listenToConnectivity();
//   }

//   void _initializeWebView() {
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onProgress: (int progress) {
//             if (progress == 100) {
//               setState(() {
//                 _isLoading = false;
//               });
//             }
//           },
//           onPageStarted: (String url) {
//             setState(() {
//               _isLoading = true;
//               _hasError = false;
//             });
//           },
//           onPageFinished: (String url) {
//             setState(() {
//               _isLoading = false;
//             });
//             _injectHideElements();
//           },
//           onWebResourceError: (WebResourceError error) {
//             setState(() {
//               _hasError = true;
//               _isLoading = false;
//             });
//           },
//         ),
//       );
//   }

//   void _injectHideElements() {
//     _controller.runJavaScript('''
//       (function() {
//         var style = document.createElement('style');
//         style.innerHTML = \`
//           /* Hide Homebrew menu icon */
//           a[href="#pix_popup_11633"],
//           a.pixfort-icon,
//           .btn-custom[data-popup-id=""] {
//             display: none !important;
//           }
//           /* Hide WordPress footer with id pix-page-footer */
//           #pix-page-footer {
//             display: none !important;
//           }
//         \`;
//         document.head.appendChild(style);
//       })();
//     ''');
//   }

//   Future<void> _checkConnectivity() async {
//     final connectivityResult = await Connectivity().checkConnectivity();
//     setState(() {
//       _isConnected = connectivityResult != ConnectivityResult.none;
//     });

//     if (_isConnected) {
//       _loadUrl();
//     }
//   }

//   void _listenToConnectivity() {
//     _connectivitySubscription = Connectivity().onConnectivityChanged.listen(
//       (ConnectivityResult result) {
//         setState(() {
//           _isConnected = result != ConnectivityResult.none;
//         });

//         if (_isConnected && (_hasError || !_isLoading)) {
//           _loadUrl();
//         }
//       },
//     );
//   }

//   void _loadUrl() {
//     _controller.loadRequest(Uri.parse(widget.url));
//   }

//   void _retry() {
//     setState(() {
//       _hasError = false;
//       _isLoading = true;
//     });
//     _checkConnectivity();
//   }

//   @override
//   void dispose() {
//     _connectivitySubscription?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!_isConnected) {
//       return NoInternetScreen(onRetry: _retry);
//     }

//     if (_hasError) {
//       return _buildErrorScreen();
//     }

//     return Stack(
//       children: [
//         WebViewWidget(controller: _controller),
//         if (_isLoading)
//           Container(
//             color: Colors.white,
//             child: const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(
//                     valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
//                   ),
//                   SizedBox(height: 16),
//                   Text(
//                     'Loading...',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: AppTheme.primaryColor,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//       ],
//     );
//   }

//   Widget _buildErrorScreen() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(
//               Icons.error_outline,
//               size: 80,
//               color: AppTheme.errorColor,
//             ),
//             const SizedBox(height: 24),
//             const Text(
//               'Failed to Load Page',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: AppTheme.errorColor,
//               ),
//             ),
//             const SizedBox(height: 12),
//             const Text(
//               'Something went wrong while loading the page. Please check your internet connection and try again.',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Colors.grey,
//               ),
//             ),
//             const SizedBox(height: 32),
//             ElevatedButton.icon(
//               onPressed: _retry,
//               icon: const Icon(Icons.refresh),
//               label: const Text('Retry'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppTheme.primaryColor,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 24,
//                   vertical: 12,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'dart:async';
// import '../screens/no_internet_screen.dart';
// import '../utils/app_theme.dart';

// class WebViewTab extends StatefulWidget {
//   final String url;

//   const WebViewTab({
//     super.key,
//     required this.url,
//   });

//   @override
//   State<WebViewTab> createState() => _WebViewTabState();
// }

// class _WebViewTabState extends State<WebViewTab> {
//   late WebViewController _controller;
//   bool _isLoading = true;
//   bool _hasError = false;
//   bool _isConnected = true;
//   StreamSubscription<ConnectivityResult>? _connectivitySubscription;

//   @override
//   void initState() {
//     super.initState();
//     _initializeWebView();
//     _checkConnectivity();
//     _listenToConnectivity();
//   }

//   void _initializeWebView() {
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onProgress: (int progress) {
//             if (progress == 100) {
//               setState(() {
//                 _isLoading = false;
//               });
//             }
//           },
//           onPageStarted: (String url) {
//             setState(() {
//               _isLoading = true;
//               _hasError = false;
//             });
//           },
//           onPageFinished: (String url) {
//             setState(() {
//               _isLoading = false;
//             });
//             _injectHideElements();
//           },
//           onWebResourceError: (WebResourceError error) {
//             setState(() {
//               _hasError = true;
//               _isLoading = false;
//             });
//           },
//         ),
//       );
//   }

//   void _injectHideElements() {
//     _controller.runJavaScript('''
//       (function() {
//         const style = document.createElement('style');
//         style.innerHTML = \`
//           /* Hide Homebrew icon */
//           a[href="#pix_popup_11633"],
//           a.pixfort-icon,
//           .btn-custom[data-popup-id=""] {
//             display: none !important;
//           }

//           /* Hide footer */
//           #pix-page-footer {
//             display: none !important;
//           }

//           /* Hide register button */
//           .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
//             display: none !important;
//           }
//         \`;
//         document.head.appendChild(style);
//       })();
//     ''');
//   }

//   Future<void> _checkConnectivity() async {
//     final connectivityResult = await Connectivity().checkConnectivity();
//     setState(() {
//       _isConnected = connectivityResult != ConnectivityResult.none;
//     });

//     if (_isConnected) {
//       _loadUrl();
//     }
//   }

//   void _listenToConnectivity() {
//     _connectivitySubscription = Connectivity().onConnectivityChanged.listen(
//       (ConnectivityResult result) {
//         setState(() {
//           _isConnected = result != ConnectivityResult.none;
//         });

//         if (_isConnected && (_hasError || !_isLoading)) {
//           _loadUrl();
//         }
//       },
//     );
//   }

//   void _loadUrl() {
//     _controller.loadRequest(Uri.parse(widget.url));
//   }

//   void _retry() {
//     setState(() {
//       _hasError = false;
//       _isLoading = true;
//     });
//     _checkConnectivity();
//   }

//   @override
//   void dispose() {
//     _connectivitySubscription?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!_isConnected) {
//       return NoInternetScreen(onRetry: _retry);
//     }

//     if (_hasError) {
//       return _buildErrorScreen();
//     }

//     return Stack(
//       children: [
//         WebViewWidget(controller: _controller),
//         if (_isLoading)
//           Container(
//             color: Colors.white,
//             child: const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(
//                     valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
//                   ),
//                   SizedBox(height: 16),
//                   Text(
//                     'Loading...',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: AppTheme.primaryColor,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//       ],
//     );
//   }

//   Widget _buildErrorScreen() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(
//               Icons.error_outline,
//               size: 80,
//               color: AppTheme.errorColor,
//             ),
//             const SizedBox(height: 24),
//             const Text(
//               'Failed to Load Page',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: AppTheme.errorColor,
//               ),
//             ),
//             const SizedBox(height: 12),
//             const Text(
//               'Something went wrong while loading the page. Please check your internet connection and try again.',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Colors.grey,
//               ),
//             ),
//             const SizedBox(height: 32),
//             ElevatedButton.icon(
//               onPressed: _retry,
//               icon: const Icon(Icons.refresh),
//               label: const Text('Retry'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppTheme.primaryColor,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 24,
//                   vertical: 12,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'dart:async';
// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:dio/dio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:open_file/open_file.dart';

// import '../screens/no_internet_screen.dart';
// import '../utils/app_theme.dart';

// class WebViewTab extends StatefulWidget {
//   final String url;

//   const WebViewTab({super.key, required this.url});

//   @override
//   State<WebViewTab> createState() => _WebViewTabState();
// }

// class _WebViewTabState extends State<WebViewTab> {
//   late WebViewController _controller;
//   bool _isLoading = true;
//   bool _hasError = false;
//   bool _isConnected = true;
//   StreamSubscription<ConnectivityResult>? _connectivitySubscription;

//   @override
//   void initState() {
//     super.initState();
//     _initializeWebView();
//     _checkConnectivity();
//     _listenToConnectivity();
//   }

//   void _initializeWebView() {
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onProgress: (progress) {
//             if (progress == 100) {
//               setState(() => _isLoading = false);
//             }
//           },
//           onPageStarted: (_) {
//             setState(() {
//               _isLoading = true;
//               _hasError = false;
//             });
//           },
//           onPageFinished: (_) {
//             setState(() => _isLoading = false);
//             _injectHideElements();
//           },
//           onWebResourceError: (_) {
//             setState(() {
//               _hasError = true;
//               _isLoading = false;
//             });
//           },
//           onNavigationRequest: (request) async {
//             if (request.url.endsWith(".pdf")) {
//               _downloadAndOpenPDF(request.url);
//               return NavigationDecision.prevent;
//             }
//             return NavigationDecision.navigate;
//           },
//         ),
//       );
//   }

//   Future<void> _downloadAndOpenPDF(String url) async {
//     try {
//       final dir = await getApplicationDocumentsDirectory();
//       final fileName = url.split('/').last;
//       final filePath = '${dir.path}/$fileName';

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Downloading PDF...')),
//       );

//       final response = await Dio().download(url, filePath);

//       if (response.statusCode == 200) {
//         await OpenFile.open(filePath);
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Failed to download PDF')),
//         );
//       }
//     } catch (e) {
//       debugPrint("PDF Download Error: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Error downloading PDF')),
//       );
//     }
//   }

//   void _injectHideElements() {
//     _controller.runJavaScript('''
//       (function() {
//         const style = document.createElement('style');
//         style.innerHTML = \`
//           a[href="#pix_popup_11633"],
//           a.pixfort-icon,
//           .btn-custom[data-popup-id=""],
//           #pix-page-footer,
//           .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
//             display: none !important;
//           }
//         \`;
//         document.head.appendChild(style);
//       })();
//     ''');
//   }

//   Future<void> _checkConnectivity() async {
//     final result = await Connectivity().checkConnectivity();
//     setState(() => _isConnected = result != ConnectivityResult.none);

//     if (_isConnected) {
//       _loadUrl();
//     }
//   }

//   void _listenToConnectivity() {
//     _connectivitySubscription = Connectivity().onConnectivityChanged.listen(
//       (result) {
//         final connected = result != ConnectivityResult.none;
//         setState(() => _isConnected = connected);

//         if (connected && (_hasError || !_isLoading)) {
//           _loadUrl();
//         }
//       },
//     );
//   }

//   void _loadUrl() {
//     _controller.loadRequest(Uri.parse(widget.url));
//   }

//   void _retry() {
//     setState(() {
//       _hasError = false;
//       _isLoading = true;
//     });
//     _checkConnectivity();
//   }

//   @override
//   void dispose() {
//     _connectivitySubscription?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!_isConnected) return NoInternetScreen(onRetry: _retry);
//     if (_hasError) return _buildErrorScreen();

//     return Stack(
//       children: [
//         WebViewWidget(controller: _controller),
//         if (_isLoading)
//           Container(
//             color: Colors.white,
//             child: const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(
//                     valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
//                   ),
//                   SizedBox(height: 16),
//                   Text(
//                     'Loading...',
//                     style: TextStyle(fontSize: 16, color: AppTheme.primaryColor),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//       ],
//     );
//   }

//   Widget _buildErrorScreen() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.error_outline, size: 80, color: AppTheme.errorColor),
//             const SizedBox(height: 24),
//             const Text(
//               'Failed to Load Page',
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.errorColor),
//             ),
//             const SizedBox(height: 12),
//             const Text(
//               'Something went wrong while loading the page. Please check your internet connection and try again.',
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 16, color: Colors.grey),
//             ),
//             const SizedBox(height: 32),
//             ElevatedButton.icon(
//               onPressed: _retry,
//               icon: const Icon(Icons.refresh),
//               label: const Text('Retry'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppTheme.primaryColor,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// import 'dart:async';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:dio/dio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:open_file/open_file.dart';

// import '../screens/no_internet_screen.dart';
// import '../utils/app_theme.dart';

// class WebViewTab extends StatefulWidget {
//   final String url;
//   final bool showAppBarBackButton;

//   const WebViewTab({
//     super.key,
//     required this.url,
//     this.showAppBarBackButton = false,
//   });

//   @override
//   State<WebViewTab> createState() => _WebViewTabState();
// }

// class _WebViewTabState extends State<WebViewTab> {
//   late final WebViewController _controller;
//   bool _isLoading = true;
//   bool _hasError = false;
//   bool _isConnected = true;
//   bool _canGoBack = false;
//   StreamSubscription<ConnectivityResult>? _connectivitySubscription;

//   @override
//   void initState() {
//     super.initState();
//     _initializeWebView();
//     _checkConnectivity();
//     _listenToConnectivity();
//   }

//   void _initializeWebView() {
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onProgress: (progress) {
//             if (progress == 100) {
//               setState(() => _isLoading = false);
//             }
//           },
//           onPageStarted: (_) {
//             setState(() {
//               _isLoading = true;
//               _hasError = false;
//             });
//           },
//           onPageFinished: (_) async {
//             setState(() => _isLoading = false);
//             _injectHideElements();

//             final canGoBack = await _controller.canGoBack();
//             setState(() => _canGoBack = canGoBack);
//           },
//           onWebResourceError: (_) {
//             setState(() {
//               _hasError = true;
//               _isLoading = false;
//             });
//           },
//           onNavigationRequest: (request) async {
//             if (request.url.endsWith(".pdf")) {
//               _downloadAndOpenPDF(request.url);
//               return NavigationDecision.prevent;
//             }
//             return NavigationDecision.navigate;
//           },
//         ),
//       );
//   }

//   Future<void> _downloadAndOpenPDF(String url) async {
//     try {
//       final dir = await getApplicationDocumentsDirectory();
//       final fileName = url.split('/').last;
//       final filePath = '${dir.path}/$fileName';

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Downloading PDF...')),
//       );

//       final response = await Dio().download(url, filePath);

//       if (response.statusCode == 200) {
//         await OpenFile.open(filePath);
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Failed to download PDF')),
//         );
//       }
//     } catch (e) {
//       debugPrint("PDF Download Error: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Error downloading PDF')),
//       );
//     }
//   }

//   void _injectHideElements() {
//     _controller.runJavaScript('''
//       (function() {
//         const style = document.createElement('style');
//         style.innerHTML = \`
//           a[href="#pix_popup_11633"],
//           a.pixfort-icon,
//           .btn-custom[data-popup-id=""],
//           #pix-page-footer,
//           .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
//             display: none !important;
//           }
//         \`;
//         document.head.appendChild(style);
//       })();
//     ''');
//   }

//   Future<void> _checkConnectivity() async {
//     final result = await Connectivity().checkConnectivity();
//     setState(() => _isConnected = result != ConnectivityResult.none);

//     if (_isConnected) {
//       _loadUrl();
//     }
//   }

//   void _listenToConnectivity() {
//     _connectivitySubscription = Connectivity().onConnectivityChanged.listen(
//       (result) {
//         final connected = result != ConnectivityResult.none;
//         setState(() => _isConnected = connected);

//         if (connected && (_hasError || !_isLoading)) {
//           _loadUrl();
//         }
//       },
//     );
//   }

//   void _loadUrl() {
//     _controller.loadRequest(Uri.parse(widget.url));
//   }

//   void _retry() {
//     setState(() {
//       _hasError = false;
//       _isLoading = true;
//     });
//     _checkConnectivity();
//   }

//   @override
//   void dispose() {
//     _connectivitySubscription?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!_isConnected) return NoInternetScreen(onRetry: _retry);
//     if (_hasError) return _buildErrorScreen();

//     return WillPopScope(
//       onWillPop: () async {
//         if (await _controller.canGoBack()) {
//           _controller.goBack();
//           return false;
//         }
//         return true;
//       },
//       child: Column(
//         children: [
//           if (widget.showAppBarBackButton && _canGoBack)
//             Container(
//               color: AppTheme.primaryColor,
//               child: SafeArea(
//                 child: Row(
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.arrow_back, color: Colors.white),
//                       onPressed: () async {
//                         if (await _controller.canGoBack()) {
//                           _controller.goBack();
//                           final canGoBack = await _controller.canGoBack();
//                           setState(() => _canGoBack = canGoBack);
//                         }
//                       },
//                     ),
//                     const Text(
//                       "Back",
//                       style: TextStyle(color: Colors.white, fontSize: 16),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           Expanded(
//             child: Stack(
//               children: [
//                 WebViewWidget(controller: _controller),
//                 if (_isLoading)
//                   Container(
//                     color: Colors.white,
//                     child: const Center(
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           CircularProgressIndicator(
//                             valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
//                           ),
//                           SizedBox(height: 16),
//                           Text(
//                             'Loading...',
//                             style: TextStyle(fontSize: 16, color: AppTheme.primaryColor),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildErrorScreen() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.error_outline, size: 80, color: AppTheme.errorColor),
//             const SizedBox(height: 24),
//             const Text(
//               'Failed to Load Page',
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.errorColor),
//             ),
//             const SizedBox(height: 12),
//             const Text(
//               'Something went wrong while loading the page. Please check your internet connection and try again.',
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 16, color: Colors.grey),
//             ),
//             const SizedBox(height: 32),
//             ElevatedButton.icon(
//               onPressed: _retry,
//               icon: const Icon(Icons.refresh),
//               label: const Text('Retry'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppTheme.primaryColor,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'dart:async';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:dio/dio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:open_file/open_file.dart';

// import '../screens/no_internet_screen.dart';
// import '../utils/app_theme.dart';

// class WebViewTab extends StatefulWidget {
//   final String url;
//   final bool showAppBarBackButton;

//   const WebViewTab({
//     super.key,
//     required this.url,
//     this.showAppBarBackButton = false,
//   });

//   @override
//   State<WebViewTab> createState() => _WebViewTabState();
// }

// class _WebViewTabState extends State<WebViewTab> {
//   late final WebViewController _controller;
//   bool _isLoading = true;
//   bool _hasError = false;
//   bool _isConnected = true;
//   bool _canGoBack = false;
//   StreamSubscription<ConnectivityResult>? _connectivitySubscription;

//   @override
//   void initState() {
//     super.initState();
//     _initializeWebView();
//     _checkConnectivity();
//     _listenToConnectivity();
//   }

//   void _initializeWebView() {
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onProgress: (progress) {
//             if (progress == 100) {
//               setState(() => _isLoading = false);
//             }
//           },
//           onPageStarted: (_) {
//             setState(() {
//               _isLoading = true;
//               _hasError = false;
//             });
//           },
//           onPageFinished: (_) async {
//             setState(() => _isLoading = false);
//             _injectHideElements();

//             final canGoBack = await _controller.canGoBack();
//             setState(() => _canGoBack = canGoBack);
//           },
//           onWebResourceError: (_) {
//             setState(() {
//               _hasError = true;
//               _isLoading = false;
//             });
//           },
//           onNavigationRequest: (request) async {
//             if (request.url.endsWith(".pdf")) {
//               _downloadAndOpenPDF(request.url);
//               return NavigationDecision.prevent;
//             }
//             return NavigationDecision.navigate;
//           },
//         ),
//       );
//   }

//   Future<void> _downloadAndOpenPDF(String url) async {
//     try {
//       final dir = await getApplicationDocumentsDirectory();
//       final fileName = url.split('/').last;
//       final filePath = '${dir.path}/$fileName';

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Downloading PDF...')),
//       );

//       final response = await Dio().download(url, filePath);

//       if (response.statusCode == 200) {
//         await OpenFile.open(filePath);
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Failed to download PDF')),
//         );
//       }
//     } catch (e) {
//       debugPrint("PDF Download Error: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Error downloading PDF')),
//       );
//     }
//   }

//   /// Updated method with mobile + tablet/desktop CSS
//   // void _injectHideElements() {
//   //   _controller.runJavaScript('''
//   //     (function() {
//   //       const style = document.createElement('style');
//   //       style.innerHTML = \`
//   //         /* ===== MOBILE VIEW ===== */
//   //         @media (max-width: 767px) {
//   //           header {
//   //             display: none !important;
//   //           }
//   //           #pix-page-footer {
//   //             display: none !important;
//   //           }
//   //           a[href="#pix_popup_11633"],
//   //           a.pixfort-icon,
//   //           .btn-custom[data-popup-id=""],
//   //           .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
//   //             display: none !important;
//   //           }
//   //         }

//   //         /* ===== TABLET & DESKTOP VIEW ===== */
//   //         @media (min-width: 768px) {
//   //           /* Hide navigation menu bar */
//   //           .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
//   //             display: none !important;
//   //           }

//   //           /* Hide cart button */
//   //           .btn.pix-header-btn.btn-link.m-0.p-0.pix-header-text.pix-px-10.pix-cart-btn.pix-open-sidebar.text-dark-opacity-8.d-inline-flex.align-items-center.pix-waiting.pix-animate.animated {
//   //             display: none !important;
//   //           }

//   //           /* Hide CTA button */
//   //           .btn.btn-primary.font-weight-bold.d-inline-flex.align-items-center.mr-0 {
//   //             display: none !important;
//   //           }

//   //           /* Center the logo */
//   //           .pix-logo {
//   //             display: block !important;
//   //             margin: 0 auto !important;
//   //             text-align: center !important;
//   //           }

//   //           .pix-logo-scroll {
//   //             display: none !important;
//   //           }

//   //           #pix-page-footer {
//   //             display: none !important;
//   //           }

//   //           // /* Optional: Center logo container */
//   //           // header .container, 
//   //           // header .pix-header-inner {
//   //           //   display: flex !important;
//   //           //   justify-content: center !important;
//   //           //   align-items: center !important;
//   //           // }
//   //         }
//   //       \`;
//   //       document.head.appendChild(style);
//   //     })();
//   //   ''');
//   // }

//   void _injectHideElements() {
//   _controller.runJavaScript('''
//     (function() {
//       const style = document.createElement('style');
//       style.innerHTML = \`
//         /* ===== MOBILE VIEW ===== */
//         @media (max-width: 767px) {
//           header {
//             display: none !important;
//           }
//           #pix-page-footer {
//             display: none !important;
//           }
//           a[href="#pix_popup_11633"],
//           a.pixfort-icon,
//           .btn-custom[data-popup-id=""],
//           .d-inline-flex.align-items-center.d-inline-block2.text-sm.mb-0 {
//             display: none !important;
//           }
//         }

//         /* ===== TABLET & DESKTOP VIEW ===== */
//         @media (min-width: 768px) {
//           /* Hide navigation menu bar */
//           .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
//             display: none !important;
//           }



//           /* Add space between logo and cart button */
//           .home .pix-logo, .home .pix-logo-scroll {
//             margin-right: 390px !important;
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
//       \`;
//       document.head.appendChild(style);

//       /* ===== Dynamic Logo Switching ===== */
//       function updateLogoVisibility() {
//         const header = document.querySelector('header');
//         if (!header) return;

//         const bgColor = window.getComputedStyle(header).backgroundColor;

//         if (bgColor === 'rgb(255, 255, 255)') {
//           // White background → Show scroll logo, hide default logo
//           document.querySelectorAll('.pix-logo').forEach(el => el.style.display = 'none');
//           document.querySelectorAll('.pix-logo-scroll').forEach(el => el.style.display = 'block');
//         } else {
//           // Non-white background → Show default logo, hide scroll logo
//           document.querySelectorAll('.pix-logo').forEach(el => el.style.display = 'block');
//           document.querySelectorAll('.pix-logo-scroll').forEach(el => el.style.display = 'none');
//         }
//       }

//       updateLogoVisibility();
//       window.addEventListener('scroll', updateLogoVisibility);
//       window.addEventListener('resize', updateLogoVisibility);
//     })();
//   ''');
// }


//   Future<void> _checkConnectivity() async {
//     final result = await Connectivity().checkConnectivity();
//     setState(() => _isConnected = result != ConnectivityResult.none);

//     if (_isConnected) {
//       _loadUrl();
//     }
//   }

//   void _listenToConnectivity() {
//     _connectivitySubscription = Connectivity().onConnectivityChanged.listen(
//       (result) {
//         final connected = result != ConnectivityResult.none;
//         setState(() => _isConnected = connected);

//         if (connected && (_hasError || !_isLoading)) {
//           _loadUrl();
//         }
//       },
//     );
//   }

//   void _loadUrl() {
//     _controller.loadRequest(Uri.parse(widget.url));
//   }

//   void _retry() {
//     setState(() {
//       _hasError = false;
//       _isLoading = true;
//     });
//     _checkConnectivity();
//   }

//   @override
//   void dispose() {
//     _connectivitySubscription?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!_isConnected) return NoInternetScreen(onRetry: _retry);
//     if (_hasError) return _buildErrorScreen();

//     return WillPopScope(
//       onWillPop: () async {
//         if (await _controller.canGoBack()) {
//           _controller.goBack();
//           return false;
//         }
//         return true;
//       },
//       child: Column(
//         children: [
//           if (widget.showAppBarBackButton && _canGoBack)
//             Container(
//               color: AppTheme.primaryColor,
//               child: SafeArea(
//                 child: Row(
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.arrow_back, color: Colors.white),
//                       onPressed: () async {
//                         if (await _controller.canGoBack()) {
//                           _controller.goBack();
//                           final canGoBack = await _controller.canGoBack();
//                           setState(() => _canGoBack = canGoBack);
//                         }
//                       },
//                     ),
//                     const Text(
//                       "Back",
//                       style: TextStyle(color: Colors.white, fontSize: 16),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           Expanded(
//             child: Stack(
//               children: [
//                 WebViewWidget(controller: _controller),
//                 if (_isLoading)
//                   Container(
//                     color: Colors.white,
//                     child: const Center(
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           CircularProgressIndicator(
//                             valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
//                           ),
//                           SizedBox(height: 16),
//                           Text(
//                             'Loading...',
//                             style: TextStyle(fontSize: 16, color: AppTheme.primaryColor),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildErrorScreen() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.error_outline, size: 80, color: AppTheme.errorColor),
//             const SizedBox(height: 24),
//             const Text(
//               'Failed to Load Page',
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.errorColor),
//             ),
//             const SizedBox(height: 12),
//             const Text(
//               'Something went wrong while loading the page. Please check your internet connection and try again.',
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 16, color: Colors.grey),
//             ),
//             const SizedBox(height: 32),
//             ElevatedButton.icon(
//               onPressed: _retry,
//               icon: const Icon(Icons.refresh),
//               label: const Text('Retry'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppTheme.primaryColor,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'dart:async';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';

import '../screens/no_internet_screen.dart';
import '../utils/app_theme.dart';

class WebViewTab extends StatefulWidget {
  final String url;
  final bool showAppBarBackButton;

  const WebViewTab({
    super.key,
    required this.url,
    this.showAppBarBackButton = false,
  });

  @override
  State<WebViewTab> createState() => _WebViewTabState();
}

class _WebViewTabState extends State<WebViewTab> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _hasError = false;
  bool _isConnected = true;
  bool _canGoBack = false;

  // Updated type to handle List<ConnectivityResult>
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
    _checkConnectivity();
    _listenToConnectivity();
  }

  void _initializeWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (progress == 100) {
              setState(() => _isLoading = false);
            }
          },
          onPageStarted: (_) {
            setState(() {
              _isLoading = true;
              _hasError = false;
            });
          },
          onPageFinished: (_) async {
            setState(() => _isLoading = false);
            _injectHideElements();

            final canGoBack = await _controller.canGoBack();
            setState(() => _canGoBack = canGoBack);
          },
          onWebResourceError: (_) {
            setState(() {
              _hasError = true;
              _isLoading = false;
            });
          },
          onNavigationRequest: (request) async {
            if (request.url.endsWith(".pdf")) {
              _downloadAndOpenPDF(request.url);
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      );
  }

  Future<void> _downloadAndOpenPDF(String url) async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final fileName = url.split('/').last;
      final filePath = '${dir.path}/$fileName';

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Downloading PDF...')),
      );

      final response = await Dio().download(url, filePath);

      if (response.statusCode == 200) {
        await OpenFile.open(filePath);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to download PDF')),
        );
      }
    } catch (e) {
      debugPrint("PDF Download Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error downloading PDF')),
      );
    }
  }

  void _injectHideElements() {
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
          @media (min-width: 768px) {
            /* Hide navigation menu bar */
            .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
              display: none !important;
            }

            /* Add space between logo and cart button */
            .home .pix-logo, .home .pix-logo-scroll {
              margin-right: 390px !important;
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

        /* ===== Dynamic Logo Switching ===== */
        function updateLogoVisibility() {
          const header = document.querySelector('header');
          if (!header) return;

          const bgColor = window.getComputedStyle(header).backgroundColor;

          if (bgColor === 'rgb(255, 255, 255)') {
            // White background → Show scroll logo, hide default logo
            document.querySelectorAll('.pix-logo').forEach(el => el.style.display = 'none');
            document.querySelectorAll('.pix-logo-scroll').forEach(el => el.style.display = 'block');
          } else {
            // Non-white background → Show default logo, hide scroll logo
            document.querySelectorAll('.pix-logo').forEach(el => el.style.display = 'block');
            document.querySelectorAll('.pix-logo-scroll').forEach(el => el.style.display = 'none');
          }
        }

        updateLogoVisibility();
        window.addEventListener('scroll', updateLogoVisibility);
        window.addEventListener('resize', updateLogoVisibility);
      })();
    ''');
  }

  Future<void> _checkConnectivity() async {
    final result = await Connectivity().checkConnectivity();
    setState(() => _isConnected = result != ConnectivityResult.none);

    if (_isConnected) {
      _loadUrl();
    }
  }

  void _listenToConnectivity() {
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen(
      (List<ConnectivityResult> results) {
        final connected = results.isNotEmpty && results.first != ConnectivityResult.none;
        setState(() => _isConnected = connected);

        if (connected && (_hasError || !_isLoading)) {
          _loadUrl();
        }
      },
    );
  }

  void _loadUrl() {
    _controller.loadRequest(Uri.parse(widget.url));
  }

  void _retry() {
    setState(() {
      _hasError = false;
      _isLoading = true;
    });
    _checkConnectivity();
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isConnected) return NoInternetScreen(onRetry: _retry);
    if (_hasError) return _buildErrorScreen();

    return WillPopScope(
      onWillPop: () async {
        if (await _controller.canGoBack()) {
          _controller.goBack();
          return false;
        }
        return true;
      },
      child: Column(
        children: [
          if (widget.showAppBarBackButton && _canGoBack)
            Container(
              color: AppTheme.primaryColor,
              child: SafeArea(
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () async {
                        if (await _controller.canGoBack()) {
                          _controller.goBack();
                          final canGoBack = await _controller.canGoBack();
                          setState(() => _canGoBack = canGoBack);
                        }
                      },
                    ),
                    const Text(
                      "Back",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          Expanded(
            child: Stack(
              children: [
                WebViewWidget(controller: _controller),
                if (_isLoading)
                  Container(
                    color: Colors.white,
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Loading...',
                            style: TextStyle(fontSize: 16, color: AppTheme.primaryColor),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorScreen() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 80, color: AppTheme.errorColor),
            const SizedBox(height: 24),
            const Text(
              'Failed to Load Page',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.errorColor),
            ),
            const SizedBox(height: 12),
            const Text(
              'Something went wrong while loading the page. Please check your internet connection and try again.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: _retry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
