import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF120C12), // Dark background
      appBar: AppBar(
        backgroundColor: const Color(0xFF120C12),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "МЭДЭГДЭЛ",
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // Notifications list
            _notificationTile("Эрх сунгах", "2025-11-20"),
            const SizedBox(height: 12),

            _notificationTile("Эрх сунгах", "2025-09-20"),
            const SizedBox(height: 12),

            _notificationTile("Эрх сунгах", "2025-08-20"),
          ],
        ),
      ),
    );
  }

  // --- Reusable Component ---
  Widget _notificationTile(String title, String date) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF3A3A3A),  // Dark grey card color
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Yellow icon
          Icon(Icons.access_time, color: Colors.amber[300], size: 20),

          const SizedBox(width: 12),

          // Title + date
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                date,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 12,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
