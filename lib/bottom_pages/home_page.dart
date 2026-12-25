import 'package:material_ui/material_ui.dart';
import 'package:suraksha_yatra/colors/app_colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedFilter = "All incidents";

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.mapBackground,
      child: SafeArea(
        // scrolling prevents overflow when the keyboard is open
        child: SingleChildScrollView(
          padding: EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // search bar
              TextFormField(
                style: TextStyle(fontSize: 13, color: AppColors.textPrimary),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: "Search roads or places",
                  hintStyle: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: AppColors.textSecondary,
                  ),
                  filled: true,
                  fillColor: AppColors.surface,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide(color: AppColors.inputBorder),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide(color: AppColors.primary),
                  ),
                ),
              ),

              SizedBox(height: 4),

              // incident filters, Wrap moves a button down on narrow screens
              Wrap(
                spacing: 6,
                children: [
                  TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: selectedFilter == "All incidents"
                          ? AppColors.selectedNavBackground
                          : AppColors.inputBorder,
                      foregroundColor: selectedFilter == "All incidents"
                          ? AppColors.primaryDark
                          : AppColors.textSecondary,
                      textStyle: TextStyle(
                        fontFamily: 'Open Sans Bold',
                        fontSize: 10,
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        selectedFilter = "All incidents";
                      });
                    },
                    child: Text("All incidents"),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: selectedFilter == "Landslides"
                          ? AppColors.selectedNavBackground
                          : AppColors.inputBorder,
                      foregroundColor: selectedFilter == "Landslides"
                          ? AppColors.primaryDark
                          : AppColors.textSecondary,
                      textStyle: TextStyle(
                        fontFamily: 'Open Sans Bold',
                        fontSize: 10,
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        selectedFilter = "Landslides";
                      });
                    },
                    child: Text("Landslides"),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors.inputBorder,
                      foregroundColor: AppColors.textSecondary,
                      textStyle: TextStyle(
                        fontFamily: 'Open Sans Bold',
                        fontSize: 10,
                      ),
                    ),
                    onPressed: () {},
                    child: Text("Filters"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
