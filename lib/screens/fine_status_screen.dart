import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class FineStatusScreen extends StatelessWidget {
  const FineStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Fine Status',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontWeight: FontWeight.bold,
            color: AppColors.primaryContainer,
          ),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primaryContainer),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Total Outstanding Fine Card
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.errorContainer, AppColors.surfaceContainerLowest],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, 10))
                ],
              ),
              child: const Column(
                children: [
                  Text(
                    'OUTSTANDING FINE',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2.0,
                      color: Color(0xFF93000A), // on-error-container
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    '₹50.00',
                    style: TextStyle(
                      fontFamily: 'Noto Serif',
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: AppColors.error,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            
            // Pay Now Button
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Payment gateway coming soon!')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryContainer,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('PAY FINE NOW', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 48),

            const Text(
              'Fine History',
              style: TextStyle(
                fontFamily: 'Noto Serif',
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryContainer,
              ),
            ),
            const SizedBox(height: 24),
            _buildFineItem('Late return - Oct 2023', '₹0.00', false),
            const SizedBox(height: 12),
            _buildFineItem('Late return - Aug 2023', '₹50.00', true),
            const SizedBox(height: 12),
            _buildFineItem('Lost card - Jan 2023', '₹100.00', true),
          ],
        ),
      ),
    );
  }

  Widget _buildFineItem(String label, String amount, bool paid) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(paid ? Icons.check_circle : Icons.warning, color: paid ? AppColors.secondary : AppColors.error),
              const SizedBox(width: 16),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: AppColors.primaryContainer,
                ),
              ),
              if (paid)
                const Text(
                  'Paid',
                  style: TextStyle(fontSize: 12, color: AppColors.secondary, fontWeight: FontWeight.bold),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
