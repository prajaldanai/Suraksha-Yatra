import 'package:material_ui/material_ui.dart';

class MyDotWidget extends StatelessWidget {
  const MyDotWidget({
    super.key,
    required this.isActive,
  });

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.teal[700] : Colors.grey,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
