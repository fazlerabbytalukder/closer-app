import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/notifications.dart';
import 'package:closer_app/core/services/widget_contract.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/me/settings_screens.dart' show confirmDeleteAccount, confirmSignOut;
import 'package:closer_app/features/me/widget_previews.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// Welcome + Google sign-in.
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  bool _busy = false;

  final _openTerms = TapGestureRecognizer()..onTap = () => launchUrl(AppConfig.termsUrl).ignore();
  final _openPrivacy = TapGestureRecognizer()..onTap = () => launchUrl(AppConfig.privacyUrl).ignore();

  @override
  void dispose() {
    _openTerms.dispose();
    _openPrivacy.dispose();
    super.dispose();
  }

  static const _accounts = MethodChannel('app.closer/accounts');

  /// No Google account on this phone: explain, then open Android's "add a
  /// Google account" screen. They come back and tap Continue again.
  Future<void> _offerAddGoogleAccount(BuildContext context) async {
    final go = await showSoftDialog(
      context,
      icon: const AppIcon(AppIcons.personAddAlt1),
      title: context.l10n.welcomeAddGoogle,
      body: context.l10n.welcomeAddGoogleBody,
      ok: context.l10n.welcomeAddAccount,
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
      showHint(context, context.l10n.welcomeOpenSettings);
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
                              context.l10n.welcomeTitle,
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
                                context.l10n.welcomeBody,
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
                                label: context.l10n.welcomeGoogle,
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
                                Text(context.l10n.welcomeDemo, textAlign: TextAlign.center, style: small)
                              else
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(text: context.l10n.welcomeAgree),
                                      TextSpan(
                                        text: context.l10n.welcomeTerms,
                                        recognizer: _openTerms,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: strong,
                                          decoration: TextDecoration.underline,
                                          decorationColor: strong,
                                        ),
                                      ),
                                      TextSpan(text: context.l10n.welcomeAnd),
                                      TextSpan(
                                        text: context.l10n.welcomePrivacy,
                                        recognizer: _openPrivacy,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: strong,
                                          decoration: TextDecoration.underline,
                                          decorationColor: strong,
                                        ),
                                      ),
                                      TextSpan(text: context.l10n.welcomeAge),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                  style: small,
                                ),
                              // Google Play's reviewers get in here too: what they're told to
                              // tap is in docs/play-store-listing.md.
                              if (!backend.isSimulated)
                                TextButton(
                                  onPressed: _busy ? null : () => context.push('/email'),
                                  style: TextButton.styleFrom(
                                    foregroundColor: strong,
                                    textStyle: small.copyWith(fontSize: 14),
                                  ),
                                  child: Text(context.l10n.welcomeEmail, textAlign: TextAlign.center),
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
              const PositionedDirectional(
                end: -170,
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
              PositionedDirectional(
                end: -54,
                top: height - 240,
                child: Image.asset('assets/onboarding/ob3_mascots.png', width: 292, height: 323)
                    .animate()
                    .fadeIn(duration: 500.ms)
                    .slideY(begin: 0.12, end: 0, duration: 700.ms, curve: Curves.easeOutBack)
                    // Gentle bob once it has risen in.
                    .animate(onPlay: loopUnlessStill(context, reverse: true), delay: 700.ms)
                    .moveY(begin: 0, end: -6, duration: 1800.ms, curve: Curves.easeInOut),
              ),
              PositionedDirectional(
                start: 33,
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
    // The colours of the real photo widget.
    final p = paletteFor(WidgetThemes.classic, WidgetTile.photo);
    return Container(
      width: 109,
      height: 109,
      decoration: BoxDecoration(
        color: p.bg,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [BoxShadow(color: Color(0x40311A8C), blurRadius: 22, offset: Offset(0, 10))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: p.disc,
              border: Border.all(color: p.chip, width: 5),
            ),
            child: AppIcon(AppIcons.mail, size: 18, color: p.text),
          ),
          const SizedBox(height: 10),
          Text(
            context.l10n.welcomeMissYou,
            textAlign: TextAlign.center,
            textScaler: TextScaler.noScaling,
            style: TextStyle(fontFamily: AppTheme.fontFamily, fontWeight: FontWeight.w700, fontSize: 13, color: p.text),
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
          PlainPageHeader(title: context.l10n.meEditProfile, boxed: true),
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
                        context.l10n.profileName,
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
                        decoration: InputDecoration(
                          isDense: true,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          filled: false,
                          counterText: '',
                          hintText: context.l10n.profileHint,
                          contentPadding: const EdgeInsets.symmetric(vertical: 6),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 100.ms, duration: 400.ms),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 8, 0),
                  child: Text(
                    '${context.l10n.digits(_name.text.length)}/${context.l10n.digits(24)}',
                    textAlign: TextAlign.end,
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
                  label: context.l10n.profileSave,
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
        body: ClockFade(
          child: CustomScrollView(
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
                                  offset: Offset(context.isRtl ? 8 : -8, 0),
                                  child: HeaderIconButton(
                                    icon: AppIcons.arrowBack,
                                    tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                                    onTap: () => Navigator.of(context).maybePop(),
                                  ),
                                ),
                                const SizedBox(height: 16),
                              ],
                              Text(
                                widget.editing ? context.l10n.meEditProfile : context.l10n.profileTitle,
                                style: TextStyle(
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
                                context.l10n.profileShows,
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
                                padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
                                child: Text(
                                  context.l10n.profileName,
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
                                  hint: context.l10n.profileHint,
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
                                label: widget.editing ? context.l10n.profileSave : context.l10n.profileContinue,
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
                                        child: Text(
                                          context.l10n.signOut,
                                          style: const TextStyle(fontWeight: FontWeight.w700),
                                        ),
                                      ),
                                    ),
                                    Container(width: 1, height: 16, color: context.cs.outlineVariant),
                                    Expanded(
                                      child: TextButton(
                                        onPressed: () => confirmDeleteAccount(context, ref),
                                        style: TextButton.styleFrom(foregroundColor: SoftTone.red.icon),
                                        child: Text(
                                          context.l10n.profileDelete,
                                          style: const TextStyle(fontWeight: FontWeight.w700),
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
              PositionedDirectional(
                end: -6,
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
                        label: context.l10n.profilePhoto,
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
                                PositionedDirectional(
                                  end: 0,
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
                      Text(
                        context.l10n.profileTapPhoto,
                        style: const TextStyle(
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
      label: context.l10n.profilePhoto,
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
              PositionedDirectional(
                end: -2,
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
                      context.l10n.profileAge,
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
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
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
            ClockFade(
              child: CustomScrollView(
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
                                    context.l10n.connectedTitle(name),
                                    style: TextStyle(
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
                                          context.l10n.connectedBody,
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
                                    label: context.l10n.connectedSetUp,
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
          PositionedDirectional(start: 0, top: 0, child: _ringed(me, mePhoto)),
          PositionedDirectional(end: 0, top: 0, child: _ringed(partner, partnerPhoto)),
          // Heart badge where the two meet.
          PositionedDirectional(
            start: _size - _overlap / 2 - 21,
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
          const PositionedDirectional(
            start: -22,
            top: 4,
            child: AppIcon(AppIcons.autoAwesomeFilled, size: 20, color: Color(0xFFFFD1EC)),
          ),
          const PositionedDirectional(
            end: -18,
            bottom: 18,
            child: AppIcon(AppIcons.autoAwesomeFilled, size: 14, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

/// Explanation before asking for POST_NOTIFICATIONS (plan section 13).
class NotificationsPermissionScreen extends ConsumerWidget {
  const NotificationsPermissionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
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
                              context.l10n.askNotifyTitle(name),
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
                              context.l10n.askNotifyBody(name),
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
                                label: context.l10n.askNotifyOn,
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
                                      ref.read(backendProvider).registerDevice(askPermission: !android).catchError((
                                        Object e,
                                      ) {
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
                                  context.l10n.commonNotNow,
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
class _NotifyHero extends ConsumerWidget {
  const _NotifyHero({required this.height, required this.name});

  final double height;
  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                  PositionedDirectional(
                    end: 6,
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
          PositionedDirectional(
            start: 22,
            top: mid - 128,
            child: Transform.rotate(
              angle: -0.05,
              child: SampleNotice(
                icon: AppIcons.photo,
                tone: SoftTone.pink,
                title: name,
                text: context.l10n.askNotifySample,
              ),
            ).animate().fadeIn(delay: 300.ms, duration: 450.ms).slideX(begin: -0.15, end: 0),
          ),
          PositionedDirectional(
            end: 22,
            top: mid + 70,
            child: Transform.rotate(
              angle: 0.04,
              child: SampleNotice(
                icon: AppIcons.favorite,
                tone: SoftTone.violet,
                title: name,
                text: '${context.l10n.homeHeartTap} ${ref.watch(pairModeProvider).warm}',
              ),
            ).animate().fadeIn(delay: 450.ms, duration: 450.ms).slideX(begin: 0.15, end: 0),
          ),
        ],
      ),
    );
  }
}

/// Small white notification card (illustration only).
class SampleNotice extends StatelessWidget {
  const SampleNotice({required this.icon, required this.tone, required this.title, required this.text, super.key});

  final IconData icon;
  final SoftTone tone;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 220),
      padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 14, 8),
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
