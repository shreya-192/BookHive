import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/issue_book_dialog.dart';
import 'student_dashboard_screen.dart';

class BookDetailsScreen extends StatelessWidget {
  const BookDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              bool isDesktop = constraints.maxWidth > 800;
              if (isDesktop) {
                return Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 5, child: _buildImageSection()),
                        const SizedBox(width: 48),
                        Expanded(flex: 7, child: _buildContentSection(context)),
                      ],
                    ),
                    const SizedBox(height: 64),
                    _buildRelatedCurations(),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildImageSection(),
                    const SizedBox(height: 32),
                    _buildContentSection(context),
                    const SizedBox(height: 48),
                    _buildRelatedCurations(),
                  ],
                );
              }
            },
          ),
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.primaryContainer),
          style: IconButton.styleFrom(backgroundColor: AppColors.surfaceContainerLow),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      title: Text(
        'Digital Curator',
        style: TextStyle(
          fontFamily: 'Noto Serif',
          fontWeight: FontWeight.bold,
          color: AppColors.primaryContainer,
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(Icons.bookmark_outline, color: AppColors.primaryContainer),
          style: IconButton.styleFrom(backgroundColor: AppColors.surfaceContainerLow),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(Icons.share_outlined, color: AppColors.primaryContainer),
          style: IconButton.styleFrom(backgroundColor: AppColors.surfaceContainerLow),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildImageSection() {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomRight,
        children: [
          Container(
            width: 300,
            height: 400,
            decoration: BoxDecoration(
              color: AppColors.primary.withAlpha(12),
              borderRadius: BorderRadius.circular(16),
            ),
            transform: Matrix4.translationValues(16, 16, 0),
          ),
          Container(
            width: 300,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(color: Colors.black26, blurRadius: 30, offset: Offset(12, 12)),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuAzXeVk_zE-0dS2R3ATRuhdMH2sSohtGdONQWA_EA1BJUP3xS8OwGhzWu-Z1j3ufH-Tp4U4DBo6wWUOzw1oo4Y0PHrsFHlGJNIkAwcfhF9JiqL22jb8pcM4f-IWYoR1xh2FV52k28coG3PzIOWe4am9ddtvK1YYmIbtvtd8gB8JEFZyq7Y0USTN3W31b_4H9-_6uw-jfA0YK9zogAvF7OrJYKYQaOluuY0dLc4-2TTJaolANlT9bODgTZA8vMmpLmQTmo-NniOZ0Ic',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            bottom: -16,
            right: -16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.tertiaryFixedDim,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4)),
                ],
              ),
              child: const Text(
                'EDITION IV',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: Color(0xFF261900),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('SCIENCE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.secondary, letterSpacing: 1.2)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text('/', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.outlineVariant)),
            ),
            Text('COMPUTING', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.secondary, letterSpacing: 1.2)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text('/', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.outlineVariant)),
            ),
            Text('ALGORITHMS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.secondary, letterSpacing: 1.2)),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'The Art of Computer Programming',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontWeight: FontWeight.bold,
            fontSize: 40,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'by Donald Knuth',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontStyle: FontStyle.italic,
            fontSize: 20,
            color: AppColors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFA3ECF0),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                '3 COPIES AVAILABLE',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B6D71),
                  letterSpacing: 1.0,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'HARDCOVER',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.onSurfaceVariant,
                  letterSpacing: 1.0,
                ),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star, color: AppColors.tertiaryFixedDim, size: 20),
                Icon(Icons.star, color: AppColors.tertiaryFixedDim, size: 20),
                Icon(Icons.star, color: AppColors.tertiaryFixedDim, size: 20),
                Icon(Icons.star, color: AppColors.tertiaryFixedDim, size: 20),
                Icon(Icons.star_half, color: AppColors.tertiaryFixedDim, size: 20),
                const SizedBox(width: 8),
                Text(
                  '4.9 (1.2k Reviews)',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.onSurfaceVariant.withAlpha(200),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 32),
        _buildBentoInfoGrid(),
        const SizedBox(height: 32),
        const Text(
          'Description',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 8),
        Divider(color: AppColors.surfaceContainerLow, thickness: 2),
        const SizedBox(height: 8),
        Text(
          'The Art of Computer Programming (TAOCP) is a comprehensive monograph written by Donald Knuth that covers many kinds of programming algorithms and their analysis. Knuth began the project in 1962 and intended it to be a single book with twelve chapters. It has since become a seminal work in the field of computer science, often referred to as the "Bible" of algorithms. Bill Gates has famously said, "If you think you\'re a really good programmer... read Art of Computer Programming; you should definitely send me a résumé if you can read the whole thing."',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.onSurfaceVariant,
            height: 1.6,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      final result = await showDialog<bool>(
                        context: context,
                        builder: (context) => const IssueBookDialog(
                          title: 'The Art of Computer Programming',
                          author: 'Donald Knuth',
                          imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAzXeVk_zE-0dS2R3ATRuhdMH2sSohtGdONQWA_EA1BJUP3xS8OwGhzWu-Z1j3ufH-Tp4U4DBo6wWUOzw1oo4Y0PHrsFHlGJNIkAwcfhF9JiqL22jb8pcM4f-IWYoR1xh2FV52k28coG3PzIOWe4am9ddtvK1YYmIbtvtd8gB8JEFZyq7Y0USTN3W31b_4H9-_6uw-jfA0YK9zogAvF7OrJYKYQaOluuY0dLc4-2TTJaolANlT9bODgTZA8vMmpLmQTmo-NniOZ0Ic',
                        ),
                      );

                      if (result == true && context.mounted) {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const StudentDashboardScreen()),
                          (route) => false,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 4,
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.outbound),
                        SizedBox(width: 8),
                        Text('Issue This Volume', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.primary.withAlpha(20),
                      foregroundColor: AppColors.primary,
                      side: BorderSide(color: AppColors.primary.withAlpha(50), width: 2),
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.auto_stories),
                        SizedBox(width: 8),
                        Text('Reserve This Book', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.secondary,
                  side: BorderSide(color: AppColors.secondary.withAlpha(50), width: 2),
                  backgroundColor: AppColors.surfaceContainerLowest,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.picture_as_pdf),
                    SizedBox(width: 8),
                    Text('View PDF Sample', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBentoInfoGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isWide = constraints.maxWidth > 500;
        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: isWide ? 3 : 2,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          childAspectRatio: 1.8,
          children: [
            _buildBentoItem('ISBN-13', '978-0201896831'),
            _buildBentoItem('CATEGORY', 'Computer Science'),
            _buildBentoItem('PUBLISHED', 'March 1997'),
            _buildBentoItem('PUBLISHER', 'Addison-Wesley'),
            _buildBentoItem('LANGUAGE', 'English'),
          ],
        );
      },
    );
  }

  Widget _buildBentoItem(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: AppColors.outline,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedCurations() {
    final curations = [
      {'title': 'Introduction to Algorithms', 'author': 'Cormen, Leiserson', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCgYiGgOVtyhWHVk6QfTp61r52EKgQPF4oW-Y0uQlXppJ3gJyFLo2k42IMEYRfdtdU053fOITrDMRWStlYGEaKair9mDwZp5PXjd94DG6Z0PYZuqF39OHrSbGXo0AbkJjixUk9SkTPbj4w3oBCiyXMX5hzp2_mnaRLNuA_nE4UUT07OSm-OC57mlT5aho3zC8qhu6gVs_vhzDzYkfUMsRbhBgYT4JYcVXFrWCzh6xGvHpGczL4tY809vYXS7q2KUtVtMOuNsSv5G60'},
      {'title': 'Clean Code', 'author': 'Robert C. Martin', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBqYdkzS1uF8cNIg7zeCdK7mzpErKOYMw3axIa6QszBKdE_IIkgH6rrjzsPxX64KReiPhQHQ-xAghzT5frVT1oyvOzQ9xAKr29duPkLey4PdQNAYsBb2IrzBP5XTMn70aEnoBpC33BfWxpoHhBEzKHTOCzooHXdZxiZCmYhaglszYyMkuqVAAqcbBcj7dSThGr5mrtb1ffmQAXqlvAzoaFEH7zNoQcCzaeFcYLLDSoE7TzYws1B1K8omaF4vIW17BdzP2Nlw2Gn5h4'},
      {'title': 'Design Patterns', 'author': 'Gamma, Helm', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuB8zT9CjCtCXg3n8GBw97cSxG9WYmzbkZ1FrJENRE5g0wmKu2w_4nmUANMqN2WPJpZjEzH0hcf4A63xeQWJa0w6h-fc_lfv8I19atiwK0wRI7DNU9j-H-fCOREXWonAwxdZMTnnI02InMglJZxjEyONnufWH6pW9Dr6Ddfk-YPwc7Pm1-gGkxuMI1MRgYach8-EJnYWauzUNAZ4l70uL_x9u4WSk_VWTG3vwLMoSQGuaFPP1kHmDdx_eeEWvubNloEMMpeNwQJs-v0'},
      {'title': 'SICP', 'author': 'Abelson, Sussman', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCrCOlGxJUNZNvxhQe7tBj1oB-ALygJ77oj0de9HPsWQ5FEuQLwB3Y2VRHYV8VqecXmIAt7N2kVpGqm5iZ5BXhNg7kxXZRGQ5aP7B6KroeymvWlvA_U5_K9uGE5mhVPuQ2c5x43Z7vaLuRPs3U7xq8hWwLqC7g4Let_Zv07RROiSu5FHpq4EM2GPoEV5_yqk9G8bmvVf60IjwTdwvpPNDvNuApVOFzaXTqOEPK6joiUltcIeF5Acy9uohCml5kbvf2EuLeH_0A75Vk'},
      {'title': 'Pragmatic Programmer', 'author': 'Andrew Hunt', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuB-SdItUtOPjoMPkB-J1ELEbTCUargvZm78xz5HmGIncvbi2PPwaRPhfzO2t5FfJEiSdxrzDSs9AhXosgaiwbHyzH7da2R5uECNmohPyVVsX_GfSD932u_8bg7YgH1Gy--PwiMMNhD0rKuf7UQ3HwOLnTatRUK6KVpLN72Te-JyKKNceNmTv8CXJxp4Ihzb5xaPuXTaBq9s8tyir2p5hWFI5uQ4j95TizIJQV2uPwSJ-gkzr5avHS9HADk70DD-vPPeL5pz0TgfHTg'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Related Curations',
                  style: TextStyle(fontFamily: 'Noto Serif', fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Scholarly works frequently cited alongside this volume.',
                  style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant),
                ),
              ],
            ),
            Text('VIEW COLLECTION', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.secondary, letterSpacing: 1.0)),
          ],
        ),
        const SizedBox(height: 24),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: curations.map((book) {
              return Padding(
                padding: const EdgeInsets.only(right: 24.0),
                child: SizedBox(
                  width: 140,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: NetworkImage(book['image']!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        book['title']!,
                        style: const TextStyle(fontFamily: 'Noto Serif', fontWeight: FontWeight.bold, fontSize: 14),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        book['author']!,
                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 12, color: AppColors.onSurfaceVariant),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
