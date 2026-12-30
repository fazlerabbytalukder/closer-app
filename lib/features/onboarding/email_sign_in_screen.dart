import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Email and password: signing in, a new account, a forgotten password. Google Play's reviewers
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

  /// Making a new account instead of signing in.
  bool _creating = false;

  static const _shortest = 8;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  bool get _emailTyped => RegExp(r'^\S+@\S+\.\S+$').hasMatch(_email.text.trim());

  bool get _ready => _emailTyped && (_creating ? _password.text.length >= _shortest : _password.text.isNotEmpty);

  Future<void> _forgot() async {
    FocusScope.of(context).unfocus();
    if (!_emailTyped) return showHint(context, 'Type your email first, then tap “Forgot password?”');
    setState(() => _busy = true);
    final sent = await runAction(context, () => ref.read(backendProvider).sendPasswordReset(_email.text));
    if (!mounted) return;
    setState(() => _busy = false);
    if (sent) showToast(context, 'If that email has an account, a link is on its way. Check spam too.');
  }

  Future<void> _submit() async {
    if (!_ready || _busy) return;
    setState(() => _busy = true);
    FocusScope.of(context).unfocus();
    // Read before the await: once in, the router leaves this screen.
    final hold = ref.read(emailSigningInProvider.notifier)..value = true;
    try {
      final backend = ref.read(backendProvider);
      await runAction(
        context,
        () => _creating
            ? backend.signUpWithEmail(_email.text, _password.text)
            : backend.signInWithEmail(_email.text, _password.text),
      );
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
                                Text(
                                  _creating ? 'Create your account' : 'Sign in with email',
                                  style: const TextStyle(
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
                                  _creating
                                      ? 'We’ll send you a link to confirm your email. You can start right away.'
                                      : 'Used Google before? Go back and tap Continue with Google.',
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
                                    decoration: InputDecoration(
                                      labelText: 'Email',
                                      fillColor: fill,
                                      disabledBorder: border,
                                    ),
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
                                    autofillHints: [
                                      if (_creating) AutofillHints.newPassword else AutofillHints.password,
                                    ],
                                    decoration: InputDecoration(
                                      labelText: 'Password',
                                      helperText: _creating ? 'At least $_shortest characters' : null,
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
                                    label: _creating ? 'Create account' : 'Sign in',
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
                                  ] else ...[
                                    const SizedBox(height: 8),
                                    TextButton(
                                      onPressed: () => setState(() => _creating = !_creating),
                                      child: Text(
                                        _creating ? 'Have an account? Sign in' : 'New here? Create an account',
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    if (!_creating)
                                      TextButton(
                                        onPressed: _forgot,
                                        style: TextButton.styleFrom(foregroundColor: context.cc.muted),
                                        child: const Text('Forgot password?'),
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
