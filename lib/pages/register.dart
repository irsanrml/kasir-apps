import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tugas5/colors.dart';
import 'package:tugas5/components/components.dart';
import 'package:tugas5/pages/login.dart';
import 'package:tugas5/pages/main.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isAccept = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar')),
      body: Form(
        key: _formKey,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    HeadingText(
                      text: 'Selamat Datang',
                      color: AppColors.primary,
                    ),
                    RegulerText(
                      text: 'Hi, Silahkan daftar akun terlebih dahulu',
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                SizedBox(
                  height: 165,
                  child: Image.asset(
                    'assets/images/register.png',
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(height: 24),

                RegulerFormInput(
                  controller: nameController,
                  hintText: 'Nama',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama tidak boleh kosong!';
                    } else if (value.trim().length < 3) {
                      return 'Nama minimal 3 karakter!';
                    }
                    return null;
                  },
                ),

                RegulerFormInput(
                  controller: emailController,
                  hintText: 'Email',
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email tidak boleh kosong!';
                    } else if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                        .hasMatch(value.trim())) {
                      return 'Format email tidak valid!';
                    }
                    return null;
                  },
                ),

                PasswordFormInput(
                  controller: passwordController,
                  hintText: 'Password',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password tidak boleh kosong!';
                    } else if (value.length < 6) {
                      return 'Password minimal 6 karakter!';
                    }
                    return null;
                  },
                ),

                Row(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: isAccept,
                      onChanged: (value) {
                        setState(() {
                          isAccept = value ?? false;
                        });
                      },
                    ),

                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: AppColors.black,
                          ),
                          children: [
                            const TextSpan(
                              text: 'Dengan menekan daftar anda setuju dengan ',
                            ),

                            TextSpan(
                              text: 'Syarat dan Kebijakan',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  // Aksi membuka syarat dan kebijakan
                                },
                            ),

                            const TextSpan(text: ' kami'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        if (!isAccept) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Silakan setujui Syarat dan Kebijakan terlebih dahulu!',
                              ),
                            ),
                          );
                          return;
                        }

                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => MainPage()),
                          (_) => false,
                        );
                      }
                    },
                    child: const Text('Daftar'),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: 'Sudah punya akun? ',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppColors.black,
                      ),
                      children: [
                        TextSpan(
                          text: 'Masuk',
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => LoginPage()),
                              );
                            },
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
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
