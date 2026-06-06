import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomButton(label: "Primary Button", icon: Icons.home),

              SizedBox(height: 20),

              CustomButton(
                label: "Secondary Button",
                icon: Icons.favorite,
                buttonType: ButtonType.secondary,
              ),

              SizedBox(height: 20),

              CustomButton(
                label: "Disabled Button",
                icon: Icons.block,
                buttonType: ButtonType.disabled,
              ),

              SizedBox(height: 20),

              CustomButton(
                label: "Icon Right",
                icon: Icons.arrow_forward,
                iconPosition: IconPosition.right,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

enum ButtonType { primary, secondary, disabled }

enum IconPosition { left, right }

class CustomButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final IconPosition iconPosition;
  final ButtonType buttonType;

  const CustomButton({
    super.key,
    required this.label,
    required this.icon,
    this.iconPosition = IconPosition.left,
    this.buttonType = ButtonType.primary,
  });

  Color getButtonColor() {
    switch (buttonType) {
      case ButtonType.primary:
        return Colors.blue;

      case ButtonType.secondary:
        return Colors.green;

      case ButtonType.disabled:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: getButtonColor(),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (iconPosition == IconPosition.left) ...[
            Icon(icon, color: Colors.white),
            SizedBox(width: 10),
          ],

          Text(label, style: TextStyle(color: Colors.white, fontSize: 16)),

          if (iconPosition == IconPosition.right) ...[
            SizedBox(width: 10),
            Icon(icon, color: Colors.white),
          ],
        ],
      ),
    );
  }
}
