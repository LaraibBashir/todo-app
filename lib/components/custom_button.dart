import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final void Function()? onButtonTap;
  final IconData? buttonIcon;
  final bool isDelete;

  const CustomButton({
    super.key,
    required this.label,
    required this.onButtonTap,
    this.buttonIcon,
    this.isDelete = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: label.isEmpty ? 50 : 120,
      decoration: BoxDecoration(
        color: isDelete ? Colors.red : Colors.purple,
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onButtonTap,
        borderRadius: BorderRadius.circular(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (buttonIcon != null)
              Icon(
                buttonIcon,
                color: Colors.white,
                size: 20,
              ),

            label.isNotEmpty
                ? const SizedBox(width: 5)
                : const SizedBox(),

            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}