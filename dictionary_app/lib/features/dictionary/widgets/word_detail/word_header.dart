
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
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;

        return Container(
          width: double.infinity,
          margin: EdgeInsets.only(bottom: isMobile ? 10 : 14),
          padding: EdgeInsets.all(isMobile ? 18 : 26),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(
              isMobile ? 16 : 20,
            ),
            border: Border.all(
              color: const Color(0xFFE8EFED),
            ),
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
                softWrap: true,
                style: TextStyle(
                  fontSize: isMobile ? 30 : 40,
                  height: 1.3,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF263238),
                ),
              ),
              if (readings.isNotEmpty) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: readings.map((reading) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5F4F1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        reading,
                        style: TextStyle(
                          fontSize: isMobile ? 14 : 17,
                          color: const Color(0xFF168F7B),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
