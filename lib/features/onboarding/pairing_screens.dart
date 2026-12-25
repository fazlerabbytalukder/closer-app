import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/app/router.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/loader.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/me/settings_screens.dart'
    show confirmDeleteAccount, confirmSignOut, exportAndShareMemories;
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

/// The pair left in the last 7 days, whose memories can still be saved.
final _recentPairProvider = FutureProvider.autoDispose((ref) async {
  try {
    return await ref.watch(backendProvider).recentPair();
  } on Object {
    return null; // Offline or the call failed: just don't offer it.
  }
});

/// Couple or best friends.
class ModeScreen extends ConsumerStatefulWidget {
  const ModeScreen({super.key});

  @override
  ConsumerState<ModeScreen> createState() => _ModeScreenState();
}

class _ModeScreenState extends ConsumerState<ModeScreen> {
  PairMode _mode = PairMode.couple;
  String? _label;

  @override
  void initState() {
    super.initState();
    final me = ref.read(meProvider).value;
    _mode = me?.pendingMode ?? PairMode.couple;
    _label = RelationLabel.validFor(me?.pendingLabel, _mode);
  }

  void _setMode(PairMode m) => setState(() {
    _mode = m;
    _label = RelationLabel.validFor(_label, m);
  });

  Future<void> _next(String route) async {
    try {
      await ref.read(backendProvider).setPendingMode(_mode, label: _label);
    } on Object catch (e) {
      debugPrint('pending mode: $e'); // the next screen still works
    }
    if (mounted) unawaited(context.push(route));
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final bottom = MediaQuery.paddingOf(context).bottom;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final past = ref.watch(_recentPairProvider).value;
    // Figma style: violet header with a white title, the two mode cards over
    // its rounded edge, tinted label pills and violet pill actions.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: ClockFade(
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
                          padding: EdgeInsets.fromLTRB(24, top + 28, 24, 68),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Who are you connecting with?',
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
                                'Duosy is just for two. You can change this later.',
                                style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                  height: 1.45,
                                  color: Colors.white.withValues(alpha: 0.82),
                                ),
                              ).animate().fadeIn(delay: 100.ms, duration: 450.ms),
                            ],
                          ),
                        ),
                      ],
                    ),
                    // Mode cards over the header's rounded edge; the negative
                    // offset's gap is taken back by the padding below.
                    Transform.translate(
                      offset: const Offset(0, -44),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _ModeTile(
                              emoji: '💑',
                              title: 'My partner',
                              subtitle: 'Couple mode — love notes, spicy questions, anniversaries',
                              selected: _mode == PairMode.couple,
                              tone: SoftTone.pink,
                              onTap: () => _setMode(PairMode.couple),
                            ),
                            const SizedBox(height: 12),
                            _ModeTile(
                              emoji: '👯',
                              title: 'My best friend',
                              subtitle: 'Best-friend mode — inside jokes, BFF questions, trips',
                              selected: _mode == PairMode.friends,
                              tone: SoftTone.violet,
                              onTap: () => _setMode(PairMode.friends),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 200.ms, duration: 450.ms).slideY(begin: 0.08, end: 0),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(20, 0, 20, bottom + 12),
                        child: Transform.translate(
                          offset: const Offset(0, -44),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Just unpaired: the shared memories stay 7 more days, then go.
                              if (past != null) ...[
                                const SizedBox(height: 16),
                                Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: SoftTone.yellow.fill(context),
                                    borderRadius: BorderRadius.circular(Radii.card),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const IconTile(icon: AppIcons.photoLibrary, tone: SoftTone.yellow),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Save your memories with ${past.partnerName}',
                                                  style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                                                ),
                                                const SizedBox(height: 2),
                                                Text(
                                                  past.partnerDeleted
                                                      ? 'They’re deleted after ${DateFormat('d MMM').format(past.until)}. '
                                                            'Export your photos and answers before then.'
                                                      : 'They’re deleted after ${DateFormat('d MMM').format(past.until)}. '
                                                            'Export your photos and answers before then, or pair with '
                                                            '${past.partnerName} again to get everything back.',
                                                  style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      PillButton(
                                        label: 'Export memories',
                                        icon: AppIcons.download,
                                        height: 44,
                                        glow: false,
                                        onPressed: () => exportAndShareMemories(
                                          context,
                                          ref.read(backendProvider),
                                          pairId: past.pairId,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                              const PageSectionTitle('They are my… (optional)'),
                              RelationLabelChips(
                                mode: _mode,
                                selected: _label,
                                onSelected: (id) => setState(() => _label = id == _label ? null : id),
                              ),
                              const SizedBox(height: 24),
                              const Spacer(),
                              // How pairing works.
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: context.cc.card,
                                  borderRadius: BorderRadius.circular(18),
                                  boxShadow: dark ? null : softCardShadow,
                                ),
                                child: Row(
                                  children: [
                                    const IconTile(icon: AppIcons.key, tone: SoftTone.blue, filled: true, size: 36),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        'One of you sends an invite code, the other enters it. That’s it, you’re connected.',
                                        style: context.tt.bodySmall?.copyWith(color: context.cc.muted, height: 1.4),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              PillButton(
                                label: 'Invite your person',
                                icon: AppIcons.sendFilled,
                                onPressed: () => _next('/invite'),
                              ),
                              const SizedBox(height: 10),
                              PillButton(
                                label: 'I have a code',
                                icon: AppIcons.keyboard,
                                glow: false,
                                color: SoftTone.violet.fill(context),
                                foreground: context.cs.primary,
                                onPressed: () => _next('/code'),
                              ),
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
                          ),
                        ),
                      ),
                    ),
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

/// Choice chips for [RelationLabel]s of one mode (used in onboarding and
/// relationship settings).
class RelationLabelChips extends StatelessWidget {
  const RelationLabelChips({required this.mode, required this.selected, required this.onSelected, super.key});

  final PairMode mode;
  final String? selected;
  final ValueChanged<String> onSelected;

  static const _tones = [SoftTone.pink, SoftTone.blue, SoftTone.pink, SoftTone.yellow, SoftTone.mint, SoftTone.violet];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final (i, l) in RelationLabel.forMode(mode).indexed)
          _LabelPill(
            label: '${l.emoji} ${l.title}',
            tone: _tones[i % _tones.length],
            selected: selected == l.id,
            onTap: () => onSelected(l.id),
          ),
      ],
    );
  }
}

/// Tinted label pill; the chosen one gets an outline and a check.
class _LabelPill extends StatelessWidget {
  const _LabelPill({required this.label, required this.tone, required this.selected, required this.onTap});

  final String label;
  final SoftTone tone;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: tone.fill(context),
        shape: StadiumBorder(side: BorderSide(color: selected ? tone.icon : Colors.transparent, width: 1.6)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (selected) ...[
                  AppIcon(AppIcons.check, size: 16, color: tone.ink(context)),
                  const SizedBox(width: 4),
                ],
                Text(label, style: context.tt.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ModeTile extends StatelessWidget {
  const _ModeTile({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.tone,
    required this.onTap,
  });

  final String emoji;
  final String title;
  final String subtitle;
  final bool selected;
  final SoftTone tone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    // White card with a soft shadow; the chosen one turns tinted with an
    // outline and a filled check.
    return Semantics(
      selected: selected,
      button: true,
      child: AnimatedContainer(
        duration: 200.ms,
        decoration: BoxDecoration(
          color: selected ? tone.fill(context) : context.cc.card,
          borderRadius: BorderRadius.circular(Radii.card),
          border: Border.all(color: selected ? tone.icon : Colors.transparent, width: 2),
          boxShadow: dark ? null : softCardShadow,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(Radii.card),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: 200.ms,
                    width: 56,
                    height: 56,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selected ? context.cc.card : tone.fill(context),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(emoji, style: const TextStyle(fontSize: 30)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: context.tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 2),
                        Text(subtitle, style: context.tt.bodySmall?.copyWith(color: context.cc.muted, height: 1.4)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  AnimatedContainer(
                    duration: 200.ms,
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selected ? tone.icon : Colors.transparent,
                      border: selected
                          ? null
                          : Border.all(color: dark ? Colors.white38 : context.cs.outlineVariant, width: 1.6),
                    ),
                    child: selected ? const AppIcon(AppIcons.check, size: 13, color: Colors.white) : null,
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

/// Shows the invite code + link and waits for the partner to join. The
/// router moves on automatically when `pairId` appears.
class InviteScreen extends ConsumerStatefulWidget {
  const InviteScreen({super.key});

  @override
  ConsumerState<InviteScreen> createState() => _InviteScreenState();
}

class _InviteScreenState extends ConsumerState<InviteScreen> {
  Invite? _invite;
  Object? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    if (_error != null) setState(() => _error = null);
    final mode = ref.read(meProvider).value?.pendingMode ?? PairMode.couple;
    try {
      final inv = await ref.read(backendProvider).createInvite(mode);
      if (mounted) setState(() => _invite = inv);
    } on Object catch (e) {
      debugPrint('createInvite failed: $e');
      if (mounted) setState(() => _error = e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final inv = _invite;
    final simulated = ref.watch(backendProvider).isSimulated;
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(Space.l),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(switch (RelationLabel.byId(ref.watch(meProvider).value?.pendingLabel)) {
                final l? => 'Invite your ${l.title.toLowerCase()}',
                null => 'Invite your person',
              }, style: context.tt.headlineSmall),
              const SizedBox(height: Space.s),
              Text(
                'Send them this code (or the link). When they enter it in Duosy, you’re connected.',
                style: context.tt.bodyLarge?.copyWith(color: context.cc.muted),
              ),
              const SizedBox(height: Space.xl),
              if (_error case final error?) ...[
                Text(
                  'Couldn’t make your invite code',
                  style: context.tt.titleMedium?.copyWith(color: context.cs.error),
                ),
                const SizedBox(height: Space.xs),
                Text(describeError(error), style: context.tt.bodyMedium?.copyWith(color: context.cc.muted)),
                const SizedBox(height: Space.l),
                CloserButton(label: 'Try again', icon: AppIcons.refresh, onPressed: _load),
              ] else if (inv == null)
                // The code card and share button, shimmering, while the code comes.
                const _InviteSkeleton()
              else ...[
                CloserCard(
                  color: context.cc.accentTint,
                  child: Column(
                    children: [
                      Text('Your code', style: context.tt.labelMedium?.copyWith(color: context.cc.muted)),
                      const SizedBox(height: Space.s),
                      Semantics(
                        label: 'Invite code ${inv.code.split('').join(' ')}',
                        child: Text(
                          inv.code,
                          style: context.tt.displaySmall?.copyWith(letterSpacing: 8, color: context.cc.accent),
                        ),
                      ),
                      const SizedBox(height: Space.s),
                      TextButton.icon(
                        onPressed: () {
                          unawaited(Clipboard.setData(ClipboardData(text: inv.code)));
                          showToast(context, 'Code copied');
                        },
                        icon: const AppIcon(AppIcons.copy, size: 18),
                        label: const Text('Copy code'),
                      ),
                      // A code still in use is reused, so it may have less than 48 hours left.
                      StreamBuilder<void>(
                        stream: Stream<void>.periodic(const Duration(seconds: 30)),
                        builder: (context, _) {
                          final left = inv.expiresAt.difference(DateTime.now());
                          final text = Text(
                            inviteTimeLeft(left),
                            style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
                          );
                          if (left > Duration.zero) return text;
                          // Ran out while waiting here: a new one, in place.
                          return Column(
                            children: [
                              text,
                              TextButton.icon(
                                onPressed: _load,
                                icon: const AppIcon(AppIcons.refresh, size: 18),
                                label: const Text('Get a new code'),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ).animate().fadeIn().scale(begin: const Offset(0.95, 0.95)),
                const SizedBox(height: Space.l),
                CloserButton(
                  label: 'Share invite link',
                  icon: AppIcons.iosShare,
                  onPressed: () async {
                    // A code that ran out is replaced before it's sent.
                    if (!inv.expiresAt.isAfter(DateTime.now())) await _load();
                    final fresh = _invite ?? inv;
                    await SharePlus.instance.share(
                      ShareParams(
                        text:
                            'Join me on Duosy 👋 so we can send things to each other’s home screen: ${fresh.link} (code ${fresh.code})',
                      ),
                    );
                  },
                ),
              ],
              const Spacer(),
              // Only once there is a code to wait on.
              if (inv != null)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const AppLoader.small(),
                    const SizedBox(width: Space.s),
                    Text('Waiting for them to join…', style: context.tt.bodyMedium?.copyWith(color: context.cc.muted)),
                  ],
                ),
              if (simulated) ...[
                const SizedBox(height: Space.s),
                Text(
                  'Demo mode: a simulated partner will join in a few seconds.',
                  textAlign: TextAlign.center,
                  style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
                ),
              ],
              const SizedBox(height: Space.m),
            ],
          ),
        ),
      ),
    );
  }
}

/// Enter a 6-character code (also reached from invite links).
class CodeScreen extends ConsumerStatefulWidget {
  const CodeScreen({super.key});

  @override
  ConsumerState<CodeScreen> createState() => _CodeScreenState();
}

class _CodeScreenState extends ConsumerState<CodeScreen> {
  final _ctrl = TextEditingController();
  final _focus = FocusNode();
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final pending = ref.read(pendingInviteProvider);
    if (pending != null) {
      _ctrl.text = pending.toUpperCase();
      if (!ref.read(pendingInviteProvider.notifier).needsConfirm) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _submit());
      }
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_ctrl.text.trim().length != 6 || _busy) return;
    setState(() => _busy = true);
    // Read before the await: once connected the router leaves this screen,
    // and ref can't be used after that.
    final pending = ref.read(pendingInviteProvider.notifier);
    final ok = await runAction(context, () => ref.read(backendProvider).acceptInvite(_ctrl.text));
    if (ok) {
      pending.set(null);
    } else {
      // An expired or used link: keep the code in the box, but don't try it
      // again by itself every time this screen opens (each try counts).
      pending.markNeedsConfirm();
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final simulated = ref.watch(backendProvider).isSimulated;
    final top = MediaQuery.paddingOf(context).top;
    final dark = Theme.of(context).brightness == Brightness.dark;
    // Figma style: violet header with a white title, a white card over its
    // rounded edge holding six code boxes and the violet Connect pill.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: ClockFade(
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
                          padding: EdgeInsets.fromLTRB(24, top + 12, 24, 92),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Transform.translate(
                                offset: const Offset(-8, 0),
                                child: HeaderIconButton(
                                  icon: AppIcons.arrowBack,
                                  tooltip: 'Back',
                                  // Opened from an invite link there is nothing to go
                                  // back to: back goes to the start of pairing
                                  // instead of leaving no way out.
                                  onTap: () => context.canPop() ? context.pop() : context.go('/mode'),
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'Enter their code',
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
                                simulated
                                    ? 'Demo mode: any 6 characters connect you with a simulated partner.'
                                    : 'Find it in their Duosy app under “Invite your person”.',
                                style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                  height: 1.45,
                                  color: Colors.white.withValues(alpha: 0.82),
                                ),
                              ).animate().fadeIn(delay: 100.ms, duration: 450.ms),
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
                                  const IconTile(icon: AppIcons.key, tone: SoftTone.violet, filled: true, size: 36),
                                  const SizedBox(width: 10),
                                  Text(
                                    'Invite code',
                                    style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              _CodeBoxes(
                                controller: _ctrl,
                                focusNode: _focus,
                                field: TextField(
                                  controller: _ctrl,
                                  focusNode: _focus,
                                  autofocus: true,
                                  maxLength: 6,
                                  textCapitalization: TextCapitalization.characters,
                                  autocorrect: false,
                                  enableSuggestions: false,
                                  showCursor: false,
                                  // The boxes underneath show the code; the field
                                  // itself is invisible but takes the typing.
                                  style: const TextStyle(color: Colors.transparent, fontSize: 1),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9]')),
                                    TextInputFormatter.withFunction((o, n) => n.copyWith(text: n.text.toUpperCase())),
                                  ],
                                  decoration: const InputDecoration(
                                    counterText: '',
                                    border: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    filled: false,
                                  ),
                                  onChanged: (_) => setState(() {}),
                                  onSubmitted: (_) => _submit(),
                                ),
                              ),
                              const SizedBox(height: 18),
                              PillButton(
                                label: 'Connect',
                                icon: AppIcons.favoriteFilled,
                                loading: _busy,
                                onPressed: _ctrl.text.trim().length == 6 ? _submit : null,
                              ),
                            ],
                          ),
                        ),
                      ).animate().fadeIn(delay: 200.ms, duration: 450.ms).slideY(begin: 0.1, end: 0),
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

/// Six rounded boxes showing the code one character each; the box to type
/// into next is outlined in violet. [field] sits invisibly on top and takes
/// the taps, typing and pasting.
class _CodeBoxes extends StatelessWidget {
  const _CodeBoxes({required this.controller, required this.focusNode, required this.field});

  final TextEditingController controller;
  final FocusNode focusNode;
  final Widget field;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([controller, focusNode]),
      builder: (context, _) {
        final text = controller.text;
        final focused = focusNode.hasFocus;
        return Semantics(
          label: 'Invite code',
          value: text,
          child: SizedBox(
            height: 58,
            child: Stack(
              children: [
                Row(
                  children: [
                    for (var i = 0; i < 6; i++) ...[
                      if (i > 0) SizedBox(width: i == 3 ? 14 : 8),
                      Expanded(
                        child: _CodeBox(
                          char: i < text.length ? text[i] : null,
                          active: focused && (i == text.length || (text.length == 6 && i == 5)),
                        ),
                      ),
                    ],
                  ],
                ),
                Positioned.fill(child: ExcludeSemantics(child: field)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CodeBox extends StatelessWidget {
  const _CodeBox({required this.char, required this.active});

  final String? char;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final filled = char != null;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: filled ? SoftTone.violet.fill(context) : context.cc.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: active
              ? context.cs.primary
              : filled
              ? Colors.transparent
              : context.cs.outlineVariant.withValues(alpha: 0.6),
          width: active ? 2 : 1.4,
        ),
      ),
      child: Text(
        char ?? '',
        style: TextStyle(
          fontFamily: AppTheme.displayFamily,
          fontVariations: AppTheme.displayVariations,
          fontWeight: FontWeight.w600,
          fontSize: 24,
          color: context.cs.onSurface,
        ),
      ),
    );
  }
}

/// What's left of an invite code: "48 hours", "3 hours", "20 minutes".
@visibleForTesting
String inviteTimeLeft(Duration left) {
  if (left <= Duration.zero) return 'This code has expired';
  final hours = (left.inMinutes / 60).ceil();
  if (hours <= 1) return left.inMinutes <= 1 ? 'Expires in a minute' : 'Expires in ${left.inMinutes} minutes';
  return 'Expires in $hours hours';
}

/// The invite card while its code is made: the same shapes, shimmering.
class _InviteSkeleton extends StatelessWidget {
  const _InviteSkeleton();

  @override
  Widget build(BuildContext context) => const Shimmer(
    child: Column(
      children: [
        SkeletonBox(height: 176, radius: 24),
        SizedBox(height: Space.l),
        SkeletonBox(height: 52, radius: 999),
        SizedBox(height: Space.m),
        SkeletonBox(width: 180, height: 14),
      ],
    ),
  );
}
