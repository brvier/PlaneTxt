import 'package:flutter/material.dart';
import 'package:planetxt/l10n/l10n.dart';
import 'package:planetxt/widgets/inline_markdown.dart';

class RefillTodo {
  /// The task text, without its `- [ ]` marker.
  final String text;
  final String sourceDate;
  final String sourceDateDisplay;

  RefillTodo({
    required this.text,
    required this.sourceDate,
    required this.sourceDateDisplay,
  });

  String get content => '- [ ] $text';
}

class RefillDialog extends StatefulWidget {
  /// Undone todos, grouped by [RefillTodo.sourceDate] in the order given.
  final List<RefillTodo> undoneTodos;

  /// Called with the chosen todos, and whether they leave their day
  /// ([move]) or are copied.
  final void Function(List<RefillTodo> todos, {required bool move}) onRefill;

  /// Indexes into [undoneTodos] selected when the dialog opens.
  final Set<int> initiallySelected;

  const RefillDialog({
    super.key,
    required this.undoneTodos,
    required this.onRefill,
    this.initiallySelected = const {},
  });

  @override
  State<RefillDialog> createState() => _RefillDialogState();
}

class _RefillDialogState extends State<RefillDialog> {
  // Indexes into undoneTodos: the same text can be undone on several days.
  late final Set<int> _selected = {...widget.initiallySelected};
  bool _move = true;

  /// Rows of the list: a day's header (its first todo's index, negated
  /// minus one) followed by that day's todo indexes.
  List<int> get _rows {
    final rows = <int>[];
    String? day;
    for (var i = 0; i < widget.undoneTodos.length; i++) {
      if (widget.undoneTodos[i].sourceDate != day) {
        day = widget.undoneTodos[i].sourceDate;
        rows.add(-i - 1);
      }
      rows.add(i);
    }
    return rows;
  }

  Iterable<int> _indexesOfDay(String date) => [
        for (var i = 0; i < widget.undoneTodos.length; i++)
          if (widget.undoneTodos[i].sourceDate == date) i,
      ];

  @override
  Widget build(BuildContext context) {
    final rows = _rows;
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.refillTitle),
      content: SizedBox(
        width: double.maxFinite,
        height: 420,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<bool>(
                segments: [
                  ButtonSegment(
                    value: true,
                    label: Text(l10n.refillMove),
                    icon: const Icon(Icons.drive_file_move_outline),
                  ),
                  ButtonSegment(
                    value: false,
                    label: Text(l10n.refillCopy),
                    icon: const Icon(Icons.copy),
                  ),
                ],
                selected: {_move},
                onSelectionChanged: (value) =>
                    setState(() => _move = value.first),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _move ? l10n.refillMoveHelp : l10n.refillCopyHelp,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Row(
              children: [
                TextButton(
                  onPressed: () => setState(() => _selected.addAll(
                      List.generate(widget.undoneTodos.length, (i) => i))),
                  child: Text(l10n.refillSelectAll),
                ),
                const SizedBox(width: 8),
                TextButton(
                  onPressed: () => setState(_selected.clear),
                  child: Text(l10n.refillSelectNone),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: rows.length,
                itemBuilder: (context, index) {
                  final row = rows[index];
                  if (row < 0) return _dayHeader(widget.undoneTodos[-row - 1]);
                  final todo = widget.undoneTodos[row];
                  return CheckboxListTile(
                    title: InlineMarkdown(data: todo.text),
                    value: _selected.contains(row),
                    onChanged: (value) => setState(() {
                      if (value ?? false) {
                        _selected.add(row);
                      } else {
                        _selected.remove(row);
                      }
                    }),
                    dense: true,
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        TextButton(
          onPressed: _selected.isEmpty
              ? null
              : () {
                  final selectedTodos = [
                    for (var i = 0; i < widget.undoneTodos.length; i++)
                      if (_selected.contains(i)) widget.undoneTodos[i],
                  ];
                  widget.onRefill(selectedTodos, move: _move);
                  Navigator.of(context).pop();
                },
          child: Text(_move ? l10n.refillMoveHere : l10n.refillCopyHere),
        ),
      ],
    );
  }

  /// A day's header, with a checkbox for all of its todos.
  Widget _dayHeader(RefillTodo first) {
    final indexes = _indexesOfDay(first.sourceDate).toList();
    final selected = indexes.where(_selected.contains).length;
    return CheckboxListTile(
      title: Text(
        first.sourceDateDisplay,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
      tristate: true,
      value: selected == 0
          ? false
          : selected == indexes.length
              ? true
              : null,
      onChanged: (_) => setState(() {
        if (selected == indexes.length) {
          _selected.removeAll(indexes);
        } else {
          _selected.addAll(indexes);
        }
      }),
      dense: true,
      controlAffinity: ListTileControlAffinity.leading,
    );
  }
}
