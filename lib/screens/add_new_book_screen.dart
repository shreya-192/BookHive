import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class AddNewBookScreen extends StatefulWidget {
  const AddNewBookScreen({super.key});

  @override
  State<AddNewBookScreen> createState() => _AddNewBookScreenState();
}

class _AddNewBookScreenState extends State<AddNewBookScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();
  final TextEditingController _isbnController = TextEditingController();
  final TextEditingController _qtyController = TextEditingController(text: '1');
  final TextEditingController _descController = TextEditingController();
  
  String? _selectedCategory;

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _isbnController.dispose();
    _qtyController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _onSaveBook() {
    if (_formKey.currentState?.validate() ?? false) {
      final messenger = ScaffoldMessenger.of(context);
      final navigator = Navigator.of(context);
      
      messenger.showSnackBar(
        SnackBar(content: Text('Book saved successfully!')),
      );
      Future.delayed(Duration(milliseconds: 500), () {
        if (mounted) navigator.pop();
      });
    }
  }

  void _onScanBarcode() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Scanning barcode...')),
    );
  }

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
              LayoutBuilder(
                builder: (context, constraints) {
                  bool isDesktop = constraints.maxWidth > 800;
                  if (isDesktop) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 4, child: _buildLeftColumn()),
                        SizedBox(width: 32),
                        Expanded(flex: 8, child: _buildRightColumnForm()),
                      ],
                    );
                  } else {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLeftColumn(),
                        SizedBox(height: 32),
                        _buildRightColumnForm(),
                      ],
                    );
                  }
                },
              ),
              SizedBox(height: 80), // bottom nav padding
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavbar(),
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
                  SizedBox(width: 16),
                ],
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

  Widget _buildHeroSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CURATORIAL DATABASE',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 2.0,
            color: AppColors.secondary,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Catalog New Acquisition',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontSize: 40,
            height: 1.1,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: 16),
        Text(
          'Detailed indexing of new scholarly materials. Ensure all bibliographic metadata aligns with the library\'s archival standards.',
          style: TextStyle(fontSize: 18, color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildLeftColumn() {
    return Column(
      children: [
        // Cover Upload Dropzone
        Container(
          width: double.infinity,
          height: 300,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.outlineVariant,
              width: 2,
              style: BorderStyle.none, // We'd use a custom dotted border package for strict exactness, but a standard grey border is fine
            ),
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Opening file picker...')),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                alignment: Alignment.center,
                children: [
                   // Decorative background
                   Opacity(
                    opacity: 0.1,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuA4Olcp8us4lc2CRwYHrkV1dN1nzZZfzFKIVOvoYrZXlLHO5x6amPnds120wWQ1LeqCYR_jYYKiBo2vyF7t0wCLRCqElYlkmo_0_xnT4T423d7cr-Cgtbu9qZWYVEzYMLbhDvb154u_kZJU8HtRoLVdGXB5TTjOsp_pc_pFWIEdpTGVvsRTn4z2QDj21M8ZhdxO16uvTWfoxs-ISvQF2_vRgRxVqvjDJS-9zK4_kaswUG4O-OG-O8iwGwGLxX4fAZOStL8uxikfsG0',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_a_photo, size: 48, color: AppColors.secondary),
                      SizedBox(height: 16),
                      Text(
                        'Upload Cover Art',
                        style: TextStyle(
                          fontFamily: 'Noto Serif',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'HIGH RESOLUTION JPG/PNG',
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 1.0,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 24),
        // Quick Scan Box
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.primaryContainer,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 24,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.qr_code_scanner, color: AppColors.tertiaryFixedDim),
                  SizedBox(width: 12),
                  Text(
                    'Quick Scan',
                    style: TextStyle(
                      fontFamily: 'Noto Serif',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Text(
                'Use the curator\'s optical scanner to automatically populate ISBN and catalog metadata.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withAlpha(204),
                  height: 1.5,
                ),
              ),
              SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _onScanBarcode,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.tertiaryFixedDim,
                    foregroundColor: Color(0xFF2E1F00), // tertiary container color approx
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text('SCAN BARCODE', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRightColumnForm() {
    return Container(
      padding: EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
           BoxShadow(
            color: Colors.black12,
            blurRadius: 48,
            offset: Offset(0, 24),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFieldGroup(
              label: 'Book Title',
              child: _buildTextField(
                controller: _titleController,
                placeholder: 'e.g. The Architecture of Renaissance Venice',
                isTitle: true,
              ),
            ),
            SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, constraints) {
                bool isDesktop = constraints.maxWidth > 600;
                if (isDesktop) {
                  return Row(
                    children: [
                      Expanded(
                        child: _buildFieldGroup(
                          label: 'Author / Editor',
                          child: _buildTextField(controller: _authorController, placeholder: 'Full Name'),
                        ),
                      ),
                      SizedBox(width: 24),
                      Expanded(
                        child: _buildFieldGroup(
                          label: 'ISBN-13',
                          child: _buildTextField(controller: _isbnController, placeholder: '978-...'),
                        ),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildFieldGroup(
                        label: 'Author / Editor',
                        child: _buildTextField(controller: _authorController, placeholder: 'Full Name'),
                      ),
                      SizedBox(height: 24),
                      _buildFieldGroup(
                        label: 'ISBN-13',
                        child: _buildTextField(controller: _isbnController, placeholder: '978-...'),
                      ),
                    ],
                  );
                }
              },
            ),
            SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, constraints) {
                bool isDesktop = constraints.maxWidth > 600;
                if (isDesktop) {
                  return Row(
                    children: [
                      Expanded(
                        child: _buildFieldGroup(
                          label: 'Category',
                          child: _buildDropdown(),
                        ),
                      ),
                      SizedBox(width: 24),
                      Expanded(
                        child: _buildFieldGroup(
                          label: 'Inventory Quantity',
                          child: _buildTextField(
                            controller: _qtyController,
                            placeholder: '1',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                       _buildFieldGroup(
                        label: 'Category',
                        child: _buildDropdown(),
                      ),
                      SizedBox(height: 24),
                      _buildFieldGroup(
                        label: 'Inventory Quantity',
                        child: _buildTextField(
                          controller: _qtyController,
                          placeholder: '1',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  );
                }
              },
            ),
            SizedBox(height: 24),
            _buildFieldGroup(
              label: 'Scholarly Description / Abstract',
              child: _buildTextField(
                controller: _descController,
                placeholder: 'Provide a detailed summary of the work\'s contents, significance, and archival notes...',
                maxLines: 6,
              ),
            ),
            SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    _formKey.currentState?.reset();
                    Navigator.pop(context);
                  },
                  child: Text(
                    'DISCARD DRAFT',
                    style: TextStyle(
                      color: AppColors.onSurfaceVariant,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
                SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: _onSaveBook,
                  icon: Icon(Icons.save),
                  label: Text('SAVE BOOK', style: TextStyle(letterSpacing: 1.0)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFieldGroup({required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 2.0,
            color: AppColors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 8),
        child,
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String placeholder,
    bool isTitle = false,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: TextStyle(
        fontFamily: isTitle ? 'Noto Serif' : null,
        fontSize: isTitle ? 20 : 16,
        color: AppColors.primary,
        fontWeight: isTitle ? FontWeight.w600 : FontWeight.normal,
      ),
      decoration: InputDecoration(
        hintText: placeholder,
        hintStyle: TextStyle(
          fontFamily: isTitle ? 'Noto Serif' : null,
          color: AppColors.onSurfaceVariant.withAlpha(128),
        ),
        filled: true,
        fillColor: AppColors.surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.secondary, width: 2),
        ),
        contentPadding: EdgeInsets.all(16),
      ),
    );
  }

  Widget _buildDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedCategory,
      items: [
        DropdownMenuItem(value: 'Humanities & Arts', child: Text('Humanities & Arts')),
        DropdownMenuItem(value: 'Social Sciences', child: Text('Social Sciences')),
        DropdownMenuItem(value: 'Natural Sciences', child: Text('Natural Sciences')),
        DropdownMenuItem(value: 'Rare Manuscripts', child: Text('Rare Manuscripts')),
        DropdownMenuItem(value: 'Periodicals', child: Text('Periodicals')),
      ],
      onChanged: (val) {
        setState(() {
          _selectedCategory = val;
        });
      },
      style: TextStyle(fontSize: 16, color: AppColors.primary),
      decoration: InputDecoration(
        hintText: 'Select a Discipline',
        hintStyle: TextStyle(color: AppColors.onSurfaceVariant.withAlpha(128)),
        filled: true,
        fillColor: AppColors.surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.secondary, width: 2),
        ),
        contentPadding: EdgeInsets.all(16),
      ),
      icon: Icon(Icons.expand_more, color: AppColors.onSurfaceVariant),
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
        currentIndex: 1, // Inventory visually selected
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
