import 'package:flutter/material.dart';

import '../screens/auth/login_screen.dart';
import '../services/auth_service.dart';
import '../services/language_service.dart';
import '../services/progress_service.dart';

/// Account deletion flow (Google Play requirement; Privacy Policy clause 8.3).
///
/// Asks the parent/user to type DELETE (a simple parental gate so a child
/// can't do it by accident), deletes the account on the server, then
/// returns to the login screen.
Future<void> showDeleteAccountFlow(
  BuildContext context, {
  required AuthService authService,
  required ProgressService progressService,
}) async {
  final isEn = LanguageService.instance.isEnglish;
  final controller = TextEditingController();

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setDialogState) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(
          isEn ? 'Delete account permanently?' : 'கணக்கை நிரந்தரமாக நீக்கவா?',
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isEn
                  ? 'The account, learning progress, stars and quiz results '
                      'will be permanently deleted. This cannot be undone.\n\n'
                      'Parent / account holder: type DELETE to confirm.'
                  : 'கணக்கு, கற்றல் முன்னேற்றம், நட்சத்திரங்கள், வினாடி வினா '
                      'முடிவுகள் அனைத்தும் நிரந்தரமாக நீக்கப்படும். இதை மீட்க '
                      'முடியாது.\n\nபெற்றோர் / கணக்கு உரிமையாளர் உறுதிப்படுத்த '
                      'DELETE என தட்டச்சு செய்யவும்.',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              autofocus: true,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                hintText: 'DELETE',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setDialogState(() {}),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(isEn ? 'Cancel' : 'வேண்டாம்'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE53E3E),
              foregroundColor: Colors.white,
            ),
            onPressed: controller.text.trim().toUpperCase() == 'DELETE'
                ? () => Navigator.pop(ctx, true)
                : null,
            child: Text(isEn ? 'Delete' : 'நீக்கு'),
          ),
        ],
      ),
    ),
  );
  controller.dispose();
  if (confirmed != true || !context.mounted) return;

  final error = await authService.deleteAccount();
  if (!context.mounted) return;
  final messenger = ScaffoldMessenger.of(context);
  if (error != null) {
    messenger.showSnackBar(SnackBar(content: Text(error)));
    return;
  }
  messenger.showSnackBar(
    SnackBar(
      content: Text(isEn ? 'Account deleted' : 'கணக்கு நீக்கப்பட்டது'),
    ),
  );
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(
      builder: (_) => LoginScreen(
        authService: authService,
        progressService: progressService,
      ),
    ),
    (route) => false,
  );
}

/// The "Delete account" button shown under Logout.
class DeleteAccountButton extends StatelessWidget {
  final VoidCallback onPressed;
  const DeleteAccountButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final isEn = LanguageService.instance.isEnglish;
    return SizedBox(
      width: double.infinity,
      child: TextButton.icon(
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFFB91C1C),
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
        onPressed: onPressed,
        icon: const Icon(Icons.delete_forever_rounded, size: 20),
        label: Text(
          isEn ? 'Delete account' : 'கணக்கை நீக்கு (Delete account)',
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
