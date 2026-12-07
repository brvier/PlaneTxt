import 'package:flutter/material.dart';
import 'package:planetxt/l10n/l10n.dart';
import 'package:planetxt/providers/theme_provider.dart';
import 'package:planetxt/themes/app_themes.dart';
import 'package:provider/provider.dart';

class ThemeSelector extends StatelessWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return ListTile(
          leading: const Icon(Icons.palette),
          title: Text(context.l10n.themeColorTitle),
          subtitle: Text(AppThemes.getTheme(themeProvider.appTheme).name),
          trailing: const Icon(Icons.arrow_forward_ios),
          onTap: () => _showThemeDialog(context, themeProvider),
        );
      },
    );
  }

  void _showThemeDialog(BuildContext context, ThemeProvider themeProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.themeColorDialogTitle),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: AppTheme.values.length,
            itemBuilder: (context, index) {
              final theme = AppTheme.values[index];
              final themeData = AppThemes.getTheme(theme);
              final isSelected = themeProvider.appTheme == theme;

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 4),
                child: ListTile(
                  leading: _buildThemePreview(themeData.lightTheme),
                  title: Text(themeData.name),
                  subtitle: Text(_description(context.l10n, theme)),
                  trailing: isSelected
                      ? const Icon(Icons.check, color: Colors.green)
                      : null,
                  onTap: () {
                    themeProvider.setAppTheme(theme);
                    Navigator.of(context).pop();
                  },
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.l10n.commonCancel),
          ),
        ],
      ),
    );
  }

  /// The palette's description in the user's language; the names are the
  /// palettes' own and stay as they are.
  static String _description(AppLocalizations l10n, AppTheme theme) =>
      switch (theme) {
        AppTheme.gruvbox => l10n.themeDescriptionGruvbox,
        AppTheme.nord => l10n.themeDescriptionNord,
        AppTheme.adwaita => l10n.themeDescriptionAdwaita,
        AppTheme.monokai => l10n.themeDescriptionMonokai,
        AppTheme.everforest => l10n.themeDescriptionEverforest,
      };

  Widget _buildThemePreview(ThemeData theme) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.secondary,
            theme.colorScheme.tertiary,
          ],
        ),
      ),
      child: Icon(
        Icons.palette,
        color: theme.colorScheme.onPrimary,
        size: 20,
      ),
    );
  }
}
