import 'package:flutter/material.dart';
import '../../../../app/injection.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/usecases/sign_out.dart';

class ProfileBottomSheet extends StatelessWidget {
  const ProfileBottomSheet({super.key, required this.user});

  final AuthUser user;

  static Future<void> show(BuildContext context, AuthUser user) {
    return showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.sheet)),
      ),
      builder: (_) => ProfileBottomSheet(user: user),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final name = user.displayName ?? user.email ?? 'Signed in';

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: AppColors.primary.withValues(alpha: 0.1),
              backgroundImage: user.photoUrl != null ? NetworkImage(user.photoUrl!) : null,
              child: user.photoUrl == null
                  ? Text(
                      _initial(name),
                      style: textTheme.headlineSmall?.copyWith(color: AppColors.primary),
                    )
                  : null,
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(name, style: textTheme.titleLarge, textAlign: TextAlign.center),
            if (user.email != null && user.email != name) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                user.email!,
                style: textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                onPressed: () => _signOut(context),
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Sign Out'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.error,
                  side: const BorderSide(color: AppColors.error),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.button),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _signOut(BuildContext context) async {
    Navigator.of(context).pop();
    // The router reacts to this automatically via AuthStateNotifier's
    // authStateChanges subscription — no manual navigation needed here.
    await getIt<SignOut>().call();
  }

  String _initial(String name) {
    final trimmed = name.trim();
    return trimmed.isEmpty ? '?' : trimmed[0].toUpperCase();
  }
}
