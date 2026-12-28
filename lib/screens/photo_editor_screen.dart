import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PhotoEditorScreen extends StatefulWidget {
  final String title;
  final String? assetPath;

  const PhotoEditorScreen({
    super.key,
    required this.title,
    this.assetPath,
  });

  @override
  State<PhotoEditorScreen> createState() => _PhotoEditorScreenState();
}

class _PhotoEditorScreenState extends State<PhotoEditorScreen> {
  int _quarterTurns = 0;
  bool _flipH = false;
  double _brightness = 0.0;
  String _filter = 'Original';

  ColorFilter _currentColorFilter() {
    final b = _brightness * 60;
    switch (_filter) {
      case 'B&W':
        return const ColorFilter.matrix([
          0.2126, 0.7152, 0.0722, 0, 0,
          0.2126, 0.7152, 0.0722, 0, 0,
          0.2126, 0.7152, 0.0722, 0, 0,
          0, 0, 0, 1, 0,
        ]);
      case 'Cool':
        return ColorFilter.matrix([
          0.9, 0, 0, 0, b,
          0, 1.0, 0, 0, b,
          0, 0, 1.15, 0, b,
          0, 0, 0, 1, 0,
        ]);
      case 'Warm':
        return ColorFilter.matrix([
          1.12, 0, 0, 0, b,
          0, 1.02, 0, 0, b,
          0, 0, 0.88, 0, b,
          0, 0, 0, 1, 0,
        ]);
      default:
        return ColorFilter.matrix([
          1, 0, 0, 0, b,
          0, 1, 0, 0, b,
          0, 0, 1, 0, b,
          0, 0, 0, 1, 0,
        ]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final filters = ['Original', 'B&W', 'Cool', 'Warm'];
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(widget.title, style: const TextStyle(fontSize: 17)),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Photo changes saved locally.'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
              Navigator.pop(context);
            },
            child: const Text('Save', style: TextStyle(color: AppTheme.accent, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: InteractiveViewer(
                minScale: 0.8,
                maxScale: 4.0,
                child: ColorFiltered(
                  colorFilter: _currentColorFilter(),
                  child: RotatedBox(
                    quarterTurns: _quarterTurns,
                    child: Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(_flipH ? math.pi : 0),
                      child: Image.asset(
                        widget.assetPath ?? 'assets/icon/app_icon.jpg',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
            decoration: const BoxDecoration(
              color: Color(0xFF111827),
              borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _toolButton(Icons.rotate_right_rounded, 'Rotate', () {
                      setState(() => _quarterTurns = (_quarterTurns + 1) % 4);
                    }),
                    _toolButton(Icons.flip_rounded, 'Flip', () {
                      setState(() => _flipH = !_flipH);
                    }),
                    _toolButton(Icons.refresh_rounded, 'Reset', () {
                      setState(() {
                        _quarterTurns = 0;
                        _flipH = false;
                        _brightness = 0.0;
                        _filter = 'Original';
                      });
                    }),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.brightness_6_rounded, color: AppTheme.textSecondary, size: 18),
                    Expanded(
                      child: Slider(
                        value: _brightness,
                        min: -1.0,
                        max: 1.0,
                        activeColor: AppTheme.accent,
                        onChanged: (v) => setState(() => _brightness = v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: filters.map((name) {
                    final selected = _filter == name;
                    return ChoiceChip(
                      label: Text(name),
                      selected: selected,
                      selectedColor: AppTheme.primary,
                      backgroundColor: AppTheme.surface,
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : AppTheme.textSecondary,
                        fontSize: 12,
                      ),
                      onSelected: (_) => setState(() => _filter = name),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _toolButton(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Column(
          children: [
            Icon(icon, color: AppTheme.textPrimary, size: 22),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
