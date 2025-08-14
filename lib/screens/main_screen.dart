// import 'package:flutter/material.dart';
// import '../widgets/custom_drawer.dart';
// import '../widgets/webview_tab.dart';
// import 'contact_screen.dart';
// import '../utils/app_theme.dart';

// class MainScreen extends StatefulWidget {
//   const MainScreen({super.key});

//   @override
//   State<MainScreen> createState() => _MainScreenState();
// }

// class _MainScreenState extends State<MainScreen> {
//   int _currentIndex = 0;
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

//   final List<Map<String, dynamic>> _tabs = [
//     {
//       'title': 'Home',
//       'icon': Icons.home,
//       'url': 'https://rheumatology.org.lk',
//     },
//     {
//       'title': 'Events',
//       'icon': Icons.event,
//       'url': 'https://rheumatology.org.lk/gallery',
//     },
//     {
//       'title': 'Research',
//       'icon': Icons.science,
//       'url': 'https://rheumatology.org.lk/research',
//     },
//     {
//       'title': 'Patients',
//       'icon': Icons.people,
//       'url': 'https://rheumatology.org.lk/all-information-for-patients',
//     },
//     {
//       'title': 'Contact',
//       'icon': Icons.contact_phone,
//       'isNative': true,
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       key: _scaffoldKey,
//       appBar: AppBar(
//         // title: Text(_tabs[_currentIndex]['title']),
//         title: Text(
//   _tabs[_currentIndex]['title'] == 'Home' || _tabs[_currentIndex]['title'] == 'CSRRSL'
//       ? 'CSRRSL'
//       : _tabs[_currentIndex]['title'],
// ),

//         leading: IconButton(
//           icon: const Icon(Icons.menu),
//           onPressed: () => _scaffoldKey.currentState?.openDrawer(),
//         ),
//         // actions: [
//         //   if (_currentIndex < 4) // Only show refresh for webview tabs
//         //     IconButton(
//         //       icon: const Icon(Icons.refresh),
//         //       onPressed: () {
//         //         // This will be handled by the WebViewTab widget
//         //         setState(() {});
//         //       },
//         //     ),
//         // ],
//       ),
//       drawer: const CustomDrawer(),
//       body: IndexedStack(
//         index: _currentIndex,
//         children: [
//           // Home Tab
//           WebViewTab(
//             url: _tabs[0]['url']!,
//             key: const ValueKey('home'),
//           ),
//           // Events Tab
//           WebViewTab(
//             url: _tabs[1]['url']!,
//             key: const ValueKey('events'),
//           ),
//           // Research Tab
//           WebViewTab(
//             url: _tabs[2]['url']!,
//             key: const ValueKey('research'),
//           ),
//           // Patients Tab
//           WebViewTab(
//             url: _tabs[3]['url']!,
//             key: const ValueKey('patients'),
//           ),
//           // Contact Tab (Native)
//           const ContactScreen(),
//         ],
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: (index) {
//           setState(() {
//             _currentIndex = index;
//           });
//         },
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: AppTheme.primaryColor,
//         unselectedItemColor: Colors.grey,
//         items: _tabs.map((tab) {
//           return BottomNavigationBarItem(
//             icon: Icon(tab['icon']),
//             label: tab['title'],
//           );
//         }).toList(),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/webview_tab.dart';
import 'contact_screen.dart';
import '../utils/app_theme.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Map<String, dynamic>> _tabs = [
    {
      'title': 'Home',
      'icon': Icons.home,
      'url': 'https://rheumatology.org.lk',
    },
    {
      'title': 'Events',
      'icon': Icons.event,
      'url': 'https://rheumatology.org.lk/gallery',
    },
    {
      'title': 'Research',
      'icon': Icons.science,
      'url': 'https://rheumatology.org.lk/research',
    },
    {
      'title': 'Patients',
      'icon': Icons.people,
      'url': 'https://rheumatology.org.lk/all-information-for-patients',
    },
    {
      'title': 'Contact',
      'icon': Icons.contact_phone,
      'isNative': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text(
          _tabs[_currentIndex]['title'] == 'Home' || _tabs[_currentIndex]['title'] == 'CSRRSL'
              ? 'CSRRSL'
              : _tabs[_currentIndex]['title'],
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
      ),
      drawer: const CustomDrawer(),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          WebViewTab(
            url: _tabs[0]['url']!,
            key: const ValueKey('home'),
          ),
          WebViewTab(
            url: _tabs[1]['url']!,
            key: const ValueKey('events'),
            showAppBarBackButton: true,
          ),
          WebViewTab(
            url: _tabs[2]['url']!,
            key: const ValueKey('research'),
          ),
          WebViewTab(
            url: _tabs[3]['url']!,
            key: const ValueKey('patients'),
            showAppBarBackButton: true, // ✅ show back button for Patients tab
          ),
          const ContactScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: Colors.grey,
        items: _tabs.map((tab) {
          return BottomNavigationBarItem(
            icon: Icon(tab['icon']),
            label: tab['title'],
          );
        }).toList(),
      ),
    );
  }
}
