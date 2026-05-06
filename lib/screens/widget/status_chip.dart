import 'package:flutter/material.dart';

class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({
    super.key,
    required this.status,
  });

  Color get bgColor {
    switch (status.toLowerCase()) {
      case "pending":
        return Colors.yellow.shade100;
        case "cancelled":
        return Colors.red.shade100;
      case "confirmed":
        return Colors.green.shade100;
      case "completed":
        return Colors.grey.shade300;
        case "contacted":
        return Colors.blue.shade100;
      default:
        return Colors.blue.shade100;
    }
  }

  Color get textColor {
    switch (status.toLowerCase()) {
      case "pending":
        return Color(0xFF956426);
        case "Cancelled":
        return Colors.red;
      case "confirmed":
        return Colors.green;
      case "completed":
        return Colors.black54;
        case "Contacted":
        return Colors.blue;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
          fontSize: 10,
        ),
      ),
    );
  }
}