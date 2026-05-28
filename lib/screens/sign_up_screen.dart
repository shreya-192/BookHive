import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../utils/app_colors.dart';
import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _supabase = Supabase.instance.client;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreeToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 800) {
            return _buildDesktopLayout();
          } else {
            return _buildMobileLayout();
          }
        },
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1100, maxHeight: 800),
        margin: const EdgeInsets.all(48),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryContainer.withAlpha(30),
              blurRadius: 48,
              offset: const Offset(0, 24),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(flex: 7, child: _buildImageSide()),
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(56.0),
                child: SingleChildScrollView(child: _buildFormSide()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildMobileHeader(),
              const SizedBox(height: 32),
              _buildFormSide(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileHeader() {
    return Column(
      children: [
        Icon(Icons.person_add_alt_1, color: AppColors.primary, size: 56),
        const SizedBox(height: 8),
        Text(
          'Join the Circle',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildImageSide() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondaryContainer,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          bottomLeft: Radius.circular(24),
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 0.4,
            child: Image.network(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuAnI1WjT-2-5-uW-n-X8-Y-O-I-Y-v-v-nW-U-e-l-v-k-z-I-v-X-o-x-7-u-s-I-b-R-X-j-Q-S-U-T-f-b-N-E-o-b-m-c-6-L-S-e-c-J-1-L-V-E-U-R-0-6-x-8-h-j-x-Y-7-U-m-F-f-5-O-T-z-U-Q-T-2-0-3-o-V-G-s-1-t-w-f-i-9-j-F-i-t-C-h-1-8-W-B-C-l-d-Z-i-A-o-j-Q-E-l-K-A-E-A-u-N-o-2-8-W-n-g-U-Y-6-l-6-S-M-I-J-n-2-o-S-E-t-T-F-Q-c-H-Y-m-i-2-k-o-Z-l-7-7-Q-I-5-S-o-V-o-N-V-t-j-I-d-R-X-0-k-0-L-d-2-s-Q-6-i-G-i-W-K-8-T-y-U-u-Z-i-L-W-9-I-P-u-9-b-W-V-R-t-H-P-V-l-s-j-4-Y-s-K-V-d-r-u-e-u-l-f-s-y-F-U',
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(48.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.history_edu,
                      color: AppColors.tertiaryFixedDim,
                      size: 40,
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Become a Scholar',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 32,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Text(
                  '"Registration is the first step toward the preservation of knowledge."',
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  height: 4,
                  width: 80,
                  decoration: BoxDecoration(
                    color: AppColors.tertiaryFixedDim,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'ACCESS THE GLOBAL REPOSITORY',
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 1.2,
                    color: Colors.white.withAlpha(178),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormSide() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Register Account',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: AppColors.onSurface,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Create your scholarly credentials to explore the archives.',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 32),

        // Full Name
        _buildLabel('FULL NAME'),
        _buildTextField(hint: 'e.g. Julian Vane', icon: Icons.badge_outlined, controller: _nameController),
        const SizedBox(height: 24),

        // Email / ID
        _buildLabel('STUDENT ID OR EMAIL'),
        _buildTextField(hint: 'e.g. STU-2024-001', icon: Icons.person_outline, controller: _emailController),
        const SizedBox(height: 24),

        // Password
        _buildLabel('PASSWORD'),
        _buildPasswordField(
          hint: '••••••••',
          obscure: _obscurePassword,
          onToggle: () => setState(() => _obscurePassword = !_obscurePassword),
          controller: _passwordController,
        ),
        const SizedBox(height: 24),

        // Confirm Password
        _buildLabel('CONFIRM PASSWORD'),
        _buildPasswordField(
          hint: '••••••••',
          obscure: _obscureConfirmPassword,
          onToggle: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
          controller: _confirmPasswordController,
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            Checkbox(
              value: _agreeToTerms,
              activeColor: AppColors.secondary,
              onChanged: (val) {
                if (val != null) setState(() => _agreeToTerms = val);
              },
            ),
            Expanded(
              child: Text(
                'I agree to the Library Terms & Scholarly Conduct',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        _buildSignUpButton(),
        const SizedBox(height: 32),

        _buildFooterLink(),
      ],
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.onSurfaceVariant,
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  Widget _buildTextField({required String hint, required IconData icon, required TextEditingController controller}) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.outline.withAlpha(153)),
        prefixIcon: Icon(icon, color: AppColors.outline),
        filled: true,
        fillColor: AppColors.surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppColors.secondary,
            width: 2,
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField({required String hint, required bool obscure, required VoidCallback onToggle, required TextEditingController controller}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.outline.withAlpha(153)),
        prefixIcon: Icon(Icons.lock_outline, color: AppColors.outline),
        suffixIcon: IconButton(
          icon: Icon(
            obscure ? Icons.visibility : Icons.visibility_off,
            color: AppColors.outline,
          ),
          onPressed: onToggle,
        ),
        filled: true,
        fillColor: AppColors.surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppColors.secondary,
            width: 2,
          ),
        ),
      ),
    );
  }

  Widget _buildSignUpButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.scholarlyGradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withAlpha(25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () async {
          if (!_agreeToTerms) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Please agree to the terms.')),
            );
            return;
          }
          
          if (_passwordController.text != _confirmPasswordController.text) {
             ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Passwords do not match.')),
            );
            return;
          }

          try {
            await _supabase.auth.signUp(
              email: _emailController.text,
              password: _passwordController.text,
              data: {'full_name': _nameController.text},
            );
            
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Registration successful! Please verify your email.')),
              );
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
            }
          } catch (e) {
             if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Registration failed: $e')),
              );
            }
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Create Account',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.onPrimary,
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.how_to_reg, color: AppColors.onPrimary, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterLink() {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          "Already have an account?",
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: AppColors.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: 4),
        GestureDetector(
          onTap: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
          },
          child: Text(
            'Sign In',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.secondary,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
