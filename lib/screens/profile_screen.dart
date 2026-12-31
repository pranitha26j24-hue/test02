import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/app_language.dart';
import '../models/community_class.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/admin_upload_notice_sheet.dart';
import '../widgets/language_chip.dart';
import '../widgets/notilingo_logo.dart';
import '../widgets/registration_pass_sheet.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import 'class_detail_screen.dart';
import 'login_screen.dart';
import 'notice_detail_screen.dart';
import 'onboarding_screen.dart';
import 'signup_screen.dart';
import 'splash_screen.dart';
import 'welcome_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final profile = state.profile;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final savedNotices = state.bookmarkedNotices;
    final registrations = state.registrations;
    final hPad = ResponsiveLayout.pageHorizontalPadding(context);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad.left,
        title: const Text('My NotiLingo'),
      ),
      body: ResponsiveCenter(
        maxWidth: 760,
        child: ListView(
          padding: EdgeInsets.fromLTRB(hPad.left, 6, hPad.right, 36),
          children: [
            // Elevated member profile card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: scheme.outline),
                boxShadow: AppColors.softShadow(scheme.brightness),
              ),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: AppColors.brandGradient,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.royalBlue.withValues(alpha: 0.2),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _initials(profile.displayName),
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(profile.displayName, style: textTheme.titleLarge),
                        const SizedBox(height: 3),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            StatusPill(
                              label: profile.neighbourhood,
                              icon: Icons.location_on_outlined,
                              foreground: scheme.primary,
                              background: scheme.primaryContainer,
                            ),
                            StatusPill(
                              label: profile.preferredLanguage.nativeName,
                              icon: Icons.translate_rounded,
                              foreground: scheme.secondary,
                              background: scheme.secondaryContainer,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton.outlined(
                    tooltip: 'Edit profile',
                    onPressed: () => _showEditProfileSheet(context, state),
                    icon: const Icon(Icons.edit_outlined, size: 19),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Stats row
            Row(
              children: [
                StatTile(
                  value: '${state.readNoticeIds.length}',
                  label: 'Notices Read',
                  icon: Icons.done_all_rounded,
                  tint: scheme.primary,
                ),
                const SizedBox(width: 8),
                StatTile(
                  value: '${state.confirmedClassCount}',
                  label: 'Classes Joined',
                  icon: Icons.confirmation_number_outlined,
                  tint: AppColors.successSage,
                  onTap: () => state.setTab(2),
                ),
                const SizedBox(width: 8),
                StatTile(
                  value: '${savedNotices.length}',
                  label: 'Saved',
                  icon: Icons.bookmark_outline_rounded,
                  tint: AppColors.skyBlue,
                ),
              ],
            ),
            const SizedBox(height: 22),

            // Language & Accessibility Preferences
            Text('Language & Display', style: textTheme.titleMedium),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: TintedIconBox(
                      icon: Icons.translate_rounded,
                      color: scheme.primary,
                    ),
                    title: const Text(
                      'Preferred Reading Language',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '${profile.preferredLanguage.nativeName} (${profile.preferredLanguage.englishName})',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => showLanguagePickerSheet(
                      context: context,
                      selected: profile.preferredLanguage,
                      onSelected: state.setPreferredLanguage,
                    ),
                  ),
                  const Divider(),
                  SwitchListTile(
                    secondary: TintedIconBox(
                      icon: Icons.auto_awesome_rounded,
                      color: scheme.secondary,
                    ),
                    title: const Text(
                      'Auto-translate Notices',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Show feed notices in your preferred language automatically',
                    ),
                    value: profile.autoTranslate,
                    onChanged: (val) => state.updateProfile(autoTranslate: val),
                  ),
                  const Divider(),
                  ListTile(
                    leading: TintedIconBox(
                      icon: Icons.format_size_rounded,
                      color: scheme.primary,
                    ),
                    title: const Text(
                      'Reading Text Size',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: SegmentedButton<double>(
                        segments: const [
                          ButtonSegment(value: 1.0, label: Text('Normal')),
                          ButtonSegment(value: 1.15, label: Text('Large')),
                          ButtonSegment(value: 1.28, label: Text('XL')),
                        ],
                        selected: {profile.textScale},
                        onSelectionChanged: (sel) =>
                            state.updateProfile(textScale: sel.first),
                      ),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: TintedIconBox(
                      icon: Icons.dark_mode_outlined,
                      color: scheme.primary,
                    ),
                    title: const Text(
                      'Appearance',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: SegmentedButton<ThemeMode>(
                        segments: const [
                          ButtonSegment(
                            value: ThemeMode.light,
                            label: Text('Light'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            label: Text('Dark'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.system,
                            label: Text('Auto'),
                          ),
                        ],
                        selected: {profile.themeMode},
                        onSelectionChanged: (sel) =>
                            state.updateProfile(themeMode: sel.first),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // My Registered Classes
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'My Class Registrations (${registrations.length})',
                    style: textTheme.titleMedium,
                  ),
                ),
                TextButton(
                  onPressed: () => state.setTab(2),
                  child: const Text('Browse'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            if (registrations.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'You have not registered for any neighbourhood classes yet.',
                    style: textTheme.bodyMedium,
                  ),
                ),
              )
            else
              ...registrations.map((reg) {
                final cls = state.findClassById(reg.classId);
                if (cls == null) return const SizedBox.shrink();
                final content = cls.translationFor(profile.preferredLanguage);
                final isConfirmed = reg.status == RegistrationStatus.confirmed;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ClassDetailScreen(classId: cls.id),
                        ),
                      ),
                      leading: TintedIconBox(
                        icon: isConfirmed
                            ? Icons.confirmation_number_rounded
                            : Icons.hourglass_top_rounded,
                        color: isConfirmed
                            ? AppColors.successSage
                            : AppColors.warningAmber,
                        radius: 12,
                      ),
                      title: Text(
                        content.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall,
                      ),
                      subtitle: Text(
                        '${reg.passCode} • ${cls.scheduleDay}, ${cls.scheduleTime}',
                        style: textTheme.bodySmall,
                      ),
                      trailing: TextButton(
                        onPressed: () => showRegistrationPassSheet(
                          context: context,
                          communityClass: cls,
                          registration: reg,
                          preferredLanguage: profile.preferredLanguage,
                          onCancel: () => state.cancelRegistration(cls.id),
                        ),
                        child: const Text('Pass'),
                      ),
                    ),
                  ),
                );
              }),

            // Saved Notices
            const SizedBox(height: 20),
            Text(
              'Saved Notices (${savedNotices.length})',
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (savedNotices.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Bookmark important alerts to keep them handy offline.',
                    style: textTheme.bodyMedium,
                  ),
                ),
              )
            else
              ...savedNotices.map((notice) {
                final content = notice.translationFor(profile.preferredLanguage);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              NoticeDetailScreen(noticeId: notice.id),
                        ),
                      ),
                      leading: TintedIconBox(
                        icon: notice.category.icon,
                        color: notice.category.color,
                      ),
                      title: Text(
                        content.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall,
                      ),
                      subtitle: Text(
                        '${notice.neighbourhood} • ${notice.effectiveDate}',
                        style: textTheme.bodySmall,
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.bookmark_remove_outlined,
                          color: scheme.onSurfaceVariant,
                        ),
                        onPressed: () => state.toggleBookmark(notice.id),
                      ),
                    ),
                  ),
                );
              }),

            const SizedBox(height: 22),
            // Brand identity card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: AppColors.brandGradient,
                borderRadius: BorderRadius.circular(22),
                boxShadow: AppColors.softShadow(scheme.brightness),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: AppColors.pureWhite.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const NotiLingoLogoMark(size: 46),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        NotiLingoWordmark(fontSize: 21, onDark: true),
                        SizedBox(height: 3),
                        Text(
                          'Community Notices • Local Classes',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFE5F5EE),
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'v1.0.0 • Blue, White & Green Identity',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFFD7ECFC),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Quick help & reset actions
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    secondary: TintedIconBox(
                      icon: Icons.admin_panel_settings_outlined,
                      color: AppColors.royalBlue,
                    ),
                    title: const Text(
                      'Administrator Mode',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Enable uploading verified text, image & PDF notices',
                    ),
                    value: state.isAdminMode,
                    onChanged: state.setAdminMode,
                  ),
                  const Divider(),
                  ListTile(
                    leading: TintedIconBox(
                      icon: Icons.cloud_upload_outlined,
                      color: AppColors.leafGreen,
                    ),
                    title: const Text(
                      'Upload Community Notice',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Publish text, flyer image, or PDF circular',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () async {
                      final created = await showAdminUploadNoticeSheet(
                        context: context,
                        state: state,
                      );
                      if (created != null && context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Uploaded ${created.attachment?.type.label ?? 'Text'} notice',
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  const Divider(),
                  ListTile(
                    leading: TintedIconBox(
                      icon: Icons.login_rounded,
                      color: scheme.secondary,
                    ),
                    title: const Text(
                      'User Login / Switch Account',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Secure login with password recovery',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const LoginScreen(isPreview: true),
                      ),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: TintedIconBox(
                      icon: Icons.person_add_alt_1_outlined,
                      color: scheme.primary,
                    ),
                    title: const Text(
                      'User Registration (Sign Up)',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      profile.isRegistered
                          ? '${profile.email} • ${profile.mobileNumber}'
                          : 'Create account with email, mobile & language',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const SignupScreen(isPreview: true),
                      ),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: TintedIconBox(
                      icon: Icons.waving_hand_outlined,
                      color: scheme.secondary,
                    ),
                    title: const Text(
                      'View Welcome Page',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Open app overview with Login & Get Started',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const WelcomeScreen(isPreview: true),
                      ),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: TintedIconBox(
                      icon: Icons.play_circle_outline_rounded,
                      color: scheme.primary,
                    ),
                    title: const Text(
                      'Preview Splash Screen',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Replay the animated NotiLingo logo & loader',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const SplashScreen(isPreview: true),
                      ),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: TintedIconBox(
                      icon: Icons.explore_outlined,
                      color: scheme.secondary,
                    ),
                    title: const Text(
                      'Replay Welcome Tour',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Walk through notices, classes, and language setup',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const OnboardingScreen(),
                      ),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: TintedIconBox(
                      icon: Icons.restart_alt_rounded,
                      color: scheme.onSurfaceVariant,
                    ),
                    title: const Text(
                      'Reset Demo Data',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Restore sample notices, classes & default preferences',
                    ),
                    onTap: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Reset Demo Data?'),
                          content: const Text(
                            'This restores the sample notices, classes, and default language preferences.',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx, false),
                              child: const Text('Cancel'),
                            ),
                            FilledButton(
                              onPressed: () => Navigator.pop(ctx, true),
                              child: const Text('Reset'),
                            ),
                          ],
                        ),
                      );
                      if (confirmed == true && context.mounted) {
                        await state.resetDemoData();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Demo data restored'),
                            ),
                          );
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'NL';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  Future<void> _showEditProfileSheet(
    BuildContext context,
    AppState state,
  ) {
    final nameCtrl = TextEditingController(text: state.profile.displayName);
    final emailCtrl = TextEditingController(text: state.profile.email);
    final mobileCtrl = TextEditingController(text: state.profile.mobileNumber);
    var selectedArea = state.profile.neighbourhood;

    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Edit Member Profile',
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Your Name',
                      prefixIcon: Icon(Icons.person_outline_rounded),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email Address',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: mobileCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Mobile Number',
                      prefixIcon: Icon(Icons.phone_outlined),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: selectedArea,
                    decoration: const InputDecoration(
                      labelText: 'Home Neighbourhood',
                      prefixIcon: Icon(Icons.location_on_outlined),
                    ),
                    items: Neighbourhoods.selectableZones
                        .map(
                          (z) => DropdownMenuItem(value: z, child: Text(z)),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setModalState(() => selectedArea = v);
                    },
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      final trimmed = nameCtrl.text.trim();
                      if (trimmed.isNotEmpty) {
                        state.updateProfile(
                          displayName: trimmed,
                          email: emailCtrl.text.trim(),
                          mobileNumber: mobileCtrl.text.trim(),
                          neighbourhood: selectedArea,
                        );
                      }
                      Navigator.pop(ctx);
                    },
                    child: const Text('Save Changes'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
