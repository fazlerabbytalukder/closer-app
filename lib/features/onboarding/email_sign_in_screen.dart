import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Email and password, for accounts we made by hand: Google Play's reviewers
/// sign in here (functions/src/demo.ts). Everyone else uses Google.
class EmailSignInScreen extends ConsumerStatefulWidget {
  const EmailSignInScreen({super.key});

  @override
  ConsumerState<EmailSignInScreen> createState() => _EmailSignInScreenState();
}

class _EmailSignInScreenState extends ConsumerState<EmailSignInScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  bool _hidden = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  bool get _ready => _email.text.trim().contains('@') && _password.text.isNotEmpty;

  Future<void> _submit() async {
    if (!_ready || _busy) return;
    setState(() => _busy = true);
    FocusScope.of(context).unfocus();
    // Read before the await: once in, the router leaves this screen.
    final hold = ref.read(emailSigningInProvider.notifier)..value = true;
    try {
      await runAction(context, () => ref.read(backendProvider).signInWithEmail(_email.text, _password.text));
    } finally {
      hold.value = false;
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final fill = dark ? context.cs.surfaceContainerHigh : Brand.blue50;
    // Without it a dark line appears around the fields while signing in.
    final border = Theme.of(context).inputDecorationTheme.enabledBorder;
    return PopScope(
      canPop: !_busy,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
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
                                    onTap: () {
                                      if (_busy) return;
                                      context.canPop() ? context.pop() : context.go('/welcome');
                                    },
                                  ),
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'Sign in with email',
                                  style: TextStyle(
                                    fontFamily: AppTheme.displayFamily,
                                    fontVariations: AppTheme.displayVariations,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 26,
                                    height: 1.25,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Only for accounts we set up for you. New here? Go back and tap Continue with Google.',
                                  style: TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                    height: 1.45,
                                    color: Colors.white.withValues(alpha: 0.82),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Transform.translate(
                        offset: const Offset(0, -62),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: context.cc.card,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: dark ? null : softCardShadow,
                            ),
                            child: AutofillGroup(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  TextField(
                                    controller: _email,
                                    enabled: !_busy,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                    autocorrect: false,
                                    enableSuggestions: false,
                                    autofillHints: const [AutofillHints.username, AutofillHints.email],
                                    decoration: InputDecoration(labelText: 'Email', fillColor: fill, disabledBorder: border),
                                    onChanged: (_) => setState(() {}),
                                  ),
                                  const SizedBox(height: 12),
                                  TextField(
                                    controller: _password,
                                    enabled: !_busy,
                                    obscureText: _hidden,
                                    textInputAction: TextInputAction.done,
                                    autocorrect: false,
                                    enableSuggestions: false,
                                    autofillHints: const [AutofillHints.password],
                                    decoration: InputDecoration(
                                      labelText: 'Password',
                                      fillColor: fill,
                                      disabledBorder: border,
                                      suffixIcon: TextButton(
                                        onPressed: () => setState(() => _hidden = !_hidden),
                                        child: Text(_hidden ? 'Show' : 'Hide'),
                                      ),
                                    ),
                                    onChanged: (_) => setState(() {}),
                                    onSubmitted: (_) => _submit(),
                                  ),
                                  const SizedBox(height: 18),
                                  PillButton(
                                    label: 'Sign in',
                                    icon: AppIcons.person,
                                    loading: _busy,
                                    onPressed: _ready ? _submit : null,
                                  ),
                                  if (_busy) ...[
                                    const SizedBox(height: 12),
                                    Text(
                                      'Getting your account ready. This can take up to a minute.',
                                      textAlign: TextAlign.center,
                                      style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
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
      ),
    );
  }
}
