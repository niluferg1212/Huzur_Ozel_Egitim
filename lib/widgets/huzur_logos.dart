import 'package:flutter/material.dart';

class HuzurLogos extends StatelessWidget {
  const HuzurLogos({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Logo(path: 'assets/images/logo_disleksi.PNG'),
        SizedBox(width: 8),
        _Logo(path: 'assets/images/logo_isitme.PNG'),
      ],
    );
  }
}

class _Logo extends StatelessWidget {
  final String path;

  const _Logo({required this.path});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      padding: const EdgeInsets.all(4),
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: ClipOval(
        child: Image.asset(
          path,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.image_outlined, color: Colors.grey);
          },
        ),
      ),
    );
  }
}