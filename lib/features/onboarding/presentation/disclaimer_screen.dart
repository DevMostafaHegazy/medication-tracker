import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/sync_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/haptics.dart';
import '../../settings/providers/settings_controller.dart';
import 'notice_content.dart';

/// Required first-launch notice. Acceptance is only enabled after the reader
/// reaches the end of the content, and is stored with the notice version and
/// an acceptance timestamp.
class DisclaimerScreen extends ConsumerStatefulWidget {
  const DisclaimerScreen({super.key});

  @override
  ConsumerState<DisclaimerScreen> createState() => _DisclaimerScreenState();
}

class _DisclaimerScreenState extends ConsumerState<DisclaimerScreen> {
  final ScrollController _controller = ScrollController();
  bool _atEnd = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_syncEnd);
    _checkAfterLayout();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _checkAfterLayout();
  }

  void _checkAfterLayout() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _syncEnd();
    });
  }

  void _syncEnd() {
    if (!_controller.hasClients) return;
    final ScrollPosition position = _controller.position;
    final bool atEnd =
        position.maxScrollExtent <= 0.5 ||
        position.pixels >= position.maxScrollExtent - 4;
    if (atEnd != _atEnd && mounted) {
      setState(() => _atEnd = atEnd);
    }
  }

  Future<void> _accept() async {
    if (!_atEnd || _busy) return;
    setState(() => _busy = true);
    Haptics.success();
    await ref.read(settingsControllerProvider.notifier).acceptDisclaimer();
    unawaited(ref.read(syncServiceProvider).requestPermissions());
    if (mounted) setState(() => _busy = false);
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_syncEnd)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return Scaffold(
      backgroundColor: context.appColors.background,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: SingleChildScrollView(
                controller: _controller,
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.xl,
                  AppSpacing.xl,
                  AppSpacing.xl,
                  AppSpacing.lg,
                ),
                child: const NoticeContent(),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.xl,
                0,
                AppSpacing.xl,
                AppSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    child: _atEnd
                        ? const SizedBox.shrink()
                        : Padding(
                            key: const ValueKey<String>('scroll-hint'),
                            padding: const EdgeInsetsDirectional.only(
                              bottom: AppSpacing.sm,
                            ),
                            child: Text(
                              l10n.noticeScrollHint,
                              textAlign: TextAlign.center,
                              style: context.texts.bodySmall?.copyWith(
                                color: context.appColors.textSecondary,
                              ),
                            ),
                          ),
                  ),
                  NoticeAcceptButton(
                    busy: _busy,
                    onPressed: _atEnd && !_busy ? _accept : null,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
