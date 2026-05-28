import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'book_details_screen.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'profile_screen.dart';
import '../services/library_service.dart';
import 'package:intl/intl.dart';
class StudentDashboardScreen extends StatefulWidget {
  const StudentDashboardScreen({super.key});

  @override
  State<StudentDashboardScreen> createState() => _StudentDashboardScreenState();
}

class _StudentDashboardScreenState extends State<StudentDashboardScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch issued books on dashboard load
    LibraryService().fetchIssuedBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(context),
      body: ValueListenableBuilder<List<IssueRecord>>(
        valueListenable: LibraryService().issuedBooksNotifier,
        builder: (context, issuedBooks, child) {
          final int issuedCount = issuedBooks.length;
          final int dueSoonCount = issuedBooks.where((b) => b.dueDate.difference(DateTime.now()).inDays <= 3).length;

          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeroSection(dueSoonCount),
                  SizedBox(height: 32),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      bool isDesktop = constraints.maxWidth > 800;
                      if (isDesktop) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 4, child: _buildSummaryCards(issuedCount, dueSoonCount)),
                            SizedBox(width: 32),
                            Expanded(flex: 8, child: _buildMainContentArea(issuedBooks)),
                          ],
                        );
                      } else {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSummaryCards(issuedCount, dueSoonCount),
                            SizedBox(height: 32),
                            _buildMainContentArea(issuedBooks),
                          ],
                        );
                      }
                    },
                  ),
                  SizedBox(height: 32),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      bool isDesktop = constraints.maxWidth > 800;
                      if (isDesktop) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _buildReservedBooks()),
                            SizedBox(width: 32),
                            Expanded(child: _buildFineHistory()),
                          ],
                        );
                      } else {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildReservedBooks(),
                            SizedBox(height: 32),
                            _buildFineHistory(),
                          ],
                        );
                      }
                    },
                  ),
                  SizedBox(height: 32),
                  _buildReadingHistory(),
                  SizedBox(height: 80), // Bottom navbar padding
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: _buildBottomNavbar(context),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: Padding(
        padding: EdgeInsets.all(8.0),
        child: IconButton(
          icon: Icon(Icons.menu, color: AppColors.primaryContainer),
          onPressed: () {},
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
          icon: Icon(Icons.search, color: AppColors.primaryContainer),
          onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => SearchScreen()));
          },
        ),
        SizedBox(width: 8),
      ],
    );
  }

  Widget _buildHeroSection(int dueSoonCount) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome, Curator.',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontSize: 40,
            height: 1.1,
            fontWeight: FontWeight.bold,
            color: AppColors.onSurface,
          ),
        ),
        SizedBox(height: 8),
        Text(
          dueSoonCount > 0 
            ? 'Your scholarly journey continues. You have $dueSoonCount book${dueSoonCount > 1 ? 's' : ''} due soon.'
            : 'Your scholarly journey continues. All volumes are currently in good standing.',
          style: TextStyle(fontSize: 16, color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildSummaryCards(int issuedCount, int dueSoonCount) {
    return Column(
      children: [
        _buildSummaryCard(
          title: 'BOOKS ISSUED',
          value: issuedCount.toString(),
          subtitle: 'Volumes',
          color: AppColors.primary,
          backgroundColor: AppColors.surfaceContainerLow,
          textColor: AppColors.primary,
          subtitleColor: AppColors.onSurfaceVariant,
        ),
        SizedBox(height: 24),
        _buildSummaryCard(
          title: 'DUE BOOKS',
          value: dueSoonCount.toString(),
          subtitle: 'Soon',
          color: dueSoonCount > 0 ? AppColors.error : AppColors.secondary,
          backgroundColor: dueSoonCount > 0 ? AppColors.errorContainer : AppColors.surfaceContainerHighest,
          textColor: dueSoonCount > 0 ? Color(0xFF93000A) : AppColors.secondary,
          subtitleColor: dueSoonCount > 0 ? Color(0xFF93000A).withAlpha(180) : AppColors.onSurfaceVariant,
        ),
        SizedBox(height: 24),
        _buildSummaryCard(
          title: 'TOTAL FINE',
          value: '₹0',
          subtitle: 'Outstanding',
          color: AppColors.secondary,
          backgroundColor: AppColors.surfaceContainerHighest,
          textColor: AppColors.secondary,
          subtitleColor: AppColors.onSurfaceVariant,
        ),
      ],
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String value,
    required String subtitle,
    required Color color,
    required Color backgroundColor,
    required Color textColor,
    required Color subtitleColor,
  }) {
    return Container(
      height: 180,
      width: double.infinity,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: color, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 2.0,
              color: subtitleColor.withAlpha(255),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontFamily: 'Noto Serif',
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                  height: 1.0,
                ),
              ),
              SizedBox(width: 8),
              Text(
                subtitle,
                style: TextStyle(fontSize: 16, color: subtitleColor),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMainContentArea(List<IssueRecord> issuedBooks) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildProgressBar(issuedBooks.length),
        SizedBox(height: 32),
        _buildCurrentIssuedBooks(issuedBooks),
      ],
    );
  }

  Widget _buildProgressBar(int issuedCount) {
    double progress = (issuedCount / 20).clamp(0.0, 1.0);
    return Container(
      padding: EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 24,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reading Goal 2024',
                    style: TextStyle(
                      fontFamily: 'Noto Serif',
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryContainer,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '$issuedCount of 20 books issued',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: TextStyle(
                  fontFamily: 'Noto Serif',
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.secondary,
                ),
              ),
            ],
          ),
          SizedBox(height: 24),
          Container(
            height: 12,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.secondary,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentIssuedBooks(List<IssueRecord> issuedBooks) {
    if (issuedBooks.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildIssuedHeader(),
          const SizedBox(height: 32),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(48),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow.withAlpha(128),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.outlineVariant.withAlpha(51), width: 2),
            ),
            child: Column(
              children: [
                Icon(Icons.auto_stories, size: 64, color: AppColors.outlineVariant),
                const SizedBox(height: 16),
                Text(
                  'No Volumes Issued',
                  style: TextStyle(
                    fontFamily: 'Noto Serif',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.outline,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Your current collection is empty. Visit the library to check out scholarly works.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        _buildIssuedHeader(),
        SizedBox(height: 24),
        ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: issuedBooks.length,
          separatorBuilder: (context, index) => SizedBox(height: 16),
          itemBuilder: (context, index) {
            final book = issuedBooks[index];
            final daysLeft = book.dueDate.difference(DateTime.now()).inDays;
            final bool isOverdue = daysLeft < 0;
            final String statusText = isOverdue 
                ? 'Overdue by ${daysLeft.abs()} day${daysLeft.abs() > 1 ? 's' : ''}'
                : 'Due in $daysLeft day${daysLeft > 1 ? 's' : ''}';

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BookDetailsScreen()),
                );
              },
              child: Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 80,
                      height: 112,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: NetworkImage(book.imageUrl),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 24),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            book.bookTitle,
                            style: TextStyle(
                              fontFamily: 'Noto Serif',
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            book.author,
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: 16),
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 16,
                            runSpacing: 8,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: isOverdue
                                      ? AppColors.errorContainer
                                      : Color(0xFFA3ECF0),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  statusText.toUpperCase(),
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: isOverdue
                                        ? Color(0xFF93000A)
                                        : Color(0xFF1B6D71),
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                              Text(
                                'Issued: ${DateFormat('MMM dd').format(book.issuedDate)}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.onSurfaceVariant,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Receiver',
                          style: TextStyle(fontSize: 10, color: AppColors.outline, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          book.receiverName,
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary),
                        ),
                        SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryContainer,
                            foregroundColor: AppColors.onPrimary,
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Extend',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildIssuedHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Current Issued Books',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryContainer,
          ),
        ),
        Text(
          'ACTIVE LOANS',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.secondary,
            letterSpacing: 1.0,
          ),
        ),
      ],
    );
  }

  Widget _buildReservedBooks() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.black12)),
          ),
          padding: EdgeInsets.only(bottom: 8),
          child: Text(
            'Reserved Books',
            style: TextStyle(
              fontFamily: 'Noto Serif',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryContainer,
            ),
          ),
        ),
        SizedBox(height: 16),
        _buildReservedItem(
          'Thinking, Fast and Slow',
          'Position: #2 in Queue',
          Icons.bookmark,
          AppColors.tertiaryFixedDim,
          false,
        ),
        SizedBox(height: 12),
        _buildReservedItem(
          'Design of Everyday Things',
          'Ready for Collection',
          Icons.check_circle,
          AppColors.secondary,
          true,
        ),
      ],
    );
  }

  Widget _buildReservedItem(
    String title,
    String status,
    IconData icon,
    Color iconColor,
    bool isReady,
  ) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Text(
                status,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isReady ? FontWeight.bold : FontWeight.normal,
                  color: isReady
                      ? AppColors.secondary
                      : AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFineHistory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.black12)),
          ),
          padding: EdgeInsets.only(bottom: 8),
          child: Text(
            'Fine History',
            style: TextStyle(
              fontFamily: 'Noto Serif',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryContainer,
            ),
          ),
        ),
        SizedBox(height: 16),
        _buildFineItem('Late return - Oct 2023', '₹0.00', false),
        SizedBox(height: 12),
        _buildFineItem('Late return - Aug 2023', '₹50.00', true),
        SizedBox(height: 12),
        _buildFineItem('Lost card - Jan 2023', '₹100.00', true),
      ],
    );
  }

  Widget _buildFineItem(String label, String amount, bool paid) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.onSurfaceVariant,
          ),
        ),
        Row(
          children: [
            Text(
              amount,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: AppColors.primaryContainer,
              ),
            ),
            if (paid)
              Padding(
                padding: EdgeInsets.only(left: 4.0),
                child: Text(
                  'Paid',
                  style: TextStyle(fontSize: 14, color: AppColors.secondary),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildReadingHistory() {
    final history = [
      {
        'title': 'The Gene',
        'date': 'Returned Sep 15',
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDKf2v1J1m2azNQ5iGaEHgVPsnZeZsa-_q_54M_V08kThLrXBqp3pJNuNPz5YD4cyznt3H0PZwDj97555I2qSbIvLi57yqZgBB5yiLtw4sURvgSUSN5NIF0bu61csyQQFUzAgFEo9TKomw8sik53Gip8ocpaWqKhs78dWYSdnl8Xxhee6QViJvaJGljTz8xxZwrqLyjklJBYcgbdWTx47zeJam3cJ3pOg7-nhQML3cEGDAGcM4dnqB5KriijDwXkSQzF8j0WW8IgCo',
      },
      {
        'title': 'Sapiens',
        'date': 'Returned Sep 01',
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuCPSEaAKm9hhJwSoiEBFIe3yXkAIGrjxHfhTocPAxfA8yrkTi1bHPeOpuBxwnVVjD2hXNNFK2PJ6UgJKOcuMiDE-24q-TOi3a6HWenqpJXbTeAx_KZdAsDUkFl_CB7cEaPBVU1yivnwUXckAR14sgfoHTnDX1LoddCIERAx-L2pqIWJTWESGZRnQ_sq1x2D8uOeyjm6aTEYHY62Rd9JRYjAKyVBIEONzfIemJnFRd4mCBBybQq-1SYvumt0ql6soyC0sjsfztVmKvM',
      },
      {
        'title': 'Deep Work',
        'date': 'Returned Aug 20',
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDsT3rNGtpupAE-xqU9EvsSP6TCp_2wL9HA3BYmy75_OObyn665BRFW2reGaSAi8iJE9282I-kGr7jtyXHnc92bNFIn7A4f1LNXat7lJnT3PnO84l7itL1S3AVszJiDa-up4U1dHR-gOA0o7lD_GdoNT_7tX1ZR6LpMXQ2Xmm0O88dev_nbVwogRPxU7dsUu122RvGF8VFfcVuKGhWXrQ91hnI9z4gOE8NjkEelE6alcO3Vqz4XrzZP7G8LITBS7gzNivWuGrusCD0',
      },
      {
        'title': 'The Hidden Life of Trees',
        'date': 'Returned Aug 05',
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuBkaLaCbZph92O4QMq9pR_FREr3upNCR0MZMH8RySDyZzYZhNXYAI6v9q-1VC-HG70jrd2FyxYpBgo-JYaAwf2CxFXU2Hj7KuyYPA98C_NFSnF8zrUeTKWguWSdfY7yUmUwPeCr20OGr8qdEoY3eY8EIrrDiKq4KfIBo1ZW6myMlJIKBsny1rnPPDHe_YDMfyhnK3dHFaGaqURHSaaPfrnx5pHyWO0UCkzGaawNGM9Nj2CQBTBaq4casfcwcDYnfjHFicaT4GZgumU',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Reading History',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryContainer,
          ),
        ),
        SizedBox(height: 24),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: history.map((book) {
              return Padding(
                padding: EdgeInsets.only(right: 16.0),
                child: SizedBox(
                  width: 128,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 176,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          image: DecorationImage(
                            image: NetworkImage(book['image']!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        book['title']!,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        book['date']!,
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.onSurfaceVariant,
                        ),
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

  Widget _buildBottomNavbar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface.withAlpha(204), // 80% opacity equivalent
        border: Border(
          top: BorderSide(color: AppColors.primaryContainer.withAlpha(12)),
        ),
      ),
      child: BottomNavigationBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primaryContainer,
        unselectedItemColor: AppColors.primaryContainer.withAlpha(128),
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
          } else if (index == 1) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => SearchScreen()));
          } else if (index == 3) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
          }
        },
        selectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.0,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.0,
        ),
        currentIndex: 2, // Dashboard visually selected
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'HOME',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'SEARCH',
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(Icons.dashboard, color: AppColors.surface),
            ),
            label: 'DASHBOARD',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'PROFILE',
          ),
        ],
      ),
    );
  }
}
