import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FilesScreen extends StatelessWidget {
  const FilesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Photos', '1,248 items', Icons.photo_library_rounded, AppTheme.primary),
      ('Videos', '142 items', Icons.video_library_rounded, AppTheme.purple),
      ('Documents', '84 items', Icons.description_rounded, AppTheme.accent),
      ('APKs & Tools', '12 items', Icons.android_rounded, AppTheme.success),
      ('Backups', '19 items', Icons.backup_rounded, AppTheme.warning),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Files'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.create_new_folder_outlined, color: AppTheme.accent),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.sort_rounded, color: AppTheme.textSecondary),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final item = items[index];
          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withOpacity(0.06)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: item.$4.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(item.$3, color: item.$4, size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.$1,
                        style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.$2,
                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppTheme.textSecondary),
              ],
            ),
          );
        },
      ),
    );
  }
}
