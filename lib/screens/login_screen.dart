import 'dart:ui';
import 'dart:async';
import 'package:flutter/material.dart';
import '../screens/article_feed.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  bool _toggle = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      setState(() => _toggle = !_toggle);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _loading = false);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => ArticleFeed(articles: [])),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Scaffold(
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          // Animated gradient background
          AnimatedContainer(
            duration: const Duration(seconds: 3),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  c.primary.withOpacity(_toggle ? 0.1 : 0.2),
                  c.secondary.withOpacity(_toggle ? 0.2 : 0.1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // Animated circles and squares
          AnimatedPositioned(
            duration: const Duration(seconds: 3),
            curve: Curves.easeInOut,
            top: _toggle ? -40 : -60,
            left: _toggle ? -40 : -60,
            child: _Circle(size: 180, color: c.primary.withOpacity(0.2)),
          ),
          AnimatedPositioned(
            duration: const Duration(seconds: 3),
            curve: Curves.easeInOut,
            bottom: _toggle ? -50 : -80,
            right: _toggle ? -50 : -80,
            child: _Circle(size: 200, color: c.secondary.withOpacity(0.2)),
          ),
          AnimatedPositioned(
            duration: const Duration(seconds: 3),
            curve: Curves.easeInOut,
            top: _toggle ? 30 : 40,
            right: _toggle ? -10 : -30,
            child: _Square(size: 60, color: c.primary.withOpacity(0.1)),
          ),
          AnimatedPositioned(
            duration: const Duration(seconds: 3),
            curve: Curves.easeInOut,
            bottom: _toggle ? 80 : 100,
            left: _toggle ? -10 : -20,
            child: Transform.rotate(
              angle: _toggle ? 0.2 : -0.2,
              child: _Square(size: 50, color: c.secondary.withOpacity(0.1)),
            ),
          ),
          // Login form
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(maxWidth: 400),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 40),
                    decoration: BoxDecoration(
                      color: c.surface.withOpacity(0.35),
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(
                          color: c.onSurface.withOpacity(0.1), width: 1.5),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset('assets/logo.png', width: 80, height: 80),
                        const SizedBox(height: 16),
                        Text('Bem-vindo de volta',
                            style: TextStyle(
                                color: c.onSurface,
                                fontSize: 26,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 32),
                        Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              _field(
                                  hint: 'Email',
                                  icon: Icons.email_outlined,
                                  controller: _emailController,
                                  validator: (v) {
                                    if (v?.isEmpty ?? true) return 'Informe seu e-mail';
                                    final re = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+\$');
                                    if (!re.hasMatch(v!)) return 'E-mail inválido';
                                    return null;
                                  }),
                              const SizedBox(height: 16),
                              _field(
                                  hint: 'Senha',
                                  icon: Icons.lock_outline,
                                  controller: _passwordController,
                                  obscure: _obscure,
                                  suffix: IconButton(
                                      icon: Icon(_obscure
                                          ? Icons.visibility
                                          : Icons.visibility_off),
                                      onPressed: () => setState(
                                          () => _obscure = !_obscure)),
                                  validator: (v) {
                                    if (v?.isEmpty ?? true) return 'Informe sua senha';
                                    if (v!.length < 6) return 'Mínimo 6 caracteres';
                                    return null;
                                  }),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: c.primary,
                                foregroundColor: c.onPrimary,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16)),
                                elevation: 6),
                            onPressed: _loading ? null : _submit,
                            child: _loading
                                ? SizedBox(
                                    height: 24,
                                    width: 24,
                                    child: CircularProgressIndicator(
                                        color: c.onPrimary, strokeWidth: 2))
                                : const Text('Entrar',
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold)),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('Não tem conta?'),
                            TextButton(
                                onPressed: () {},
                                child: Text('Registrar',
                                    style: TextStyle(color: c.primary)))
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field({
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    bool obscure = false,
    Widget? suffix,
    String? Function(String?)? validator,
  }) {
    final c = Theme.of(context).colorScheme;
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: c.primary),
        suffixIcon: suffix,
        filled: true,
        fillColor: Colors.white.withOpacity(0.15),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none),
      ),
      style: TextStyle(color: c.onSurface),
      validator: validator,
    );
  }
}

class _Circle extends StatelessWidget {
  final double size;
  final Color color;
  const _Circle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) => Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle));
}

class _Square extends StatelessWidget {
  final double size;
  final Color color;
  const _Square({required this.size, required this.color});

  @override
  Widget build(BuildContext context) => Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
          color: color, borderRadius: BorderRadius.circular(8)));
}