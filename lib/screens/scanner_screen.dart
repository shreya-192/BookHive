import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // camera background
      appBar: AppBar(
        title: const Text(
          'Scan Book',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.black,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          // Simulated camera feed background
          Center(
            child: Icon(
              Icons.camera_alt,
              size: 150,
              color: Colors.white.withAlpha(50),
            ),
          ),
          // Viewfinder box
          Center(
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.secondary, width: 4),
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          ),
          // Instructions text
          Positioned(
            bottom: 80,
            left: 0,
            right: 0,
            child: Text(
              'Align the QR code or barcode\nwithin the frame to scan',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withAlpha(200),
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ),
          // Interactive controls
          Positioned(
            bottom: 150,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildControlButton(Icons.flash_off, 'Flash'),
                const SizedBox(width: 48),
                _buildControlButton(Icons.photo_library, 'Gallery'),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildControlButton(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(50),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}
