import 'dart:async';
import 'dart:convert';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/loader.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/voice.dart';
import 'package:closer_app/features/chat/chat_library.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

Future<void> openChatLibrary(BuildContext context) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => SizedBox(height: MediaQuery.sizeOf(context).height * 0.94, child: const ChatLibraryScreen()),
);

class ChatLibraryScreen extends ConsumerWidget {
  const ChatLibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uid = ref.watch(authUidProvider).value;
    final pairId = ref.watch(pairIdProvider);
    if (uid == null || pairId == null) {
      return Scaffold(
        body: SafeArea(child: Center(child: Text(context.l10n.libraryUnavailable))),
      );
    }
    return _LibraryBody(key: ValueKey((uid, pairId)), uid: uid, pairId: pairId);
  }
}

class _LibraryBody extends ConsumerStatefulWidget {
  const _LibraryBody({required this.uid, required this.pairId, super.key});
  final String uid;
  final String pairId;
  @override
  ConsumerState<_LibraryBody> createState() => _LibraryBodyState();
}

class _LibraryBodyState extends ConsumerState<_LibraryBody> {
  late final _history = ChatHistoryBrowser(ref.read(backendProvider), widget.pairId);
  final _text = TextEditingController();
  String _query = '';
  bool _starred = false;
  MessageType? _type;
  Timer? _debounce;
  Timer? _expiry;
  bool _searching = false;
  int _searchRun = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_history.start());
  }

  @override
  void dispose() {
    _searchRun++;
    _debounce?.cancel();
    _expiry?.cancel();
    _text.dispose();
    _history.dispose();
    super.dispose();
  }

  Set<String> get _hidden => ref.read(chatStateProvider).value?[widget.uid]?.hidden ?? const {};

  List<ChatMessage> _found(Iterable<ChatMessage> messages) => findLibraryMessages(
    messages,
    viewer: widget.uid,
    hidden: _hidden,
    now: DateTime.now(),
    viewingStateKnown:
        ref.read(chatStateProvider).hasValue &&
        !ref.read(chatStateProvider).hasError &&
        !ref.read(chatStateProvider).isLoading,
    query: _query,
    type: _type,
  );

  void _changed(String value) {
    _searchRun++;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      if (mounted) {
        setState(() {
          _query = value;
          _searching = false;
        });
      }
    });
  }

  Future<void> _older() async {
    final run = ++_searchRun;
    final count = _found(_history.messages).length;
    setState(() => _searching = true);
    try {
      do {
        await _history.older();
      } while (mounted &&
          run == _searchRun &&
          _history.hasMore &&
          !_history.failed &&
          _found(_history.messages).length <= count);
    } finally {
      if (mounted && run == _searchRun) setState(() => _searching = false);
    }
  }

  void _expireAt(Iterable<ChatMessage> messages) {
    _expiry?.cancel();
    final now = DateTime.now();
    final dates = [
      for (final message in messages)
        if (message.expiresAt case final at? when at.isAfter(now)) at,
    ]..sort();
    if (dates.isNotEmpty) {
      _expiry = Timer(dates.first.difference(now) + const Duration(milliseconds: 2), () {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(chatStateProvider);
    final stars = ref.watch(starredMessageIdsProvider(widget.pairId));
    final ids = (stars.isLoading || stars.hasError ? <String>[] : stars.value?.toList() ?? <String>[])..sort();
    final starred = _starred
        ? ref.watch(libraryMessagesByIdsProvider((pairId: widget.pairId, ids: jsonEncode(ids))))
        : null;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Column(
        children: [
          PlainPageHeader(
            title: context.l10n.libraryTitle,
            actions: [
              CircleIconButton(
                icon: AppIcons.refresh,
                tooltip: context.l10n.libraryRefresh,
                onTap: () {
                  _searchRun++;
                  setState(() => _searching = false);
                  if (_starred) {
                    ref
                      ..invalidate(starredMessageIdsProvider(widget.pairId))
                      ..invalidate(libraryMessagesByIdsProvider);
                  } else {
                    unawaited(_history.start());
                  }
                },
              ),
            ],
          ),
          Expanded(
            child: ListenableBuilder(
              listenable: _history,
              builder: (context, _) {
                final failed = _starred ? stars.hasError || starred!.hasError : _history.failed;
                final loading = _starred ? stars.isLoading || starred!.isLoading : _history.loading;
                final source = failed || loading
                    ? const <ChatMessage>[]
                    : _starred
                    ? (starred!.value ?? const <ChatMessage>[])
                    : _history.messages;
                final found = _found(source);
                _expireAt(source);
                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                  children: [
                    Padding(
                      padding: EdgeInsets.zero,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(context.l10n.librarySearch, style: context.tt.bodyMedium),
                          const SizedBox(height: 6),
                          Semantics(
                            label: context.l10n.librarySearch,
                            child: TextField(
                              controller: _text,
                              onChanged: _changed,
                              maxLength: 200,
                              autocorrect: false,
                              enableSuggestions: false,
                              enableIMEPersonalizedLearning: false,
                              decoration: const InputDecoration(counterText: '', prefixIcon: AppIcon(AppIcons.search)),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              ChoiceChip(
                                label: _ChipLabel(context.l10n.libraryAll, selected: !_starred),
                                selected: !_starred,
                                onSelected: (_) => setState(() {
                                  _starred = false;
                                  _searchRun++;
                                  _searching = false;
                                }),
                              ),
                              ChoiceChip(
                                label: _ChipLabel(context.l10n.libraryStarred, selected: _starred),
                                selected: _starred,
                                onSelected: (_) => setState(() {
                                  _starred = true;
                                  _searchRun++;
                                  _searching = false;
                                }),
                              ),
                              for (final (type, label) in [
                                (MessageType.text, context.l10n.libraryText),
                                (MessageType.photo, context.l10n.libraryPhotos),
                                (MessageType.voice, context.l10n.libraryVoice),
                              ])
                                FilterChip(
                                  label: _ChipLabel(label, selected: _type == type),
                                  selected: _type == type,
                                  onSelected: (on) => setState(() {
                                    _type = on ? type : null;
                                    _searchRun++;
                                    _searching = false;
                                  }),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _starred ? context.l10n.libraryPrivateHint : context.l10n.libraryHint,
                      style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
                    ),
                    const SizedBox(height: 12),
                    if (failed) Text(context.l10n.libraryError),
                    if (!loading && !failed && found.isEmpty)
                      Text(_starred ? context.l10n.libraryStarEmpty : context.l10n.libraryEmpty),
                    for (final message in found)
                      _LibraryResult(
                        message: message,
                        pairId: widget.pairId,
                        uid: widget.uid,
                        starred: stars.value?.contains(message.id) ?? false,
                      ),
                    if (loading) const Center(child: AppLoader()),
                    if (!_starred && _history.fromCache) Text(context.l10n.libraryOffline),
                    if (!_starred && (_searching || (_history.hasMore && !loading && !failed)))
                      PillButton(
                        label: _searching ? context.l10n.libraryStop : context.l10n.libraryOlder,
                        icon: AppIcons.search,
                        onPressed: _searching
                            ? () => setState(() {
                                _searchRun++;
                                _searching = false;
                              })
                            : _older,
                      ),
                    if (_searching) Semantics(liveRegion: true, child: Text(context.l10n.librarySearching)),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// White on the chosen pill's violet; the text style's own dark colour otherwise.
class _ChipLabel extends StatelessWidget {
  const _ChipLabel(this.text, {required this.selected});
  final String text;
  final bool selected;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: context.tt.labelLarge?.copyWith(color: selected ? Colors.white : null));
}

class _LibraryResult extends ConsumerWidget {
  const _LibraryResult({required this.message, required this.pairId, required this.uid, required this.starred});
  final ChatMessage message;
  final String pairId;
  final String uid;
  final bool starred;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: CloserCard(
      onTap: () => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (_) => SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.85,
          child: _MessageDetail(pairId: pairId, uid: uid, messageId: message.id),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              AppIcon(switch (message.type) {
                MessageType.photo => AppIcons.photo,
                MessageType.voice => AppIcons.mic,
                _ => AppIcons.chatBubble,
              }, color: context.cs.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  dateAndTime('d MMM yyyy', message.createdAt.toLocal(), l10n: context.l10n),
                  style: context.tt.labelSmall,
                ),
              ),
              IconButton(
                tooltip: starred ? context.l10n.libraryUnstar : context.l10n.libraryStar,
                icon: AppIcon(starred ? AppIcons.starFilled : AppIcons.star),
                onPressed: () => changeChatStar(context, ref, pairId, message.id, !starred),
              ),
            ],
          ),
          Text(
            message.text.isNotEmpty
                ? message.text
                : message.type == MessageType.photo
                ? context.l10n.libraryPhotos
                : context.l10n.libraryVoice,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: context.tt.bodyLarge,
          ),
        ],
      ),
    ),
  );
}

Future<void> changeChatStar(BuildContext context, WidgetRef ref, String pairId, String messageId, bool starred) async {
  final l10n = context.l10n;
  try {
    await ref
        .read(backendProvider)
        .setMessageStarred(pairId, messageId, starred: starred)
        .timeout(const Duration(seconds: 12));
  } on Object {
    if (context.mounted) showToast(context, l10n.libraryStarFailed);
  }
}

class _MessageDetail extends ConsumerStatefulWidget {
  const _MessageDetail({required this.pairId, required this.uid, required this.messageId});
  final String pairId;
  final String uid;
  final String messageId;
  @override
  ConsumerState<_MessageDetail> createState() => _MessageDetailState();
}

class _MessageDetailState extends ConsumerState<_MessageDetail> {
  Timer? _expiry;
  late final AppLifecycleListener _lifecycle;
  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () {
        if (mounted) setState(() {});
      },
    );
  }

  @override
  void dispose() {
    _expiry?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _expiry?.cancel();
    final validScope = ref.watch(authUidProvider).value == widget.uid && ref.watch(pairIdProvider) == widget.pairId;
    final state = ref.watch(chatStateProvider);
    final hidden = state.value?[widget.uid]?.hidden ?? const <String>{};
    final values = validScope
        ? ref.watch(libraryMessagesByIdsProvider((pairId: widget.pairId, ids: jsonEncode([widget.messageId]))))
        : const AsyncData(<ChatMessage>[]);
    final message = values.hasError ? null : values.value?.firstOrNull;
    final visible =
        message != null &&
        libraryMessageVisible(
          message,
          viewer: widget.uid,
          hidden: hidden,
          now: DateTime.now(),
          viewingStateKnown: state.hasValue && !state.hasError && !state.isLoading,
        );
    final expires = visible ? message.expiresAt : null;
    if (expires != null && expires.isAfter(DateTime.now())) {
      _expiry = Timer(expires.difference(DateTime.now()) + const Duration(milliseconds: 2), () {
        if (mounted) setState(() {});
      });
    }
    final image = visible && message.type == MessageType.photo
        ? ref.watch(imageUrlProvider(message.mediaPath)).value
        : null;
    return Scaffold(
      body: Column(
        children: [
          PlainPageHeader(title: context.l10n.libraryTitle),
          Expanded(
            child: values.isLoading
                ? const Center(child: AppLoader())
                : !visible
                ? Center(child: Text(context.l10n.libraryUnavailable))
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (message.type == MessageType.photo && image == null) const AppIcon(AppIcons.photo, size: 80),
                        if (message.type == MessageType.photo && image != null)
                          AspectRatio(aspectRatio: 1, child: InteractiveViewer(child: AppImage(image))),
                        if (message.type == MessageType.voice && message.mediaPath != null)
                          VoicePlayer(
                            mediaPath: message.mediaPath,
                            durationMs: message.durationMs,
                            markPlayedId: message.senderId == widget.uid ? null : message.id,
                          ),
                        if (message.text.isNotEmpty) SelectableText(message.text, style: context.tt.bodyLarge),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
