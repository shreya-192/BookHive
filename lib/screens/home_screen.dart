import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'book_details_screen.dart';
import 'student_dashboard_screen.dart';
import 'search_screen.dart';
import 'profile_screen.dart';
import 'scanner_screen.dart';
import 'my_books_screen.dart';
import 'fine_status_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.menu, color: AppColors.primaryContainer),
          onPressed: () {},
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
            icon: Icon(Icons.search, color: AppColors.primaryContainer),
            onPressed: () {},
          ),
          SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
              child: Column(
                children: [
                   _buildSearchBar(),
                  SizedBox(height: 32),
                  _buildQuickAccessArea(context),
                  SizedBox(height: 32),
                  _buildCategories(),
                  SizedBox(height: 32),
                  _buildNewArrivals(context),
                ],
              ),
            ),
            _buildTrendingNow(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavbar(context),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          SizedBox(width: 20),
          Icon(Icons.search, color: AppColors.outline),
          SizedBox(width: 12),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by title, author, or ISBN...',
                hintStyle: TextStyle(color: AppColors.outline.withAlpha(153)),
                border: InputBorder.none,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              child: Text('Browse', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccessArea(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildQuickAccessCard(context, Icons.qr_code_scanner, 'SCANNER', const Color(0xFFA3ECF0), const Color(0xFF1B6D71), const ScannerScreen())),
        const SizedBox(width: 16),
        Expanded(child: _buildQuickAccessCard(context, Icons.book, 'MY BOOKS', AppColors.primaryContainer, AppColors.onPrimary, const MyBooksScreen())),
        const SizedBox(width: 16),
        Expanded(child: _buildQuickAccessCard(context, Icons.account_balance_wallet, 'FINE STATUS', AppColors.tertiaryFixedDim, const Color(0xFF261900), const FineStatusScreen())),
      ],
    );
  }

  Widget _buildQuickAccessCard(BuildContext context, IconData icon, String label, Color bgColor, Color iconColor, Widget destination) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => destination));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: bgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategories() {
    final categories = ['Science', 'Arts', 'Technology', 'Literature', 'History'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              'Categories',
              style: TextStyle(
                fontFamily: 'Noto Serif',
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: Text(
                'VIEW ALL',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.secondary,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 24),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: categories.asMap().entries.map((entry) {
              int idx = entry.key;
              String cat = entry.value;
              bool isSelected = idx == 0;
              return Padding(
                padding: EdgeInsets.only(right: 12.0),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                     cat,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isSelected ? AppColors.onPrimary : AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildNewArrivals(BuildContext context) {
    final arrivals = [
      {'title': 'Quantum Theory', 'author': 'Dr. Elena Ross', 'status': 'Available', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCuOzzc5iouz_8jgp2PAVvLDMgXxuma71S5D8Tcjg5wySk5S6xh_ExhW8miVhgYxC7NPQ7TCpeV7hubRrIFXzofWLCM9AE106HM1TrqU7zPkoOYaVScdXXSjijDDneg-x8ZhLdT-GgWCbIIgTRwTwEYVy4HrAbiI-NfYwLbIl49ub5LYjqly9Titn43Kfcj1H88Qs4GWpg0hPv3lsgwxgw9Vy92MGBe13fvOD5KsD04EuOVImElGCCzeaSqCvKWWbzceBXQhhh3f5o'},
      {'title': 'The Modern Curator', 'author': 'S. J. Marquet', 'status': 'Available', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDMDKnyLLSRy6WbaLGSuJdlzB6NWID_Dl3r2g5Xzb1PC3MRCIYE59r2DYkLU7LTf8fb2vMB7ysafx2146_JM5CRa8YdTjyIbyBiPSE1Y4EX8xbucBqlM1ow8cPz4Fs88Ydkv_omCP4mP4sBRsag0BtrePkARy_GIfDbRhc6M7SXdcOLWnmM0kiQC5KBlg88RJYDN2O7x4hgOUVWTO6HbggN-xhn4IQMGB1tu6nvzxdVY8Pqkm3iv1KilvKsFj4Hp1MHfZoQq1AHIJw'},
      {'title': 'Urban Archives', 'author': 'Marcus Vane', 'status': 'Issued', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAsBWBiOOULkJSqJmX6bbKjsaU7S6x7VMamOJGqG6ZDnQ_qpt6kjhSCUxTJf60MSu4XVUOohSmYh-ihOxznNp_YwWYuXWpe4RcxtOtsHubEZBFWdQjugcuW3Vh59hGHuNKUlLH6MkpYicK1vgzmS-zPBa7UFAfoPOGZp9NSWQRuzFBczbb7k3Ds-E6X6G3loOncvLAQ8nmqEpimPG66AdztlxcQVbdlfb1WY3xdlGEOPXvldrYVCSflkmMM54wtyW47jRyzixTZ0y8'},
    ];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'New Arrivals',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 32),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: arrivals.map((book) {
              bool isAvailable = book['status'] == 'Available';
              return Padding(
                padding: EdgeInsets.only(right: 24.0),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => BookDetailsScreen()),
                    );
                  },
                  child: SizedBox(
                     width: 180,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 270,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          image: DecorationImage(
                            image: NetworkImage(book['image']!),
                            fit: BoxFit.cover,
                          ),
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5)),
                          ],
                        ),
                        alignment: Alignment.topLeft,
                        child: Padding(
                           padding: EdgeInsets.all(12),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: isAvailable ? Color(0xFFA3ECF0) : AppColors.surfaceContainerLow,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              book['status']!.toUpperCase(),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: isAvailable ? Color(0xFF1B6D71) : AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        book['title']!,
                        style: TextStyle(
                          fontFamily: 'Noto Serif',
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4),
                      Text(
                        book['author']!,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildTrendingNow() {
    final trending = [
      {'title': 'Algorithms of Life', 'author': 'Prof. Julian Thorne', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuD2gbDl16ghgr1mAspmm8bIJl2995j0H_7MtW8GwMekUTP5Rklz7_0Rbb9LqzRXC7FCsOltVCZ_kW2Nl5pQcTijbw86wiy3NkZ9NFI3S-LE-FlzU9eBkyjWqFnrgFDVA66FgYEDfeO9kud-jMtylaB7uswRVWxsDdSShYzH4Rtx8zagcJbWinRimubVU9yK2tj901j0a5FMQIwyLqVBn5RAr92ZlmxB5zagno4d2TpYULn16enjVv70y_0UZXAbOm_IlIJxl0DfbFo'},
      {'title': 'Galactic History', 'author': 'Arthur C. Bright', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAiG6CvxNqqbq1cEee393kUVtScDdRJq2ekpnnWtBb6nEnr_yDldA8p5i9lg3xZP-C9kfBHXR5w1aCgbbf3UjyuoYHci1U-vTn-0AQmH-TZy5QujNFKUqVcgIwfJwAyq9oM_b73WLwFHTID5zIsKlpc0Tt3qmw1TxCSFHcBDJwzQ_IO2w1GdxKyFQzvg-GNYcxKHkDrdUNv2C1VQiSi9rPLkLQs8H_HrcAIBinW5Zoa1_er7_pKjnE-MX6oDjHz9_zDvxGjw1izDyk'},
      {'title': 'The Digital State', 'author': 'Lydia Sterling', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAex1C1OwzscYi_Fz7uf-gcg5nNOpJjaHBEJ2DRxQtF68ndBA79MFTujn440Gr4VWP5qJmsFtwStKlxhSqGb_hpZLvF7y62dvQiBDZUYXS_dffQZDbedJpIq9NlKstMTzQpcusKka56G73mEnWqvkWrC2qIQo4gsAkZEi06td_93Q8ulnX77HRzKPUA_bOh_G8B8l46a4nKCocIgQprsXn-9v4iwRsmIUF4jXY8ODKVEhlnte_bFl17pUuqGbH8tZ9CWGWjLMOaDBE'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(48),
          topRight: Radius.circular(48),
        ),
      ),
      padding: EdgeInsets.fromLTRB(24, 48, 24, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Trending Now',
                style: TextStyle(
                   fontFamily: 'Noto Serif',
                   fontSize: 24,
                   fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.tertiaryFixedDim,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'TOP PICKS',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF261900), // on-tertiary-fixed
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 32),
          ListView.separated(
             shrinkWrap: true,
             physics: NeverScrollableScrollPhysics(),
            itemCount: trending.length,
            separatorBuilder: (context, index) => SizedBox(height: 24),
            itemBuilder: (context, index) {
              final book = trending[index];
              return Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                     BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      height: 80,
                      width: 64,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: NetworkImage(book['image']!),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 24),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            book['title']!,
                            style: TextStyle(
                              fontFamily: 'Noto Serif',
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            book['author']!,
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: 8),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                            decoration: BoxDecoration(
                              color: Color(0xFFA3ECF0),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'AVAILABLE',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1B6D71),
                                letterSpacing: 1.0,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.bookmark_outline, color: AppColors.outline),
                      onPressed: () {},
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavbar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface.withAlpha(204), // 80% opacity equivalent
        border: Border(top: BorderSide(color: AppColors.primaryContainer.withAlpha(12))),
      ),
      child: BottomNavigationBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => SearchScreen()));
          } else if (index == 2) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => StudentDashboardScreen()));
          } else if (index == 3) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
          }
        },
        selectedItemColor: AppColors.primaryContainer,
        unselectedItemColor: AppColors.primaryContainer.withAlpha(128),
        selectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
        unselectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
        items: [
           BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(Icons.home, color: AppColors.surface),
            ),
            label: 'HOME',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'SEARCH'),
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'DASHBOARD'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'PROFILE'),
        ],
      ),
    );
  }
}
