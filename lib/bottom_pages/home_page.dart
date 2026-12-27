import 'package:material_ui/material_ui.dart';
import 'package:suraksha_yatra/colors/app_colors.dart';
 import 'package:suraksha_yatra/models/incident_model.dart';
import 'package:suraksha_yatra/widgets/my_button_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onReportPressed});

  // tells the dashboard to open the Report tab
  final VoidCallback onReportPressed;

  @override
  Widget build(BuildContext context) {
    // dummy data, not real road conditions
    final List<IncidentModel> lstIncidents = [
      IncidentModel(
        title: "Landslide near Mugling",
        type: "Landslide",
        location: "Mugling",
        description: "Sample: soil and rocks are covering one lane.",
        status: "Active",
        verification: "Verified",
      ),
      IncidentModel(
        title: "Road obstruction at Kurintar",
        type: "Road obstruction",
        location: "Kurintar",
        description: "Sample: a fallen tree is slowing traffic.",
        status: "Reported",
        verification: "Unverified",
      ),
      IncidentModel(
        title: "Road blockage on Prithvi Highway",
        type: "Road blockage",
        location: "Prithvi Highway",
        description: "Sample: an earlier blockage has been cleared.",
        status: "Resolved",
        verification: "Verified",
      ),
    ];

    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          "Road incidents",
          style: TextStyle(
            fontFamily: 'Open Sans Bold',
            fontSize: 22,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          "Sample road reports",
          style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
        ),

        SizedBox(height: 16),

        // one card for each incident
        for (final incident in lstIncidents)
          Card(
            color: AppColors.surface,
            child: ListTile(
              leading: Icon(Icons.warning_amber, color: AppColors.primary),
              title: Text(
                incident.title,
                style: TextStyle(
                  fontFamily: 'Open Sans Bold',
                  fontSize: 14,
                  color: AppColors.textPrimary,
                ),
              ),
              subtitle: Text(
                "${incident.location}\nStatus: ${incident.status}",
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
            ),
          ),

        SizedBox(height: 16),

        MyButtonWidget(text: "+ Report incident", onPressed: onReportPressed),
      ],
    );
  }
}
