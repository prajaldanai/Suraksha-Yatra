import 'package:material_ui/material_ui.dart';
import 'package:suraksha_yatra/bottom_pages/home_page.dart';
import 'package:suraksha_yatra/bottom_pages/journey_page.dart';
import 'package:suraksha_yatra/bottom_pages/my_reports_page.dart';
import 'package:suraksha_yatra/bottom_pages/profile_page.dart';
import 'package:suraksha_yatra/bottom_pages/report_page.dart';
import 'package:suraksha_yatra/colors/app_colors.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  // one page for each bottom navigation tab
  List<Widget> lstBottomScreen = [
    HomePage(),
    JourneyPage(),
    ReportPage(),
    MyReportsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.teal[700],
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "Suraksha Yatra",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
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
