import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'add_new_book_screen.dart';
import '../widgets/issue_book_dialog.dart';

class BookManagementScreen extends StatefulWidget {
  const BookManagementScreen({super.key});

  @override
  State<BookManagementScreen> createState() => _BookManagementScreenState();
}

class _BookManagementScreenState extends State<BookManagementScreen> {
  String _selectedCategory = 'All Categories';

  void _onAddNewBook() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddNewBookScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          // Background decorative icon (visible on large screens)
          if (MediaQuery.of(context).size.width > 1200)
            Positioned(
              bottom: 40,
              right: 40,
              child: Opacity(
                opacity: 0.1,
                child: Icon(
                  Icons.history_edu,
                  size: 200,
                  color: AppColors.primary,
                ),
              ),
            ),
          
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  SizedBox(height: 40),
                  _buildSearchFilter(),
                  SizedBox(height: 40),
                  _buildInventoryList(),
                  SizedBox(height: 40),
                  _buildPagination(),
                  SizedBox(height: 100), // Space for bottom nav
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: MediaQuery.of(context).size.width < 800 ? _buildBottomNavbar() : null,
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
            return Row(
              children: [
                if (MediaQuery.of(context).size.width > 600) ...[
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Dashboard', style: TextStyle(color: Colors.grey)),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text('Inventory', 
                      style: TextStyle(color: AppColors.primaryContainer, fontWeight: FontWeight.bold)),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text('Users', style: TextStyle(color: Colors.grey)),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text('Reports', style: TextStyle(color: Colors.grey)),
                  ),
                  SizedBox(width: 24),
                ],
                IconButton(
                  icon: Icon(Icons.notifications_none, color: AppColors.onSurfaceVariant),
                  onPressed: () {},
                ),
                Container(
                  margin: EdgeInsets.only(right: 16, left: 8),
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'JD',
                    style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            );
          },
        ),
      ],
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1.0),
        child: Container(
          color: AppColors.surfaceContainerLow,
          height: 1.0,
        ),
      ),
    );
  }

  Widget _buildHeader() {
    bool isDesktop = MediaQuery.of(context).size.width > 800;
    
    Widget content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'LIBRARY ARCHIVES',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 2.0,
            color: AppColors.secondary,
          ),
        ),
        SizedBox(height: 12),
        Text(
          'Curated Inventory',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontSize: 48,
            height: 1.1,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: 16),
        Container(
          constraints: BoxConstraints(maxWidth: 600),
          child: Text(
            'Manage the scholarly collection with precision. Monitor availability, catalog new acquisitions, and maintain the integrity of the digital repository.',
            style: TextStyle(fontSize: 18, color: AppColors.onSurfaceVariant, height: 1.5),
          ),
        ),
      ],
    );

    Widget addButton = ElevatedButton.icon(
      onPressed: _onAddNewBook,
      icon: Icon(Icons.add),
      label: Text('Add New Book', style: TextStyle(fontWeight: FontWeight.bold)),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 8,
        shadowColor: AppColors.primary.withAlpha(50),
      ),
    );

    if (isDesktop) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(child: content),
          SizedBox(width: 24),
          addButton,
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          content,
          SizedBox(height: 24),
          SizedBox(width: double.infinity, child: addButton),
        ],
      );
    }
  }

  Widget _buildSearchFilter() {
    bool isDesktop = MediaQuery.of(context).size.width > 800;

    Widget searchField = Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search by title, author, or ISBN...',
          hintStyle: TextStyle(color: AppColors.outlineVariant.withAlpha(200)),
          prefixIcon: Icon(Icons.search, color: AppColors.outline),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.secondary, width: 2),
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );

    Widget dropdownAndFilter = Row(
      children: [
        Expanded(
          flex: isDesktop ? 0 : 1,
          child: Container(
            width: isDesktop ? 200 : null,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedCategory,
                isExpanded: true,
                icon: Icon(Icons.expand_more, color: AppColors.outline),
                dropdownColor: AppColors.surfaceContainerLowest,
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                items: [
                  DropdownMenuItem(value: 'All Categories', child: Text('All Categories')),
                  DropdownMenuItem(value: 'Philosophy', child: Text('Philosophy')),
                  DropdownMenuItem(value: 'Ancient History', child: Text('Ancient History')),
                  DropdownMenuItem(value: 'Classical Literature', child: Text('Classical Literature')),
                  DropdownMenuItem(value: 'Scientific Journals', child: Text('Scientific Journals')),
                ],
                onChanged: (val) {
                  setState(() {
                    if (val != null) _selectedCategory = val;
                  });
                },
              ),
            ),
          ),
        ),
        SizedBox(width: 12),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: Icon(Icons.filter_list, color: AppColors.primary),
            onPressed: () {},
            padding: EdgeInsets.all(14),
          ),
        ),
      ],
    );

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: isDesktop
          ? Row(
              children: [
                Expanded(child: searchField),
                SizedBox(width: 16),
                dropdownAndFilter,
              ],
            )
          : Column(
              children: [
                searchField,
                SizedBox(height: 12),
                dropdownAndFilter,
              ],
            ),
    );
  }

  Widget _buildInventoryList() {
    return Column(
      children: [
        _buildBookItem(
          title: 'The Ethics of Reason',
          author: 'Dr. Julian Thorne',
          isbn: '978-3-16-148410-0',
          category: 'Philosophy',
          imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDNfiSnfla_fPZ9A7VqtIfNxVIR1bxm4XFx1_wviOfKaF3mtMnxPFel-lRxee6z24I3biBQ1_uIonlosS2VHGbQr5LJkBv8hgLqZfUPRmFabWUWTeAIrYY71u5rUww4qyWVPWrq6XGaW4M1Ox2G66VOkeOf8kP8_tC9lSoyra6CcPCx3wT4b2ivz6dMBtL86K3cba_yc5C8G0zajppaVmGHlhZVsU2zu-EL-9IB90ECQywHUKXhcy4t-10gPtvUFcAA3fOWFeeUl_s',
          currentStock: 8,
          maxStock: 10,
          statusText: 'High Availability',
          statusColor: AppColors.secondary,
        ),
        SizedBox(height: 24),
        _buildBookItem(
          title: 'Chronicles of the Silk Road',
          author: 'Elena Moretti',
          isbn: '978-1-40-289462-6',
          category: 'History',
          badgeColor: AppColors.tertiaryFixed,
          badgeTextColor: AppColors.onTertiaryFixedVariant,
          imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAQ2FfhIm0BS6yIOe0_CcGKmgMU1l_ICeMVidTucZTzeeubyB2by1-YTfoIWFJLr0zF7JFtnSQ4tCeP0E_lUxC4ZoY7kRy5_6BsX6XxeJZiXFiWPE_n0FdYcV85RjO7RKPNx9yH1eg71K2q6qilShOTmyET3iJnIz9TI-Wkadf7Qr6nzEgfUzsxPzRLZqzkCnujqWfg_3EoElsHuPSVju_BCDemrT88ngO-kObK7yTvziGbSPJ93TlSc1qVofokd6DuAZZofxR56ec',
          currentStock: 2,
          maxStock: 8,
          statusText: 'Low Stock',
          statusColor: AppColors.tertiaryFixedDim,
        ),
        SizedBox(height: 24),
        _buildBookItem(
          title: 'Neural Architectures',
          author: 'Professor Marcus Chen',
          isbn: '978-0-12-345678-9',
          category: 'Science',
          imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBtVcQOlIaHLyq3ti0FxghcaaH86ggoKQfcKUiSevl_2NSwF_LLgZg9fBCTDd82AXjWQns2TNgGe60Wg_pcFAFc9fej1MDhkPOkM37TMRoLkOQ9vxcpADarhwcNpReYRnUgF_IMpHyyuXfBhmavF7eTAFLyAE0yUSgRX6qWNCnPH67gAJt9KpMNa4nvBGsu-U46F0JnpZtxlHn8ON9FpqUVTlLvnu7GMDEzHjKRHIC-_yc2ulYaHyDJujf0fxLxOFFVqI9FTjLYgTQ',
          currentStock: 0,
          maxStock: 12,
          statusText: 'Out of Stock',
          statusColor: AppColors.error,
        ),
      ],
    );
  }

  Widget _buildBookItem({
    required String title,
    required String author,
    required String isbn,
    required String category,
    required String imageUrl,
    required int currentStock,
    required int maxStock,
    required String statusText,
    required Color statusColor,
    Color badgeColor = AppColors.secondaryContainer,
    Color badgeTextColor = AppColors.onSecondaryContainer,
  }) {
    bool isDesktop = MediaQuery.of(context).size.width > 800;
    double progress = maxStock > 0 ? currentStock / maxStock : 0;

    Widget leftInfo = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image
        Container(
          width: 100,
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.outlineVariant.withAlpha(50)),
            image: DecorationImage(
              image: NetworkImage(imageUrl),
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(width: 24),
        // Main Details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: badgeColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      category.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        color: badgeTextColor,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Text(
                    'ISBN: $isbn',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                title,
                style: TextStyle(
                  fontFamily: 'Noto Serif',
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'By $author',
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: 16),
              // Stock info
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                   Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AVAILABLE STOCK',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: AppColors.outline,
                          letterSpacing: 1.0,
                        ),
                      ),
                      SizedBox(height: 6),
                      Row(
                        children: [
                          Container(
                            width: 80,
                            height: 6,
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                width: 80 * progress,
                                decoration: BoxDecoration(
                                  color: statusColor,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            '$currentStock/$maxStock',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(width: 24),
                  Container(width: 1, height: 32, color: AppColors.outlineVariant.withAlpha(80)),
                  SizedBox(width: 24),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(
                        'STATUS',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: AppColors.outline,
                          letterSpacing: 1.0,
                        ),
                      ),
                      SizedBox(height: 6),
                      Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: statusColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 6),
                          Text(
                            statusText,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: statusColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );

    Widget rightActions = Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton.icon(
          onPressed: () async {
            final result = await showDialog<bool>(
              context: context,
              builder: (context) => IssueBookDialog(
                title: title,
                author: author,
                imageUrl: imageUrl,
              ),
            );
            
            if (result == true && mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Volume "$title" issued successfully.'),
                  backgroundColor: AppColors.secondary,
                ),
              );
            }
          },
          icon: Icon(Icons.outbound, size: 18),
          label: Text('Issue', style: TextStyle(fontWeight: FontWeight.bold)),
          style: TextButton.styleFrom(
            backgroundColor: AppColors.secondaryContainer,
            foregroundColor: AppColors.secondary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        SizedBox(width: 8),
        TextButton.icon(
          onPressed: () {},
          icon: Icon(Icons.edit, size: 18),
          label: Text('Edit', style: TextStyle(fontWeight: FontWeight.bold)),
          style: TextButton.styleFrom(
            backgroundColor: AppColors.surfaceContainerLow,
            foregroundColor: AppColors.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        SizedBox(width: 8),
        TextButton.icon(
          onPressed: () {},
          icon: Icon(Icons.delete, size: 18),
          label: Text('Delete', style: TextStyle(fontWeight: FontWeight.bold)),
          style: TextButton.styleFrom(
            backgroundColor: AppColors.surfaceContainerLow,
            foregroundColor: AppColors.error,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
      ],
    );

    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
            blurRadius: 30,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: leftInfo),
                SizedBox(width: 24),
                rightActions,
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                leftInfo,
                SizedBox(height: 24),
                rightActions,
              ],
            ),
    );
  }

  Widget _buildPagination() {
    Widget pageButton(String txt, {bool active = false}) {
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: active ? AppColors.primary : AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(8),
        ),
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(8),
          child: Center(
            child: Text(
              txt,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: active ? Colors.white : AppColors.primary,
              ),
            ),
          ),
        ),
      );
    }

    Widget iconButton(IconData icon) {
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(8),
        ),
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(8),
          child: Center(
            child: Icon(icon, color: AppColors.outline),
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        iconButton(Icons.chevron_left),
        pageButton('1', active: true),
        pageButton('2'),
        pageButton('3'),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Text('...', style: TextStyle(color: AppColors.outline, fontWeight: FontWeight.bold)),
        ),
        pageButton('12'),
        iconButton(Icons.chevron_right),
      ],
    );
  }

  Widget _buildBottomNavbar() {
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
          if (index == 0) {
            Navigator.pop(context);
          }
        },
        currentIndex: 1, // Inventory selected
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: 'DASHBOARD',
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(Icons.library_books, color: AppColors.surface),
            ),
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
