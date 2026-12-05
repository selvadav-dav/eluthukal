import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/terms_content.dart';
import '../../services/terms_service.dart';
import '../../theme/app_colors.dart';
import '../../widgets/bouncy_button.dart';
import '../../widgets/kid_scaffold_background.dart';
import 'legal_document_screen.dart';

/// First screen on a fresh install: the user must accept the Terms &
/// Conditions and the Privacy Policy before using the app.
class TermsAcceptanceScreen extends StatefulWidget {
  final VoidCallback onAccepted;

  const TermsAcceptanceScreen({super.key, required this.onAccepted});

  @override
  State<TermsAcceptanceScreen> createState() => _TermsAcceptanceScreenState();
}

class _TermsAcceptanceScreenState extends State<TermsAcceptanceScreen> {
  bool _acceptTerms = false;
  bool _acceptPrivacy = false;
  bool _saving = false;

  late final TapGestureRecognizer _termsTap = TapGestureRecognizer()
    ..onTap = () => _openDocument(
          title: 'Terms & Conditions',
          header: termsTitle,
          meta: termsMeta,
          tamilNoteTitle: termsTamilNoteTitle,
          tamilNote: termsTamilNote,
          sections: termsSections,
        );

  late final TapGestureRecognizer _privacyTap = TapGestureRecognizer()
    ..onTap = () => _openDocument(
          title: 'Privacy Policy',
          header: privacyTitle,
          meta: privacyMeta,
          tamilNoteTitle: privacyTamilNoteTitle,
          tamilNote: privacyTamilNote,
          sections: privacySections,
        );

  bool get _canContinue => _acceptTerms && _acceptPrivacy && !_saving;

  @override
  void dispose() {
    _termsTap.dispose();
    _privacyTap.dispose();
    super.dispose();
  }

  Future<void> _onContinue() async {
    if (!_canContinue) return;
    setState(() => _saving = true);
    await TermsService.instance.accept();
    if (!mounted) return;
    widget.onAccepted();
  }

  void _openDocument({
    required String title,
    required String header,
    String? meta,
    String? tamilNoteTitle,
    String? tamilNote,
    required List<LegalSection> sections,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => LegalDocumentScreen(
          title: title,
          header: header,
          meta: meta,
          tamilNoteTitle: tamilNoteTitle,
          tamilNote: tamilNote,
          sections: sections,
        ),
      ),
    );
  }

  Widget _checkboxRow({
    required bool value,
    required ValueChanged<bool> onChanged,
    required String prefix,
    required String linkText,
    required TapGestureRecognizer linkTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Checkbox(
              value: value,
              onChanged: (v) => onChanged(v ?? false),
              activeColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            Expanded(
              child: Text.rich(
                TextSpan(
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                  children: [
                    TextSpan(text: prefix),
                    TextSpan(
                      text: linkText,
                      recognizer: linkTap,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w800,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KidScaffoldBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight - 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Logo
                        Container(
                          width: 110,
                          height: 110,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.25),
                                blurRadius: 22,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(28),
                            child: Image.asset(
                              'assets/images/app_logo.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),

                        // App name
                        Text(
                          'DEVI TAMIL',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.catamaran(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: AppColors.primary,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Checkboxes
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.04),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              _checkboxRow(
                                value: _acceptTerms,
                                onChanged: (v) => setState(() => _acceptTerms = v),
                                // Age / parental confirmation (Terms 2.2-2.3, Privacy Policy 5.2)
                                prefix: 'I am 18 or older, or the parent/legal '
                                    'guardian of the learner, and I accept the ',
                                linkText: 'Terms and Conditions',
                                linkTap: _termsTap,
                              ),
                              _checkboxRow(
                                value: _acceptPrivacy,
                                onChanged: (v) => setState(() => _acceptPrivacy = v),
                                prefix: 'I accept the ',
                                linkText: 'Privacy Policy',
                                linkTap: _privacyTap,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),

                        // Continue button
                        BouncyButton(
                          onPressed: _canContinue ? _onContinue : null,
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 200),
                            opacity: _canContinue ? 1 : 0.45,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFFFF9F1C), Color(0xFFFF5400)],
                                ),
                                borderRadius: BorderRadius.circular(26),
                                boxShadow: _canContinue
                                    ? [
                                        BoxShadow(
                                          color: const Color(0xFFFF5400).withValues(alpha: 0.35),
                                          blurRadius: 14,
                                          offset: const Offset(0, 5),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: _saving
                                  ? const Center(
                                      child: SizedBox(
                                        width: 22,
                                        height: 22,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.5,
                                          color: Colors.white,
                                        ),
                                      ),
                                    )
                                  : const Text(
                                      'Continue',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w900,
                                        color: Colors.white,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
