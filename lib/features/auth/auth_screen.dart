import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/widgets.dart';

class AuthScreen extends StatefulWidget {
  final VoidCallback onEnterApp;
  const AuthScreen({super.key, required this.onEnterApp});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> with SingleTickerProviderStateMixin {
  bool _isLogin = true;
  bool _loading = false;
  bool _obscure = true;
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController(text: 'jordan@samarket.cm');
  final _passCtrl = TextEditingController(text: '••••••••');
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose(); _passCtrl.dispose();
    _nameCtrl.dispose(); _phoneCtrl.dispose();
    super.dispose();
  }

  void _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1400));
    if (mounted) { setState(() => _loading = false); widget.onEnterApp(); }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          // Background decoration
          Positioned(
            top: -60, right: -60,
            child: Container(
              width: 220, height: 220,
              decoration: BoxDecoration(
                color: AppColors.orange.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -80, left: -80,
            child: Container(
              width: 280, height: 280,
              decoration: BoxDecoration(
                color: AppColors.blue.withOpacity(0.06),
                shape: BoxShape.circle,
              ),
            ),
          ),
          // Content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 32),
                    // Logo
                    Row(children: [
                      Container(
                        width: 44, height: 44,
                        decoration: BoxDecoration(color: AppColors.dark, borderRadius: BorderRadius.circular(12)),
                        child: const Center(child: Text('S', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900))),
                      ),
                      const SizedBox(width: 12),
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('SAMARKET', style: GoogleFonts.orbitron(fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 2)),
                        const Text('Super App Commerce & Services', style: TextStyle(fontSize: 11, color: AppColors.muted, fontWeight: FontWeight.w500)),
                      ]),
                    ]).animate().fadeIn(duration: 500.ms).slideX(begin: -0.1, end: 0),

                    const SizedBox(height: 48),

                    // Title
                    Text(
                      _isLogin ? 'Bon retour 👋' : 'Créer un compte',
                      style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800, height: 1.2),
                    ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2, end: 0),

                    const SizedBox(height: 8),
                    Text(
                      _isLogin ? 'Connectez-vous à votre compte Samarket' : 'Rejoignez des milliers d\'utilisateurs actifs',
                      style: const TextStyle(fontSize: 15, color: AppColors.muted, height: 1.5),
                    ).animate().fadeIn(delay: 150.ms),

                    const SizedBox(height: 36),

                    // Fields
                    ..._buildFields(),

                    const SizedBox(height: 28),

                    // Submit
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: _loading
                          ? Container(
                              width: double.infinity, height: 52,
                              decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(12)),
                              child: const Center(child: SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))),
                            )
                          : PrimaryButton(label: _isLogin ? 'Se connecter' : 'Créer mon compte', onTap: _submit),
                    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0),

                    const SizedBox(height: 24),

                    // Toggle
                    Center(
                      child: GestureDetector(
                        onTap: () => setState(() => _isLogin = !_isLogin),
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(fontSize: 14, color: AppColors.muted),
                            children: [
                              TextSpan(text: _isLogin ? 'Pas encore de compte ? ' : 'Déjà un compte ? '),
                              TextSpan(
                                text: _isLogin ? 'S\'inscrire' : 'Se connecter',
                                style: const TextStyle(color: AppColors.orange, fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ).animate().fadeIn(delay: 500.ms),

                    const SizedBox(height: 16),

                    // Quick login hint
                    if (_isLogin) Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(color: AppColors.greenSoft, borderRadius: BorderRadius.circular(10)),
                        child: const Text('💡 Les champs sont pré-remplis pour le test', style: TextStyle(fontSize: 12, color: Color(0xFF079C5F), fontWeight: FontWeight.w600)),
                      ),
                    ).animate().fadeIn(delay: 600.ms),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildFields() {
    final fields = <Widget>[];
    int delay = 200;

    if (!_isLogin) {
      fields.add(AppInput(
        label: 'Nom complet', hint: 'Jean Dupont', controller: _nameCtrl,
        validator: (v) => (v?.isEmpty ?? true) ? 'Champ requis' : null,
      ).animate().fadeIn(delay: Duration(milliseconds: delay)).slideY(begin: 0.15, end: 0));
      fields.add(const SizedBox(height: 16));
      delay += 50;

      fields.add(AppInput(
        label: 'Téléphone', hint: '+237 6XX XXX XXX', controller: _phoneCtrl,
        keyboardType: TextInputType.phone,
        validator: (v) => (v?.isEmpty ?? true) ? 'Champ requis' : null,
      ).animate().fadeIn(delay: Duration(milliseconds: delay)).slideY(begin: 0.15, end: 0));
      fields.add(const SizedBox(height: 16));
      delay += 50;
    }

    fields.add(AppInput(
      label: 'Email', hint: 'vous@example.com', controller: _emailCtrl,
      keyboardType: TextInputType.emailAddress,
      validator: (v) => (v?.isEmpty ?? true) ? 'Email requis' : null,
    ).animate().fadeIn(delay: Duration(milliseconds: delay)).slideY(begin: 0.15, end: 0));
    fields.add(const SizedBox(height: 16));
    delay += 50;

    fields.add(AppInput(
      label: 'Mot de passe', hint: '••••••••', controller: _passCtrl,
      obscure: _obscure,
      validator: (v) => (v?.isEmpty ?? true) ? 'Mot de passe requis' : null,
      suffix: GestureDetector(
        onTap: () => setState(() => _obscure = !_obscure),
        child: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: AppColors.muted2, size: 20),
      ),
    ).animate().fadeIn(delay: Duration(milliseconds: delay)).slideY(begin: 0.15, end: 0));

    if (_isLogin) {
      fields.add(const SizedBox(height: 12));
      fields.add(Align(
        alignment: Alignment.centerRight,
        child: Text('Mot de passe oublié ?', style: const TextStyle(fontSize: 13, color: AppColors.orange, fontWeight: FontWeight.w700)),
      ));
    }

    return fields;
  }
}
