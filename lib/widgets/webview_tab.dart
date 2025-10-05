import 'dart:async';
import 'dart:io';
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
  bool _isRetrying = false;
  bool _isPdfDownloading = false;
  String _errorMessage = '';
  Timer? _loadingTimeout;
  
  // Connectivity subscription
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  
  // Dio instance with timeout configuration
  late final Dio _dio;

  @override
  void initState() {
    super.initState();
    _initializeDio();
    _initializeWebView();
    _checkInitialConnectivity();
  }

  void _initializeDio() {
    _dio = Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
    ));
  }

  void _initializeWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setUserAgent('Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.120 Mobile Safari/537.36')
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            // Update progress but don't immediately hide loading
            if (progress == 100) {
              _handlePageLoadComplete();
            }
          },
          onPageStarted: (url) {
            _handlePageStarted();
          },
          onPageFinished: (url) {
            _handlePageFinished();
          },
          onWebResourceError: (error) {
            _handleWebResourceError(error);
          },
          onNavigationRequest: (request) {
            return _handleNavigationRequest(request);
          },
        ),
      );
  }

  void _handlePageStarted() {
    _cancelLoadingTimeout();
    if (mounted) {
      setState(() {
        _isLoading = true;
        _hasError = false;
        _errorMessage = '';
      });
      
      // Set a timeout for page loading
      _loadingTimeout = Timer(const Duration(seconds: 30), () {
        if (mounted && _isLoading) {
          _handleLoadingTimeout();
        }
      });
    }
  }

  void _handlePageLoadComplete() {
    _cancelLoadingTimeout();
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  void _handlePageFinished() async {
    _cancelLoadingTimeout();
    
    if (mounted) {
      setState(() => _isLoading = false);
      
      // Inject CSS with error handling
      try {
        await _injectHideElements();
      } catch (e) {
        debugPrint('Error injecting CSS: $e');
      }
      
      // Update back button state
      try {
        final canGoBack = await _controller.canGoBack();
        if (mounted) {
          setState(() => _canGoBack = canGoBack);
        }
      } catch (e) {
        debugPrint('Error checking back button state: $e');
      }
    }
  }

  void _handleWebResourceError(WebResourceError error) {
    _cancelLoadingTimeout();
    if (mounted) {
      setState(() {
        _hasError = true;
        _isLoading = false;
        _errorMessage = _getErrorMessage(error);
      });
    }
  }

  void _handleLoadingTimeout() {
    _cancelLoadingTimeout();
    if (mounted) {
      setState(() {
        _hasError = true;
        _isLoading = false;
        _errorMessage = 'The page is taking too long to load. Please check your connection and try again.';
      });
    }
  }

  void _cancelLoadingTimeout() {
    _loadingTimeout?.cancel();
    _loadingTimeout = null;
  }

  String _getErrorMessage(WebResourceError error) {
    switch (error.errorType) {
      case WebResourceErrorType.hostLookup:
        return 'Unable to connect to the server. Please check your internet connection.';
      case WebResourceErrorType.timeout:
        return 'The request timed out. Please try again.';
      case WebResourceErrorType.connect:
        return 'Failed to connect to the server. Please check your connection.';
      case WebResourceErrorType.fileNotFound:
        return 'The requested page could not be found.';
      default:
        return error.description.isNotEmpty 
            ? error.description 
            : 'Something went wrong while loading the page. Please try again.';
    }
  }

  Future<NavigationDecision> _handleNavigationRequest(NavigationRequest request) async {
    if (request.url.toLowerCase().endsWith(".pdf")) {
      _downloadAndOpenPDF(request.url);
      return NavigationDecision.prevent;
    }
    return NavigationDecision.navigate;
  }

  Future<void> _downloadAndOpenPDF(String url) async {
    if (_isPdfDownloading) return; // Prevent multiple downloads
    
    setState(() => _isPdfDownloading = true);
    
    try {
      final dir = await getApplicationDocumentsDirectory();
      final fileName = url.split('/').last.split('?').first; // Remove query parameters
      final sanitizedFileName = fileName.replaceAll(RegExp(r'[<>:"/\\|?*]'), '_');
      final filePath = '${dir.path}/$sanitizedFileName';

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
                SizedBox(width: 12),
                Text('Downloading PDF...'),
              ],
            ),
            duration: const Duration(seconds: 30),
          ),
        );
      }

      final response = await _dio.download(
        url, 
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            final progress = (received / total * 100).toStringAsFixed(0);
            debugPrint('Download progress: $progress%');
          }
        },
      );

      if (mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
      }

      if (response.statusCode == 200) {
        final result = await OpenFile.open(filePath);
        if (result.type != ResultType.done && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not open PDF file'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          message: 'Failed to download: ${response.statusCode}',
        );
      }
    } catch (e) {
      debugPrint("PDF Download Error: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error downloading PDF: ${_getDownloadErrorMessage(e)}'),
            backgroundColor: Colors.red,
            action: SnackBarAction(
              label: 'Retry',
              textColor: Colors.white,
              onPressed: () => _downloadAndOpenPDF(url),
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isPdfDownloading = false);
      }
    }
  }

  String _getDownloadErrorMessage(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return 'Download timed out';
        case DioExceptionType.connectionError:
          return 'Connection failed';
        case DioExceptionType.badResponse:
          return 'Server error (${error.response?.statusCode})';
        default:
          return 'Download failed';
      }
    }
    return 'Unknown error occurred';
  }

  Future<void> _injectHideElements() async {
    const jsCode = '''
      (function() {
        try {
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
              .pix-menu-element.collapse.navbar-collapse.align-self-stretch.pix-primary-nav-line.justify-content-center {
                display: none !important;
              }
              .home .pix-logo, .home .pix-logo-scroll {
                margin-right: 390px !important;
              }
              .pix-logo, .pix-logo-scroll {
                margin-right: 270px !important;
              }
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
            try {
              const header = document.querySelector('header');
              if (!header) return;

              const bgColor = window.getComputedStyle(header).backgroundColor;

              if (bgColor === 'rgb(255, 255, 255)') {
                document.querySelectorAll('.pix-logo').forEach(el => el.style.display = 'none');
                document.querySelectorAll('.pix-logo-scroll').forEach(el => el.style.display = 'block');
              } else {
                document.querySelectorAll('.pix-logo').forEach(el => el.style.display = 'block');
                document.querySelectorAll('.pix-logo-scroll').forEach(el => el.style.display = 'none');
              }
            } catch (e) {
              console.error('Error updating logo visibility:', e);
            }
          }

          updateLogoVisibility();
          window.addEventListener('scroll', updateLogoVisibility);
          window.addEventListener('resize', updateLogoVisibility);
        } catch (e) {
          console.error('Error injecting styles:', e);
        }
      })();
    ''';

    await _controller.runJavaScript(jsCode);
  }

  Future<void> _checkInitialConnectivity() async {
    try {
      final result = await Connectivity().checkConnectivity();
      final connected = result.isNotEmpty && result.first != ConnectivityResult.none;
      
      if (mounted) {
        setState(() => _isConnected = connected);
        
        if (connected) {
          _loadUrl();
        }
      }
      
      _listenToConnectivity();
    } catch (e) {
      debugPrint('Error checking connectivity: $e');
      if (mounted) {
        setState(() => _isConnected = false);
      }
    }
  }

  void _listenToConnectivity() {
    _connectivitySubscription?.cancel();
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen(
      (List<ConnectivityResult> results) {
        if (!mounted) return;
        
        final connected = results.isNotEmpty && results.first != ConnectivityResult.none;
        
        setState(() => _isConnected = connected);

        if (connected && (_hasError || !_isLoading)) {
          // Add a small delay to ensure connection is stable
          Future.delayed(const Duration(milliseconds: 500), () {
            if (mounted && _isConnected) {
              _loadUrl();
            }
          });
        }
      },
      onError: (error) {
        debugPrint('Connectivity subscription error: $error');
      },
    );
  }

  void _loadUrl() {
    if (!mounted || !_isConnected) return;
    
    try {
      _controller.loadRequest(Uri.parse(widget.url));
    } catch (e) {
      debugPrint('Error loading URL: $e');
      if (mounted) {
        setState(() {
          _hasError = true;
          _isLoading = false;
          _errorMessage = 'Invalid URL format';
        });
      }
    }
  }

  Future<void> _retry() async {
    if (_isRetrying) return; // Prevent multiple retry attempts
    
    setState(() {
      _isRetrying = true;
      _hasError = false;
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      // Check connectivity first
      await _checkInitialConnectivity();
      
      // Add a small delay to show loading state
      await Future.delayed(const Duration(milliseconds: 300));
      
      if (_isConnected) {
        _loadUrl();
      }
    } catch (e) {
      debugPrint('Error during retry: $e');
      if (mounted) {
        setState(() {
          _hasError = true;
          _isLoading = false;
          _errorMessage = 'Retry failed. Please try again.';
        });
      }
    } finally {
      if (mounted) {
        setState(() => _isRetrying = false);
      }
    }
  }

  Future<void> _handleBackButton() async {
    if (await _controller.canGoBack()) {
      await _controller.goBack();
      
      // Update the back button state after navigation
      final canGoBack = await _controller.canGoBack();
      if (mounted) {
        setState(() => _canGoBack = canGoBack);
      }
    }
  }

  @override
  void dispose() {
    _cancelLoadingTimeout();
    _connectivitySubscription?.cancel();
    _dio.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isConnected) {
      return NoInternetScreen(onRetry: _retry);
    }
    
    if (_hasError) {
      return _buildErrorScreen();
    }

    return WillPopScope(
      onWillPop: () async {
        try {
          if (await _controller.canGoBack()) {
            _controller.goBack();
            return false;
          }
        } catch (e) {
          debugPrint('Error handling back button: $e');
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
                      onPressed: _handleBackButton,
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
            const Icon(
              Icons.error_outline, 
              size: 80, 
              color: AppTheme.errorColor,
            ),
            const SizedBox(height: 24),
            const Text(
              'Failed to Load Page',
              style: TextStyle(
                fontSize: 24, 
                fontWeight: FontWeight.bold, 
                color: AppTheme.errorColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _errorMessage.isNotEmpty 
                  ? _errorMessage 
                  : 'Something went wrong while loading the page. Please check your internet connection and try again.',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: _isRetrying ? null : _retry,
              icon: _isRetrying 
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Icon(Icons.refresh),
              label: Text(_isRetrying ? 'Retrying...' : 'Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                disabledBackgroundColor: AppTheme.primaryColor.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}