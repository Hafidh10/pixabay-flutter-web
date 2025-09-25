import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:http/http.dart' as http;
import 'package:responsive_pixabay_flutter_web_app/utils/size/size.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/theme/constantThemes/colors.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/theme/spacing_style.dart';

class ProfileDesktopTablet extends StatefulWidget {
  const ProfileDesktopTablet({super.key});

  @override
  State<ProfileDesktopTablet> createState() => _ProfileDesktopTabletState();
}

class _ProfileDesktopTabletState extends State<ProfileDesktopTablet> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  String? _favoriteCategory;
  bool _isSubmitting = false;

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final response = await http.post(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({
        'email': _emailController.text,
        'fullName': _fullNameController.text,
        'favoriteCategory': _favoriteCategory,
        'password': _passwordController.text,
      }),
    );

    setState(() => _isSubmitting = false);

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      final id = data['id'];
      if (mounted) {
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Success'),
            content: Text('Profile submitted! Returned ID: $id'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } else {
      if (mounted) {
        showDialog(
          context: context,
          builder: (ctx) => const AlertDialog(
            title: Text('Error'),
            content: Text('Failed to submit profile. Please try again.'),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _fullNameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 550,
        child: SingleChildScrollView(
          child: Container(
            padding: AppSpacingStyle.paddingWithAppBarHeight,
            decoration: BoxDecoration(
              color: SkiiveColors.light,
              borderRadius: BorderRadius.circular(ScreenSize.cardRadiusLg),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Image(
                          width: 80,
                          height: 80,
                          image: AssetImage(
                              'assets/images/pixabay-logo-png-transparent.png')),
                      const SizedBox(height: ScreenSize.spaceBtwSections),
                      Text('Welcome',
                          style: Theme.of(context).textTheme.headlineMedium),
                      const SizedBox(height: ScreenSize.sm),
                      Text(
                          'Discover desirable number of quality images and protraits',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),

                // Form
                Form(
                  key: _formKey,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: ScreenSize.spaceBtwSections),
                    child: Column(
                      children: [
                        // Email
                        TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Iconsax.direct_right),
                            labelText: 'Email',
                          ),
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Email is required';
                            }
                            final emailRegex =
                                RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                            if (!emailRegex.hasMatch(value)) {
                              return 'Enter a valid email';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: ScreenSize.spaceBtwInputFields),

                        // Full Name
                        TextFormField(
                          controller: _fullNameController,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Iconsax.user),
                            labelText: 'Full Name',
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Full Name is required';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: ScreenSize.spaceBtwInputFields),

                        // Favorite Category Dropdown
                        DropdownButtonFormField<String>(
                          value: _favoriteCategory,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Iconsax.category),
                            labelText: 'Favorite Category',
                          ),
                          items: const [
                            DropdownMenuItem(
                                value: 'Nature', child: Text('Nature')),
                            DropdownMenuItem(
                                value: 'Technology', child: Text('Technology')),
                            DropdownMenuItem(
                                value: 'People', child: Text('People')),
                            DropdownMenuItem(
                                value: 'Animals', child: Text('Animals')),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _favoriteCategory = value;
                            });
                          },
                          validator: (value) =>
                              value == null ? 'Please select a category' : null,
                        ),
                        const SizedBox(height: ScreenSize.spaceBtwInputFields),

                        // Password
                        TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Iconsax.password_check),
                            labelText: 'Password',
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Password is required';
                            }
                            if (value.length < 6) {
                              return 'Password must be at least 6 characters';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: ScreenSize.spaceBtwInputFields),

                        // Confirm Password
                        TextFormField(
                          controller: _confirmPasswordController,
                          obscureText: true,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Iconsax.password_check),
                            labelText: 'Confirm Password',
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please confirm your password';
                            }
                            if (value != _passwordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: ScreenSize.spaceBtwInputFields),

                        // Submit Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _isSubmitting ? null : _submitForm,
                            child: _isSubmitting
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text('Submit'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
