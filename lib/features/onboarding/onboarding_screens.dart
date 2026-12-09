import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/notifications.dart';
import 'package:closer_app/core/services/widget_bridge.dart';
import 'package:closer_app/core/services/widget_contract.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/me/settings_screens.dart' show confirmDeleteAccount, confirmSignOut;
import 'package:closer_app/features/me/widget_previews.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

/// Welcome + Google sign-in.
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  bool _busy = false;

  static const _accounts = MethodChannel('app.closer/accounts');

  /// No Google account on this phone: explain, then open Android's "add a
  /// Google account" screen. They come back and tap Continue again.
  Future<void> _offerAddGoogleAccount(BuildContext context) async {
    final go = await showSoftDialog(
      context,
      icon: const AppIcon(AppIcons.personAddAlt1),
      title: 'Add a Google account',
      body:
          'There’s no Google account on this phone yet. Add one in your phone’s settings, '
          'then come back and tap Continue with Google.',
      ok: 'Add account',
    );
    if (!(go ?? false)) return;
    bool opened;
    try {
      opened = await _accounts.invokeMethod<bool>('addGoogleAccount') ?? false;
    } on Object catch (e) {
      debugPrint('addGoogleAccount: $e');
      opened = false;
    }
    if (!opened && context.mounted) {
      showToast(context, 'Open Settings › Accounts › Add account › Google');
    }
  }

  @override
  Widget build(BuildContext context) {
    final backend = ref.watch(backendProvider);
    final muted = context.cc.muted;
    final strong = context.cs.onSurface;
    final small = TextStyle(
      fontFamily: AppTheme.fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: 12,
      height: 1.45,
      color: muted,
    );
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, box) {
            // Figma "sign-in screen" (390 × 844): violet hero 428pt tall,
            // text and the Google button on the page background below it.
            final heroHeight = (box.maxHeight * 0.507).clamp(360.0, 470.0);
            return CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _WelcomeHero(height: heroHeight).animate().fadeIn(duration: 500.ms),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(26, 26, 26, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your favourite person,\nright on your home\nscreen',
                              style: TextStyle(
                                fontFamily: AppTheme.displayFamily,
                                fontVariations: AppTheme.displayVariations,
                                fontWeight: FontWeight.w600,
                                fontSize: 26,
                                height: 1.27,
                                color: strong,
                              ),
                            ).animate().fadeIn(delay: 150.ms, duration: 500.ms).slideY(begin: 0.1, end: 0),
                            const SizedBox(height: 10),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 310),
                              child: Text(
                                'Send photos, notes and doodles that appear on their widget in seconds. For couples and best friends.',
                                style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                  height: 1.45,
                                  color: muted,
                                ),
                              ),
                            ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                          ],
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 32),
                      SafeArea(
                        top: false,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(26, 0, 26, 20),
                          child: Column(
                            children: [
                              PillButton(
                                label: 'Continue with Google',
                                icon: AppIcons.person,
                                loading: _busy,
                                onPressed: () async {
                                  setState(() => _busy = true);
                                  try {
                                    await backend.signInWithGoogle();
                                  } on NoGoogleAccountException {
                                    if (context.mounted) await _offerAddGoogleAccount(context);
                                  } on Object catch (e) {
                                    if (context.mounted) await runAction(context, () => Future<void>.error(e));
                                  }
                                  if (mounted) setState(() => _busy = false);
                                },
                              ),
                              const SizedBox(height: 14),
                              if (backend.isSimulated)
                                Text(
                                  'Demo mode: your account stays on this device and a simulated partner joins you.',
                                  textAlign: TextAlign.center,
                                  style: small,
                                )
                              else
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      const TextSpan(text: 'By continuing you agree to our '),
                                      TextSpan(
                                        text: 'Terms',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: strong,
                                          decoration: TextDecoration.underline,
                                          decorationColor: strong,
                                        ),
                                      ),
                                      const TextSpan(text: ' and '),
                                      TextSpan(
                                        text: 'Privacy Policy',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: strong,
                                          decoration: TextDecoration.underline,
                                          decorationColor: strong,
                                        ),
                                      ),
                                      const TextSpan(text: '. 18+ only.'),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                  style: small,
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Violet hero of the Figma "sign-in screen": the outlined name pattern, a
/// pink glow, the "Miss you!" note tile and the two mascots rising from the
/// rounded bottom edge.
class _WelcomeHero extends StatelessWidget {
  const _WelcomeHero({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return SizedBox(
      height: height,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
        child: ColoredBox(
          color: Brand.royal,
          child: Stack(
            children: [
              const Positioned.fill(child: DuosyPattern(color: Color(0x29FFFFFF))),
              // Pink glow behind the mascots.
              const Positioned(
                right: -170,
                bottom: -230,
                width: 520,
                height: 520,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(colors: [Color(0xA6FF9AD5), Color(0x00FF9AD5)], stops: [0, 0.66]),
                    ),
                  ),
                ),
              ),
              // Mascots: 292pt wide, cut by the right and bottom edges.
              Positioned(
                right: -54,
                top: height - 240,
                child: Image.asset('assets/onboarding/ob3_mascots.png', width: 292, height: 323)
                    .animate()
                    .fadeIn(duration: 500.ms)
                    .slideY(begin: 0.12, end: 0, duration: 700.ms, curve: Curves.easeOutBack)
                    // Gentle bob once it has risen in.
                    .animate(onPlay: loopUnlessStill(context, reverse: true), delay: 700.ms)
                    .moveY(begin: 0, end: -6, duration: 1800.ms, curve: Curves.easeInOut),
              ),
              Positioned(
                left: 33,
                top: top + 43,
                child: const _MissYouTile()
                    .animate()
                    .fadeIn(delay: 200.ms, duration: 450.ms)
                    .scaleXY(begin: 0.85, end: 1, curve: Curves.easeOutBack),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pink note tile with a mail badge and "Miss you!".
class _MissYouTile extends StatelessWidget {
  const _MissYouTile();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 109,
      height: 109,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFA357EA), Color(0xFFF0609E)],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
        boxShadow: const [BoxShadow(color: Color(0x40311A8C), blurRadius: 22, offset: Offset(0, 10))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.25)),
            child: const AppIcon(AppIcons.mail, size: 19, color: Colors.white),
          ),
          const SizedBox(height: 10),
          const Text(
            'Miss you!',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

/// Name + photo.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key, this.editing = false});

  final bool editing;

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _name = TextEditingController();
  String? _photo;
  bool _busy = false;
  bool _age = false;

  @override
  void initState() {
    super.initState();
    final me = ref.read(meProvider).value;
    _name.text = me?.displayName ?? '';
    _age = me?.ageConfirmed18 ?? false;
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final x = await ImagePicker().pickImage(source: ImageSource.gallery, maxWidth: 800);
    if (x != null) setState(() => _photo = x.path);
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    final backend = ref.read(backendProvider);
    final ok = await runAction(context, () async {
      await backend.updateProfile(displayName: _name.text.trim(), photoFilePath: _photo);
      if (!widget.editing) await backend.setAgeConfirmed(confirmed: _age);
    });
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok && widget.editing && mounted) context.pop();
  }

  /// Figma "edit profile screen": white pill header, pink photo card with the
  /// mascot, a white name field card and the violet Save button.
  Widget _buildEdit(BuildContext context, AppUser? me) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final valid = _name.text.trim().isNotEmpty;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const PlainPageHeader(title: 'Edit profile', boxed: true),
          Expanded(
            child: ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              children: [
                _EditPhotoCard(
                  name: _name.text,
                  photo: _photo ?? me?.photoUrl,
                  onTap: _pick,
                ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.06, end: 0),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
                  decoration: BoxDecoration(
                    color: context.cc.card,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: dark
                        ? null
                        : const [
                            BoxShadow(
                              color: Color(0x476A3DF0),
                              blurRadius: 30,
                              offset: Offset(0, 14),
                              spreadRadius: -14,
                            ),
                          ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your name',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          color: dark ? const Color(0xFFB9A6FF) : Brand.royal,
                        ),
                      ),
                      TextField(
                        controller: _name,
                        textCapitalization: TextCapitalization.words,
                        maxLength: 24,
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          color: context.cs.onSurface,
                        ),
                        decoration: const InputDecoration(
                          isDense: true,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          filled: false,
                          counterText: '',
                          hintText: 'e.g. Jamie',
                          contentPadding: EdgeInsets.symmetric(vertical: 6),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 100.ms, duration: 400.ms),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 8, 8, 0),
                  child: Text(
                    '${_name.text.length}/24',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      color: context.cc.muted,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                PillButton(
                  label: 'Save',
                  loading: _busy,
                  onPressed: valid ? _save : null,
                ).animate().fadeIn(delay: 180.ms, duration: 400.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(meProvider).value;
    if (widget.editing) return _buildEdit(context, me);
    final valid = _name.text.trim().isNotEmpty && _age;
    final top = MediaQuery.paddingOf(context).top;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final canBack = Navigator.of(context).canPop();
    // Same layout as the Figma "your-name" / "connect" screens: violet header
    // with a white title and the photo, a white card over its rounded edge
    // holding the form, and the mascots peeking up from the bottom.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Stack(
                    children: [
                      const Positioned.fill(child: HeroBackdrop(radius: 32)),
                      Padding(
                        padding: EdgeInsets.fromLTRB(24, top + (canBack ? 12 : 28), 24, 92),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (canBack) ...[
                              Transform.translate(
                                offset: const Offset(-8, 0),
                                child: HeaderIconButton(
                                  icon: AppIcons.arrowBack,
                                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                                  onTap: () => Navigator.of(context).maybePop(),
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],
                            Text(
                              widget.editing ? 'Edit profile' : 'What should your person call you?',
                              style: const TextStyle(
                                fontFamily: AppTheme.displayFamily,
                                fontVariations: AppTheme.displayVariations,
                                fontWeight: FontWeight.w600,
                                fontSize: 26,
                                height: 1.25,
                                color: Colors.white,
                              ),
                            ).animate().fadeIn(duration: 450.ms).slideY(begin: 0.15, end: 0),
                            const SizedBox(height: 8),
                            Text(
                              'This shows on their widget.',
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                height: 1.45,
                                color: Colors.white.withValues(alpha: 0.82),
                              ),
                            ).animate().fadeIn(delay: 100.ms, duration: 450.ms),
                            const SizedBox(height: 26),
                            Center(
                              child: _PhotoPicker(
                                name: _name.text,
                                photo: _photo ?? me?.photoUrl,
                                onTap: _pick,
                              ).animate().scale(delay: 150.ms, duration: 600.ms, curve: Curves.easeOutBack),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  // White card over the header's rounded edge.
                  Transform.translate(
                    offset: const Offset(0, -62),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
                        decoration: BoxDecoration(
                          color: context.cc.card,
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: dark ? null : softCardShadow,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 4, bottom: 8),
                              child: Text(
                                'Your name',
                                style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                  color: context.cs.onSurface,
                                ),
                              ),
                            ),
                            TextField(
                              controller: _name,
                              textCapitalization: TextCapitalization.words,
                              maxLength: 24,
                              decoration: softFieldDecoration(
                                context,
                                hint: 'e.g. Jamie',
                                max: 24,
                                length: _name.text.length,
                              ),
                              onChanged: (_) => setState(() {}),
                            ),
                            if (!widget.editing) ...[
                              const SizedBox(height: 12),
                              _AgeConfirmRow(value: _age, onChanged: (v) => setState(() => _age = v)),
                            ],
                            const SizedBox(height: 18),
                            PillButton(
                              label: widget.editing ? 'Save' : 'Continue',
                              loading: _busy,
                              onPressed: valid ? _save : null,
                            ),
                            // Signed in with the wrong account, or not 18:
                            // a way out instead of being stuck here.
                            if (!widget.editing) ...[
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextButton(
                                      onPressed: () => confirmSignOut(context, ref),
                                      style: TextButton.styleFrom(foregroundColor: context.cc.muted),
                                      child: const Text('Sign out', style: TextStyle(fontWeight: FontWeight.w700)),
                                    ),
                                  ),
                                  Container(width: 1, height: 16, color: context.cs.outlineVariant),
                                  Expanded(
                                    child: TextButton(
                                      onPressed: () => confirmDeleteAccount(context, ref),
                                      style: TextButton.styleFrom(foregroundColor: SoftTone.red.icon),
                                      child: const Text(
                                        'Delete account',
                                        style: TextStyle(fontWeight: FontWeight.w700),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ).animate().fadeIn(delay: 250.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
                  ),
                  const Spacer(),
                  const PeekingMascots(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Pink card on Edit profile: big photo with a white ring and a violet camera
/// badge, a hint line and the mascot peeking in from the corner.
class _EditPhotoCard extends StatelessWidget {
  const _EditPhotoCard({required this.name, required this.photo, required this.onTap});

  final String name;
  final String? photo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x80FF5C9E), blurRadius: 30, offset: Offset(0, 16), spreadRadius: -14)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: ColoredBox(
          color: const Color(0xFFFF9CCB),
          child: Stack(
            children: [
              Positioned(
                right: -6,
                bottom: -28,
                child: IgnorePointer(
                  child: Image.asset('assets/together/streak_mascot.png', width: 86, height: 94)
                      .animate(onPlay: loopUnlessStill(context, reverse: true))
                      .moveY(begin: 0, end: -4, duration: 1800.ms, curve: Curves.easeInOut),
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                  child: Column(
                    children: [
                      Semantics(
                        button: true,
                        label: 'Change photo',
                        child: GestureDetector(
                          onTap: onTap,
                          child: SizedBox(
                            width: 112,
                            height: 112,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  width: 112,
                                  height: 112,
                                  padding: const EdgeInsets.all(3),
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(color: Color(0x33C2185B), blurRadius: 18, offset: Offset(0, 8)),
                                    ],
                                  ),
                                  child: Avatar(name: name, photo: photo, size: 106),
                                ),
                                Positioned(
                                  right: 0,
                                  bottom: 0,
                                  child: Container(
                                    width: 34,
                                    height: 34,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Brand.royal,
                                      border: Border.all(color: Colors.white, width: 2.5),
                                    ),
                                    child: const AppIcon(AppIcons.photoCamera, size: 16, color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Tap the photo to change it',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: Brand.ink,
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
    );
  }
}

/// Your photo on the violet header: thick white ring, soft shadow and a pink
/// camera badge. Tap to choose a new photo.
class _PhotoPicker extends StatelessWidget {
  const _PhotoPicker({required this.name, required this.photo, required this.onTap});

  final String name;
  final String? photo;
  final VoidCallback onTap;

  static const _size = 124.0;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Change photo',
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: _size,
          height: _size,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: _size,
                height: _size,
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [BoxShadow(color: Color(0x40311A8C), blurRadius: 22, offset: Offset(0, 10))],
                ),
                child: Avatar(name: name, photo: photo, size: _size - 8),
              ),
              Positioned(
                right: -2,
                bottom: 2,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Brand.pink,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: const [BoxShadow(color: Color(0x40C2185B), blurRadius: 12, offset: Offset(0, 4))],
                  ),
                  child: const AppIcon(AppIcons.cameraAlt, size: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tinted, fully tappable "I confirm I am 18 or older" row with a round check.
class _AgeConfirmRow extends StatelessWidget {
  const _AgeConfirmRow({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Semantics(
        checked: value,
        child: Material(
          color: SoftTone.violet.fill(context),
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => onChanged(!value),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                children: [
                  CheckDot(done: value),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'I confirm I am 18 or older',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                        color: context.cs.onSurface,
                      ),
                    ),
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

/// Confetti celebration after pairing.
class PairedScreen extends ConsumerStatefulWidget {
  const PairedScreen({super.key});

  @override
  ConsumerState<PairedScreen> createState() => _PairedScreenState();
}

class _PairedScreenState extends ConsumerState<PairedScreen> {
  final _confetti = ConfettiController(duration: const Duration(seconds: 2));

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _confetti.play();
      hapticMedium();
    });
  }

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(meProvider).value;
    final partner = ref.watch(partnerProvider).value;
    final name = ref.watch(partnerNameProvider);
    final top = MediaQuery.paddingOf(context).top;
    final dark = Theme.of(context).brightness == Brightness.dark;
    // Styled after the Figma "your-name" / "connect" screens: violet header
    // with a white title, a white card over its rounded edge and the mascots
    // peeking up from the bottom.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Stack(
          children: [
            CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Stack(
                        children: [
                          const Positioned.fill(child: HeroBackdrop(radius: 32)),
                          Padding(
                            padding: EdgeInsets.fromLTRB(24, top + 28, 24, 92),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'You and $name are connected!',
                                  style: const TextStyle(
                                    fontFamily: AppTheme.displayFamily,
                                    fontVariations: AppTheme.displayVariations,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 26,
                                    height: 1.25,
                                    color: Colors.white,
                                  ),
                                ).animate().fadeIn(duration: 450.ms).slideY(begin: 0.15, end: 0),
                                const SizedBox(height: 28),
                                Center(
                                  child: _ConnectedAvatars(
                                    me: me?.displayName ?? '',
                                    partner: partner?.displayName ?? '',
                                    mePhoto: me?.photoUrl,
                                    partnerPhoto: partner?.photoUrl,
                                  ).animate().scale(delay: 150.ms, duration: 700.ms, curve: Curves.elasticOut),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      // White card over the header's rounded edge.
                      Transform.translate(
                        offset: const Offset(0, -62),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
                            decoration: BoxDecoration(
                              color: context.cc.card,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: dark ? null : softCardShadow,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  children: [
                                    const IconTile(
                                      icon: AppIcons.widgets,
                                      tone: SoftTone.violet,
                                      filled: true,
                                      size: 48,
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Text(
                                        'Now add the Duosy widget so their photos land right on your home screen.',
                                        style: TextStyle(
                                          fontFamily: AppTheme.fontFamily,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14.5,
                                          height: 1.4,
                                          color: context.cs.onSurface,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),
                                PillButton(
                                  label: 'Set up my widget',
                                  icon: AppIcons.addToHomeScreen,
                                  onPressed: () => context.go('/widget-tutorial'),
                                ),
                              ],
                            ),
                          ),
                        ).animate().fadeIn(delay: 300.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
                      ),
                      const Spacer(),
                      const PeekingMascots(),
                    ],
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confetti,
                blastDirectionality: BlastDirectionality.explosive,
                numberOfParticles: 30,
                colors: const [Brand.pink, Brand.blue, Brand.amber, Brand.green],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The two of you on the violet header: large photos in thick white rings,
/// overlapping, with a pink heart badge where they meet.
class _ConnectedAvatars extends StatelessWidget {
  const _ConnectedAvatars({required this.me, required this.partner, this.mePhoto, this.partnerPhoto});

  final String me;
  final String partner;
  final String? mePhoto;
  final String? partnerPhoto;

  static const _size = 108.0;
  static const _overlap = 26.0;

  Widget _ringed(String name, String? photo) {
    return Container(
      width: _size,
      height: _size,
      padding: const EdgeInsets.all(4),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [BoxShadow(color: Color(0x40311A8C), blurRadius: 22, offset: Offset(0, 10))],
      ),
      child: Avatar(name: name, photo: photo, size: _size - 8),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _size * 2 - _overlap,
      height: _size + 14,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(left: 0, top: 0, child: _ringed(me, mePhoto)),
          Positioned(right: 0, top: 0, child: _ringed(partner, partnerPhoto)),
          // Heart badge where the two meet.
          Positioned(
            left: _size - _overlap / 2 - 21,
            bottom: 0,
            child:
                Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Brand.pink,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: const [BoxShadow(color: Color(0x40C2185B), blurRadius: 12, offset: Offset(0, 4))],
                      ),
                      child: const AppIcon(AppIcons.favoriteFilled, size: 20, color: Colors.white),
                    )
                    .animate(onPlay: loopUnlessStill(context, reverse: true))
                    .scaleXY(begin: 0.92, end: 1.08, duration: 900.ms, curve: Curves.easeInOut),
          ),
          const Positioned(
            left: -22,
            top: 4,
            child: AppIcon(AppIcons.autoAwesomeFilled, size: 20, color: Color(0xFFFFD1EC)),
          ),
          const Positioned(
            right: -18,
            bottom: 18,
            child: AppIcon(AppIcons.autoAwesomeFilled, size: 14, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

/// "Add widget to home screen" tutorial (plan 5.5).
class WidgetTutorialScreen extends ConsumerStatefulWidget {
  const WidgetTutorialScreen({super.key});

  @override
  ConsumerState<WidgetTutorialScreen> createState() => _WidgetTutorialScreenState();
}

class _WidgetTutorialScreenState extends ConsumerState<WidgetTutorialScreen> {
  bool? _canPin;

  @override
  void initState() {
    super.initState();
    unawaited(
      WidgetBridge.canPin().then((v) {
        if (mounted) setState(() => _canPin = v);
      }),
    );
  }

  Future<void> _finish() async {
    final flags = ref.read(onboardingFlagsProvider.notifier);
    await flags.mark(OnboardingFlags.widgetTutorial);
    // Allowed already (signed in again, or before on this phone): no need to ask.
    final allowed = await notificationsAllowed();
    if (allowed) await flags.mark(OnboardingFlags.notifications);
    if (mounted) context.go(allowed ? '/home' : '/notifications-permission');
  }

  @override
  Widget build(BuildContext context) {
    final name = ref.watch(partnerNameProvider);
    final canPin = _canPin ?? false;
    final top = MediaQuery.paddingOf(context).top;
    // Styled after the Figma "widget not updating" screen: pink mascot card
    // on top, violet pill action, tinted step rows.
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.fromLTRB(20, top + 16, 20, MediaQuery.paddingOf(context).bottom + 16),
        children: [
          _TutorialHeroCard(
            title: 'Put $name on your home screen',
            body: 'The widget is the heart of Duosy. Everything they send shows up here instantly.',
          ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.08, end: 0),
          const SizedBox(height: 18),
          const FakeHomeScreen(themeId: WidgetThemes.classic)
              .animate()
              .fadeIn(delay: 150.ms, duration: 450.ms)
              .scaleXY(begin: 0.96, end: 1, curve: Curves.easeOut),
          const SizedBox(height: 18),
          if (canPin) ...[
            PillButton(
              label: 'Add widget to home screen',
              icon: AppIcons.addToHomeScreen,
              onPressed: () async {
                await WidgetBridge.requestPin(WidgetReceivers.partnerPhoto);
              },
            ),
            const SizedBox(height: 18),
          ],
          const _Step(n: 1, tone: SoftTone.violet, text: 'Long-press an empty spot on your home screen'),
          const SizedBox(height: 10),
          const _Step(n: 2, tone: SoftTone.pink, text: 'Tap “Widgets” and search for “Duosy”'),
          const SizedBox(height: 10),
          const _Step(n: 3, tone: SoftTone.mint, text: 'Drag the photo widget onto your home screen'),
          const SizedBox(height: 22),
          if (canPin)
            // Lavender pill when the violet "Add widget" is the main action.
            PillButton(
              label: 'Done',
              glow: false,
              color: SoftTone.violet.fill(context),
              foreground: context.cs.primary,
              onPressed: _finish,
            )
          else
            PillButton(label: 'Done', onPressed: _finish),
          const SizedBox(height: 4),
          Center(
            child: TextButton(
              onPressed: _finish,
              child: Text('I’ll do it later', style: context.tt.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }
}

/// Pink card with the white mascot peeking in from the bottom right (Figma
/// "widget not updating" intro card), holding the page title and intro.
class _TutorialHeroCard extends StatelessWidget {
  const _TutorialHeroCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    const ink = Brand.ink;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFFF8CC6), Color(0xFFFFA9D3)]),
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(color: Color(0x66FF5C9E), blurRadius: 30, offset: Offset(0, 18), spreadRadius: -12),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -6,
            bottom: -24,
            child: Image.asset('assets/home/progress_mascot.png', width: 100, height: 110),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 96, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: AppTheme.displayFamily,
                    fontVariations: AppTheme.displayVariations,
                    fontWeight: FontWeight.w600,
                    fontSize: 23,
                    height: 1.2,
                    color: ink,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  body,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    height: 1.4,
                    color: ink.withValues(alpha: 0.82),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Tinted step row: white rounded number tile and the instruction.
class _Step extends StatelessWidget {
  const _Step({required this.n, required this.text, required this.tone});

  final int n;
  final String text;
  final SoftTone tone;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 16, 12),
      decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: context.cc.card, borderRadius: BorderRadius.circular(11)),
            child: Text(
              '$n',
              style: TextStyle(
                fontFamily: AppTheme.displayFamily,
                fontVariations: AppTheme.displayVariations,
                fontWeight: FontWeight.w600,
                fontSize: 17,
                color: tone.ink(context),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontWeight: FontWeight.w700,
                fontSize: 14.5,
                height: 1.35,
                color: context.cs.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Whether this phone already lets the app post notifications (then the
/// screen below is skipped). Swapped in tests.
@visibleForTesting
Future<bool> Function() notificationsAllowed = () async {
  try {
    return await NotificationService.instance.areEnabled();
  } on Object catch (e) {
    debugPrint('notificationsAllowed: $e');
    return false;
  }
};

/// Explanation before asking for POST_NOTIFICATIONS (plan section 13).
class NotificationsPermissionScreen extends ConsumerWidget {
  const NotificationsPermissionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(partnerNameProvider);
    Future<void> done() async {
      await ref.read(onboardingFlagsProvider.notifier).mark(OnboardingFlags.notifications);
      if (context.mounted) context.go('/home');
    }

    // Same system as the sign-in screen: violet hero with the name pattern,
    // here a bell and two sample notifications; text and actions below.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, box) {
            final heroHeight = (box.maxHeight * 0.48).clamp(340.0, 440.0);
            return CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _NotifyHero(height: heroHeight, name: name),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(26, 26, 26, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Know when $name is thinking of you',
                              style: TextStyle(
                                fontFamily: AppTheme.displayFamily,
                                fontVariations: AppTheme.displayVariations,
                                fontWeight: FontWeight.w600,
                                fontSize: 26,
                                height: 1.27,
                                color: context.cs.onSurface,
                              ),
                            ).animate().fadeIn(delay: 150.ms, duration: 500.ms).slideY(begin: 0.1, end: 0),
                            const SizedBox(height: 10),
                            Text(
                              'We only notify you for things from $name: new photos, heart taps, question reveals and your plant. You can fine-tune this anytime.',
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                height: 1.45,
                                color: context.cc.muted,
                              ),
                            ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                          ],
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 28),
                      SafeArea(
                        top: false,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(26, 0, 26, 12),
                          child: Column(
                            children: [
                              PillButton(
                                label: 'Turn on notifications',
                                icon: AppIcons.notificationsActive,
                                onPressed: () async {
                                  final allowed = await NotificationService.instance.requestPermission();
                                  if (!context.mounted) return;
                                  // Home opens now; the push token is fetched and sent to
                                  // the server meanwhile (a network round trip and a server
                                  // call: seconds, more on a cold start). The app sends it
                                  // again on every start if this one fails.
                                  // Elsewhere than Android (iPhone) the local plugin can't
                                  // ask, so Firebase asks there.
                                  final android = defaultTargetPlatform == TargetPlatform.android;
                                  if (allowed || !android) {
                                    unawaited(
                                      ref.read(backendProvider).registerDevice(askPermission: !android).catchError((Object e) {
                                        debugPrint('registerDevice: $e');
                                      }),
                                    );
                                  }
                                  await done();
                                },
                              ),
                              const SizedBox(height: 4),
                              TextButton(
                                onPressed: done,
                                child: Text(
                                  'Not now',
                                  style: context.tt.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Violet hero for the notifications screen: a white bell badge that rings,
/// with two sample notifications from the partner floating around it.
class _NotifyHero extends StatelessWidget {
  const _NotifyHero({required this.height, required this.name});

  final double height;
  final String name;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final mid = top + (height - top) / 2;
    return SizedBox(
      height: height,
      child: Stack(
        children: [
          const Positioned.fill(child: HeroBackdrop(radius: 32)),
          // Bell.
          Positioned(
            left: 0,
            right: 0,
            top: mid - 58,
            child: Center(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 104,
                    height: 104,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [BoxShadow(color: Color(0x40311A8C), blurRadius: 26, offset: Offset(0, 12))],
                    ),
                    child: const AppIcon(AppIcons.notificationsFilled, size: 50, color: Brand.royal)
                        .animate(onPlay: loopUnlessStill(context))
                        .shake(delay: 600.ms, duration: 700.ms, hz: 4, rotation: 0.12)
                        .then(delay: 1800.ms),
                  ),
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Brand.pink,
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().scaleXY(begin: 0.6, end: 1, duration: 600.ms, curve: Curves.easeOutBack),
          ),
          Positioned(
            left: 22,
            top: mid - 128,
            child: Transform.rotate(
              angle: -0.05,
              child: _SampleNotice(icon: AppIcons.photo, tone: SoftTone.pink, title: name, text: 'New photo 📸'),
            ).animate().fadeIn(delay: 300.ms, duration: 450.ms).slideX(begin: -0.15, end: 0),
          ),
          Positioned(
            right: 22,
            top: mid + 70,
            child: Transform.rotate(
              angle: 0.04,
              child: _SampleNotice(
                icon: AppIcons.favorite,
                tone: SoftTone.violet,
                title: name,
                text: 'Heart tap 💗',
              ),
            ).animate().fadeIn(delay: 450.ms, duration: 450.ms).slideX(begin: 0.15, end: 0),
          ),
        ],
      ),
    );
  }
}

/// Small white notification card (illustration only).
class _SampleNotice extends StatelessWidget {
  const _SampleNotice({required this.icon, required this.tone, required this.title, required this.text});

  final IconData icon;
  final SoftTone tone;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 220),
      padding: const EdgeInsets.fromLTRB(8, 8, 14, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(color: Color(0x33311A8C), blurRadius: 18, offset: Offset(0, 8))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(color: tone.background, borderRadius: BorderRadius.circular(11)),
            child: AppIcon(icon, size: 18, color: tone.ink(context), twoTone: true),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: Brand.ink,
                  ),
                ),
                Text(
                  text,
                  maxLines: 1,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    color: Brand.grey700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Shared label for the pair mode.
String modeLabel(PairMode m) => m == PairMode.couple ? 'Couple' : 'Best friends';
