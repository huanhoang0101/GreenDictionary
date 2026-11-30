
import 'package:flutter/material.dart';

class WordHeader extends StatelessWidget {
  final String word;
  final List<String> readings;

  const WordHeader({
    super.key,
    required this.word,
    required this.readings,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF263238).withValues(alpha: 0.035),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            word,
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Color(0xFF263238),
            ),
          ),
          if (readings.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              readings.join('、'),
              style: const TextStyle(
                fontSize: 18,
                color: Color(0xFF35A995),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
