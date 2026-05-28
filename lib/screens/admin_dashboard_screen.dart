import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'book_management_screen.dart';
import 'add_new_book_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeroSection(),
              SizedBox(height: 32),
              _buildMetricsGrid(context),
              SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  bool isDesktop = constraints.maxWidth > 800;
                  if (isDesktop) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: _buildRecentActivity()),
                        SizedBox(width: 48),
                        Expanded(flex: 1, child: _buildManagementDesk(context)),
                      ],
                    );
                  } else {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildRecentActivity(),
                        SizedBox(height: 48),
                        _buildManagementDesk(context),
                      ],
                    );
                  }
                },
              ),
              SizedBox(height: 80), // Padding for bottom navbar
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavbar(context),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: Padding(
        padding: EdgeInsets.all(8.0),
        child: IconButton(
          icon: Icon(Icons.menu_book, color: AppColors.primaryContainer),
          onPressed: () {},
        ),
      ),
      title: Text(
        'Admin',
        style: TextStyle(
          fontFamily: 'Noto Serif',
          fontWeight: FontWeight.bold,
          color: AppColors.primaryContainer,
          letterSpacing: -0.5,
        ),
      ),
      actions: [
        LayoutBuilder(
          builder: (context, constraints) {
            // Quick mock of nav options for desktop
            return Row(
              children: [
                if (MediaQuery.of(context).size.width > 600) ...[
                  TextButton(
                    onPressed: () {},
                    child: Text('Dashboard', 
                      style: TextStyle(color: AppColors.primaryContainer, fontWeight: FontWeight.bold)),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text('Inventory', style: TextStyle(color: Colors.grey)),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text('Users', style: TextStyle(color: Colors.grey)),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text('Reports', style: TextStyle(color: Colors.grey)),
                  ),
                  SizedBox(width: 16),
                ],
                Container(
                  margin: EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHighest,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(Icons.person, color: AppColors.primaryContainer, size: 20),
                    onPressed: () {},
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildHeroSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Curator\'s Overview',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontSize: 40,
            height: 1.1,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Morning, Administrator. Here is the pulse of the collection today.',
          style: TextStyle(fontSize: 18, color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildMetricsGrid(BuildContext context) {
    bool isDesktop = MediaQuery.of(context).size.width > 800;

    if (isDesktop) {
      return Column(
        children: [
          Row(
            children: [
              Expanded(child: _buildMetricCardLarge(
                title: 'Archive Volume',
                value: '12,842',
                subtitle: 'Total Books',
                icon: Icons.library_books,
                backgroundColor: AppColors.surfaceContainerLow,
                textColor: AppColors.primary,
                titleColor: AppColors.secondary,
                iconColor: AppColors.primaryContainer.withAlpha(51),
              )),
              SizedBox(width: 24),
              Expanded(child: _buildMetricCardLarge(
                title: 'Fiscal Discovery',
                value: '\$4,290',
                subtitle: 'Monthly Revenue',
                icon: Icons.payments,
                backgroundColor: AppColors.primaryContainer,
                textColor: AppColors.tertiaryFixedDim,
                titleColor: AppColors.tertiaryFixedDim,
                iconColor: Colors.white.withAlpha(51),
                subtitleColor: Colors.white.withAlpha(204),
              )),
              SizedBox(width: 24),
              Expanded(child: _buildMetricCardLarge(
                title: 'Active Scholars',
                value: '2,150',
                subtitle: 'Total Students',
                icon: Icons.group,
                backgroundColor: AppColors.surfaceContainerHighest,
                textColor: AppColors.primary,
                titleColor: AppColors.secondary,
                iconColor: AppColors.primaryContainer.withAlpha(51),
              )),
            ],
          ),
          SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _buildMetricRowCard(
                title: 'Circulation',
                value: '142',
                subtitle: 'Books Issued Today',
                icon: Icons.menu_book,
                backgroundColor: AppColors.secondaryContainer,
                textColor: AppColors.primary,
                titleColor: AppColors.secondary,
                iconBgColor: Colors.white.withAlpha(102),
              )),
              SizedBox(width: 24),
              Expanded(child: _buildMetricRowCard(
                title: 'Pending Returns',
                value: '28',
                subtitle: 'Overdue Books',
                icon: Icons.history_toggle_off,
                backgroundColor: AppColors.errorContainer,
                textColor: AppColors.error,
                titleColor: Color(0xFF93000A), // on-error-container
                iconBgColor: Colors.white.withAlpha(102),
                subtitleColor: Color(0xFF93000A).withAlpha(204),
              )),
            ],
          ),
        ],
      );
    } else {
      return Column(
        children: [
          _buildMetricCardLarge(
            title: 'Archive Volume',
            value: '12,842',
            subtitle: 'Total Books',
            icon: Icons.library_books,
            backgroundColor: AppColors.surfaceContainerLow,
            textColor: AppColors.primary,
            titleColor: AppColors.secondary,
            iconColor: AppColors.primaryContainer.withAlpha(51),
          ),
          SizedBox(height: 16),
          _buildMetricCardLarge(
            title: 'Fiscal Discovery',
            value: '\$4,290',
            subtitle: 'Monthly Revenue',
            icon: Icons.payments,
            backgroundColor: AppColors.primaryContainer,
            textColor: AppColors.tertiaryFixedDim,
            titleColor: AppColors.tertiaryFixedDim,
            iconColor: Colors.white.withAlpha(51),
            subtitleColor: Colors.white.withAlpha(204),
          ),
          SizedBox(height: 16),
          _buildMetricCardLarge(
            title: 'Active Scholars',
            value: '2,150',
            subtitle: 'Total Students',
            icon: Icons.group,
            backgroundColor: AppColors.surfaceContainerHighest,
            textColor: AppColors.primary,
            titleColor: AppColors.secondary,
            iconColor: AppColors.primaryContainer.withAlpha(51),
          ),
          SizedBox(height: 16),
          _buildMetricRowCard(
            title: 'Circulation',
            value: '142',
            subtitle: 'Books Issued Today',
            icon: Icons.menu_book, // mapped from auto_stories
            backgroundColor: AppColors.secondaryContainer,
            textColor: AppColors.primary,
            titleColor: AppColors.secondary,
            iconBgColor: Colors.white.withAlpha(102),
          ),
          SizedBox(height: 16),
          _buildMetricRowCard(
            title: 'Pending Returns',
            value: '28',
            subtitle: 'Overdue Books',
            icon: Icons.history_toggle_off,
            backgroundColor: AppColors.errorContainer,
            textColor: AppColors.error,
            titleColor: Color(0xFF93000A),
            iconBgColor: Colors.white.withAlpha(102),
            subtitleColor: Color(0xFF93000A).withAlpha(204),
          ),
        ],
      );
    }
  }

  Widget _buildMetricCardLarge({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color backgroundColor,
    required Color textColor,
    required Color titleColor,
    required Color iconColor,
    Color? subtitleColor,
  }) {
    return Container(
      height: 220,
      padding: EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title.toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                  color: titleColor,
                ),
              ),
              SizedBox(height: 16),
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
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: subtitleColor ?? AppColors.onSurfaceVariant,
                ),
              ),
              Icon(icon, size: 64, color: iconColor),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricRowCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color backgroundColor,
    required Color textColor,
    required Color titleColor,
    required Color iconBgColor,
    Color? subtitleColor,
  }) {
    return Container(
      padding: EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 40, color: titleColor),
          ),
          SizedBox(width: 32),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title.toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                  color: titleColor,
                ),
              ),
              SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontFamily: 'Noto Serif',
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                  height: 1.0,
                ),
              ),
              SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: subtitleColor ?? titleColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivity() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'Recent Activity',
              style: TextStyle(
                fontFamily: 'Noto Serif',
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'VIEW ALL LEDGER',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.secondary,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 32),
        _buildActivityItem(
          icon: Icons.book,
          iconBgColor: AppColors.surfaceContainerLow,
          iconColor: AppColors.secondary,
          title: 'Book Issued',
          time: '14 mins ago',
          descriptionSpans: [
            TextSpan(text: '"The Architecture of Thought" was checked out by '),
            TextSpan(text: 'Julian Vane', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
            TextSpan(text: '.'),
          ],
        ),
        _buildActivityItem(
          icon: Icons.person_add,
          iconBgColor: AppColors.surfaceContainerLow,
          iconColor: AppColors.onTertiaryContainer,
          title: 'New Student Registered',
          time: '2 hours ago',
          descriptionSpans: [
            TextSpan(text: 'Elena Rossi', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
            TextSpan(text: ' joined the Academy Library circle.'),
          ],
        ),
        _buildActivityItem(
          icon: Icons.priority_high,
          iconBgColor: AppColors.errorContainer.withAlpha(76), // 30% opacity
          iconColor: AppColors.error,
          title: 'Fine Collected',
          time: 'Yesterday',
          descriptionSpans: [
            TextSpan(text: 'Collected \$15.00 from '),
            TextSpan(text: 'Marcus Thorne', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
            TextSpan(text: ' for late return of "Old Maps".'),
          ],
          showBorder: false,
        ),
      ],
    );
  }

  Widget _buildActivityItem({
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String title,
    required String time,
    required List<TextSpan> descriptionSpans,
    bool showBorder = true,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 24.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            margin: EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          SizedBox(width: 24),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                border: showBorder 
                    ? Border(bottom: BorderSide(color: AppColors.outlineVariant.withAlpha(51)))
                    : null,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      Text(
                        time,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.onSurfaceVariant,
                        fontFamily: 'Manrope',
                      ),
                      children: descriptionSpans,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildManagementDesk(BuildContext context) {
    // using the screenshot's quote image for the placeholder
    String imagePlaceholder = 'https://lh3.googleusercontent.com/aida-public/AB6AXuC1MBeRRrug-Z5uEswfEq9X4Ehwq886Pn8m71NV5KKyWN44VHAY4FDrQgxXvXVWyrrxQF1YGOoplHw2t5WudwwczCc3-yHTVShzgjKteYUWV9iUGa5y6h7nA1phefhk-qrZRswsamnBLE-LwAVkUmzSITGeGSAcdwxz_nkGZcEE6zMTj0TkTRKVUFpvwkyZipUgGipfL5flhoMq9fRh96bu0fbpvO7DYZUhHNzH_IXXXfiGUAGnzSfYjPnao74tYBftpiKK-xzrHz8';

    return Container(
      padding: EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant.withAlpha(25)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 48,
            offset: Offset(0, 24),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Management Desk',
            style: TextStyle(
              fontFamily: 'Noto Serif',
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 24),
          _buildQuickAction(
            title: 'Generate Reports',
            icon: Icons.analytics,
            isPrimary: true,
          ),
          SizedBox(height: 16),
          _buildQuickAction(
            title: 'Catalog New Book',
            icon: Icons.add_to_photos,
            isPrimary: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddNewBookScreen()),
              );
            },
          ),
          SizedBox(height: 16),
          _buildQuickAction(
            title: 'Broadcast Notices',
            icon: Icons.mail,
            isPrimary: false,
          ),
          SizedBox(height: 48),
          Container(
            height: 192,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: NetworkImage(imagePlaceholder),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(Colors.black38, BlendMode.darken),
              ),
            ),
            alignment: Alignment.bottomLeft,
            padding: EdgeInsets.all(24),
            child: Text(
              '"The library is the mind of the Academy."',
              style: TextStyle(
                fontFamily: 'Noto Serif',
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: AppColors.tertiaryFixedDim,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction({
    required String title,
    required IconData icon,
    required bool isPrimary,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap ?? () {},
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isPrimary ? AppColors.primary : AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: isPrimary ? Colors.white : AppColors.secondary,
                ),
                SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: isPrimary ? Colors.white : AppColors.primary,
                  ),
                ),
              ],
            ),
            Icon(
              Icons.chevron_right,
              color: isPrimary ? Colors.white : AppColors.outline,
            ),
          ],
        ),
      ),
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
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => BookManagementScreen()),
            );
          }
        },
        currentIndex: 0, // Dashboard visually selected
        items: [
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
            icon: Icon(Icons.library_books),
            label: 'INVENTORY',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: 'USERS',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'REPORTS',
          ),
        ],
      ),
    );
  }
}
