import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_state.dart';
import '../../data/models/models.dart';
import '../../shared/widgets/widgets.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  String? _activeThreadId;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final threads = state.threads;

    if (_activeThreadId != null) {
      final thread = threads.firstWhere((t) => t.id == _activeThreadId);
      return _ChatView(
        thread: thread,
        onBack: () => setState(() => _activeThreadId = null),
        onSend: (text) => state.sendMessage(thread.id, text),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Messages', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        actions: [IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () {})],
      ),
      body: threads.isEmpty
          ? const Center(child: Text('Aucune conversation pour l\'instant', style: TextStyle(color: AppColors.muted)))
          : ListView.separated(
              itemCount: threads.length,
              separatorBuilder: (_, __) => const Divider(height: 1, indent: 76, color: AppColors.border2),
              itemBuilder: (_, i) => _ThreadTile(
                thread: threads[i],
                onTap: () => setState(() => _activeThreadId = threads[i].id),
              ).animate().fadeIn(delay: Duration(milliseconds: 60 * i), duration: 350.ms),
            ),
    );
  }
}

class _ThreadTile extends StatelessWidget {
  final ChatThread thread;
  final VoidCallback onTap;
  const _ThreadTile({required this.thread, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final last = thread.messages.isNotEmpty ? thread.messages.last : null;
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Stack(children: [
        AvatarWidget(initials: thread.avatar, size: 48),
        if (thread.unread > 0) Positioned(
          right: 0, top: 0,
          child: Container(
            width: 18, height: 18,
            decoration: BoxDecoration(color: AppColors.orange, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.5)),
            child: Center(child: Text('${thread.unread}', style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800))),
          ),
        ),
      ]),
      title: Row(children: [
        Expanded(child: Text(thread.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700))),
        Text(thread.lastTime, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
      ]),
      subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(thread.contextLabel, style: const TextStyle(fontSize: 11, color: AppColors.orange, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
        const SizedBox(height: 2),
        Text(last?.text ?? '', style: TextStyle(fontSize: 13, color: thread.unread > 0 ? AppColors.text : AppColors.muted, fontWeight: thread.unread > 0 ? FontWeight.w600 : FontWeight.w400), maxLines: 1, overflow: TextOverflow.ellipsis),
      ]),
    );
  }
}

class _ChatView extends StatefulWidget {
  final ChatThread thread;
  final VoidCallback onBack;
  final void Function(String) onSend;
  const _ChatView({required this.thread, required this.onBack, required this.onSend});

  @override
  State<_ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<_ChatView> {
  final _ctrl = TextEditingController();
  final _scroll = ScrollController();

  @override
  void dispose() { _ctrl.dispose(); _scroll.dispose(); super.dispose(); }

  void _send() {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
    _ctrl.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    });
  }

  @override
  Widget build(BuildContext context) {
    final thread = widget.thread;
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20), onPressed: widget.onBack),
        title: Row(children: [
          AvatarWidget(initials: thread.avatar, size: 36),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(thread.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
            Text(thread.contextLabel, style: const TextStyle(fontSize: 11, color: AppColors.orange, fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis),
          ])),
        ]),
        actions: [
          IconButton(icon: const Icon(Icons.phone_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Context banner
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppColors.panel, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border2)),
            child: Row(children: [
              NetImage(url: thread.contextImage, width: 44, height: 44, borderRadius: BorderRadius.circular(10)),
              const SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Annonce', style: TextStyle(fontSize: 10, color: AppColors.muted, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                Text(thread.contextLabel, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
              ])),
            ]),
          ),

          // Messages
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: thread.messages.length,
              itemBuilder: (_, i) {
                final msg = thread.messages[i];
                final isMe = msg.author == 'me';
                return Align(
                  alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
                    margin: const EdgeInsets.only(bottom: 8),
                    child: Column(
                      crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: isMe ? AppColors.orange : AppColors.panel,
                            borderRadius: BorderRadius.only(
                              topLeft: const Radius.circular(18),
                              topRight: const Radius.circular(18),
                              bottomLeft: Radius.circular(isMe ? 18 : 4),
                              bottomRight: Radius.circular(isMe ? 4 : 18),
                            ),
                            border: isMe ? null : Border.all(color: AppColors.border2),
                          ),
                          child: Text(msg.text, style: TextStyle(fontSize: 14, color: isMe ? Colors.white : AppColors.text, height: 1.4)),
                        ),
                        const SizedBox(height: 3),
                        Text(msg.time, style: const TextStyle(fontSize: 10, color: AppColors.muted)),
                      ],
                    ),
                  ).animate().fadeIn(duration: 200.ms).slideY(begin: 0.1, end: 0),
                );
              },
            ),
          ),

          // Input bar
          Container(
            padding: EdgeInsets.fromLTRB(12, 10, 12, MediaQuery.of(context).padding.bottom + 10),
            decoration: const BoxDecoration(color: AppColors.panel, border: Border(top: BorderSide(color: AppColors.border2))),
            child: Row(children: [
              IconButton(icon: const Icon(Icons.attach_file_rounded, color: AppColors.muted), onPressed: () {}),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(24), border: Border.all(color: AppColors.border)),
                  child: TextField(
                    controller: _ctrl,
                    decoration: const InputDecoration(hintText: 'Écrire un message…', border: InputBorder.none, enabledBorder: InputBorder.none, focusedBorder: InputBorder.none, filled: false),
                    style: const TextStyle(fontSize: 15),
                    maxLines: null,
                    onSubmitted: (_) => _send(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _send,
                child: Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(color: AppColors.orange, shape: BoxShape.circle),
                  child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
