import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum StatusType {
  waiting,
  ongoing,
  shipped,
  delivered,
  done,
  booked,
}

class StatusBadge extends StatelessWidget {
  final StatusType status;
  final String? customText;

  const StatusBadge({
    Key? key,
    required this.status,
    this.customText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final config = _getStatusConfig();
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: config['color'].withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: config['color'],
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            customText ?? config['text'],
            style: TextStyle(
              color: config['color'],
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _getStatusConfig() {
    switch (status) {
      case StatusType.waiting:
        return {
          'color': AppColors.statusWaiting,
          'text': 'Waiting for Payment',
        };
      case StatusType.ongoing:
        return {
          'color': AppColors.statusOngoing,
          'text': 'Ongoing',
        };
      case StatusType.shipped:
        return {
          'color': AppColors.statusShipped,
          'text': 'Shipped',
        };
      case StatusType.delivered:
        return {
          'color': AppColors.statusDelivered,
          'text': 'Delivered',
        };
      case StatusType.done:
        return {
          'color': AppColors.statusDone,
          'text': 'Done',
        };
      case StatusType.booked:
        return {
          'color': AppColors.statusBooked,
          'text': 'Already Booked',
        };
    }
  }
}
