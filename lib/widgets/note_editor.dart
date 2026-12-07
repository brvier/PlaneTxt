import 'package:flutter/material.dart';
import 'package:planetxt/l10n/l10n.dart';
import 'package:planetxt/models/note_file.dart';
import 'package:planetxt/widgets/markdown_editor.dart';

class NoteEditor extends StatefulWidget {
  final NoteFile note;
  final String? diskContent;
  final EditorSave onSave;
  final EditorSave? onAutoSave;
  final Future<void> Function(String content)? onSaveCopy;

  const NoteEditor({
    super.key,
    required this.note,
    required this.diskContent,
    required this.onSave,
    this.onAutoSave,
    this.onSaveCopy,
  });

  @override
  State<NoteEditor> createState() => NoteEditorState();
}

class NoteEditorState extends State<NoteEditor> {
  @override
  Widget build(BuildContext context) {
    return MarkdownEditor(
      initialContent: widget.note.content,
      diskContent: widget.diskContent,
      onSave: widget.onSave,
      onAutoSave: widget.onAutoSave,
      onSaveCopy: widget.onSaveCopy,
      title: widget.note.displayName,
      hintText: context.l10n.editorNoteHint,
      mode: EditorMode.fullscreen,
      showHeaderButton: true,
      showCodeButton: true,
      showToggleTodo: true, // Same as fullscreen daily editor
      showSaveButton: true,
      saveSuccessMessage: context.l10n.editorNoteSaved,
    );
  }
}
