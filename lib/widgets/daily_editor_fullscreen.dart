import 'package:flutter/material.dart';
import 'package:planetxt/l10n/l10n.dart';
import 'package:planetxt/widgets/markdown_editor.dart';

class DailyEditorFullscreen extends StatefulWidget {
  final String date;
  final String initialContent;
  final String? diskContent;
  final EditorSave onSave;
  final EditorSave? onAutoSave;
  final Future<void> Function(String content)? onSaveCopy;

  const DailyEditorFullscreen({
    super.key,
    required this.date,
    required this.initialContent,
    required this.diskContent,
    required this.onSave,
    this.onAutoSave,
    this.onSaveCopy,
  });

  @override
  State<DailyEditorFullscreen> createState() => DailyEditorFullscreenState();
}

class DailyEditorFullscreenState extends State<DailyEditorFullscreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MarkdownEditor(
      initialContent: widget.initialContent,
      diskContent: widget.diskContent,
      onSave: widget.onSave,
      onAutoSave: widget.onAutoSave,
      onSaveCopy: widget.onSaveCopy,
      title: l10n.editorDailyTitle(_formatDate(widget.date)),
      hintText: l10n.editorDailyHint,
      mode: EditorMode.fullscreen,
      showHeaderButton: true,
      showCodeButton: true,
      showToggleTodo: true,
      showSaveButton: true,
      saveSuccessMessage: l10n.editorDailySaved,
    );
  }

  String _formatDate(String dateString) {
    if (dateString.length == 8) {
      final year = dateString.substring(0, 4);
      final month = dateString.substring(4, 6);
      final day = dateString.substring(6, 8);
      return '$day/$month/$year';
    }
    return dateString;
  }
}
