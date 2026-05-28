import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'book_details_screen.dart';

class MyBooksScreen extends StatelessWidget {
  const MyBooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'My Books',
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('CURRENTLY READING'),
            const SizedBox(height: 16),
            _buildBookItem(
              context,
              'The Archeology of Mind',
              'By Jaak Panksepp',
              'https://lh3.googleusercontent.com/aida-public/AB6AXuDOetUFEsvnZqongX1PPQ0NDBToBBVWmFJ5T59jil-5xWI6dCV1wp3xKFxKZx1Iy35oUHNWCyUR474gYrLiZIBLcnvPXJ45zVl4jFMEdWhiAaMK_DDeGdtRs6NQ-qiUSlxaY9cZxwdgHDowql3ngUgWb5xCn628SGeHESGQYg50uJpxp0Vax2akKs89JR3GIAm-nbrlDBOyb-T0XdKYU4UYpSNX6TlrahBon4iA46-sP3YP8rhqnddJjfpXaCAr57L6l-4eYh0HgA0',
              'Due in 4 days',
              false,
            ),
            const SizedBox(height: 16),
            _buildBookItem(
              context,
              'Quantum Man',
              'By Lawrence M. Krauss',
              'https://lh3.googleusercontent.com/aida-public/AB6AXuD8Xql1cwwmtnMEFuoiKV_4qTGC8XSgsnK_EFEcKai5aLUckPSfw2WqkRgcqxbWY3XVz5PzLOuyTSM0DlCJhRSKMYygOzE5y2PKfgIh9X_cBfjrHt6upwYyyC_bM4RLctt2rmQijXCgohPVh2HxbUbjo_z65KDbkQdRk_gCEZ3x4UG7Zvi0ZORS4lR2bBhr3SyoWxH5Io05IUwPKTL5Bxrbh2H1erne3FZAit2WtwJjM2UiCU7Jrh6ZE6iHPaEGo8CIi-pM3aGQe0I',
              'Overdue by 2 days',
              true,
            ),
            const SizedBox(height: 32),
            _buildSectionHeader('RESERVED BOOKS'),
            const SizedBox(height: 16),
            _buildReservedItem('Thinking, Fast and Slow', 'Position: #2 in Queue'),
            const SizedBox(height: 12),
            _buildReservedItem('Design of Everyday Things', 'Ready for Collection', isReady: true),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: AppColors.onSurfaceVariant,
        letterSpacing: 1.5,
      ),
    );
  }

  Widget _buildBookItem(BuildContext context, String title, String author, String image, String status, bool isOverdue) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const BookDetailsScreen()));
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 90,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(image: NetworkImage(image), fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontFamily: 'Noto Serif', fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    author,
                    style: const TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: isOverdue ? AppColors.errorContainer : const Color(0xFFA3ECF0),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      status.toUpperCase(),
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: isOverdue ? const Color(0xFF93000A) : const Color(0xFF1B6D71),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReservedItem(String title, String status, {bool isReady = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outline.withAlpha(25)),
      ),
      child: Row(
        children: [
          Icon(isReady ? Icons.check_circle : Icons.bookmark, color: isReady ? AppColors.secondary : AppColors.tertiaryFixedDim),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              Text(
                status,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isReady ? FontWeight.bold : FontWeight.normal,
                  color: isReady ? AppColors.secondary : AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
