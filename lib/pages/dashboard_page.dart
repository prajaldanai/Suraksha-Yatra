import 'package:material_ui/material_ui.dart';
import 'package:suraksha_yatra/bottom_pages/home_page.dart';
import 'package:suraksha_yatra/bottom_pages/journey_page.dart';
import 'package:suraksha_yatra/bottom_pages/my_reports_page.dart';
import 'package:suraksha_yatra/bottom_pages/profile_page.dart';
import 'package:suraksha_yatra/bottom_pages/report_page.dart';
import 'package:suraksha_yatra/colors/app_colors.dart';
import 'package:suraksha_yatra/pages/notification_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // one page for each bottom navigation tab
    List<Widget> lstBottomScreen = [
      HomePage(
        onReportPressed: () {
          setState(() {
            _selectedIndex = 2; // Report tab
          });
        },
      ),
      JourneyPage(),
      ReportPage(),
      MyReportsPage(),
      ProfilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        // thin line below the header
        shape: Border(bottom: BorderSide(color: AppColors.inputBorder)),
        leading: IconButton(
          icon: Icon(Icons.chevron_left, size: 32),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text("Suraksha Yatra"),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none, color: AppColors.primary),
            tooltip: "Notifications",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NotificationPage()),
              );
            },
          ),
        ],
      ),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primaryDark,
        unselectedItemColor: AppColors.textSecondary,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        selectedLabelStyle: TextStyle(fontFamily: 'Open Sans Bold'),
        unselectedLabelStyle: TextStyle(fontFamily: 'Open Sans Regular'),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.my_location), label: "Map"),
          BottomNavigationBarItem(
            icon: Icon(Icons.north_east),
            label: "Journey",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Report"),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: "My Reports"),
          BottomNavigationBarItem(
            icon: Icon(Icons.radio_button_checked),
            label: "Profile",
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
