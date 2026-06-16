import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../screens/login_screen.dart';

class LogoWidget extends StatelessWidget {
  final double size;
  final bool showText;
  final bool isClickable;

  const LogoWidget({
    super.key,
    this.size = 40,
    this.showText = true,
    this.isClickable = true,
  });

  @override
  Widget build(BuildContext context) {
    final logoContent = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Imagem da logo
        Image.asset(
          'assets/images/logo_codiwheel.png',
          width: size,
          height: size,
          errorBuilder: (context, error, stackTrace) {
            // Fallback caso a imagem não exista
            return Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: AppColors.primaryBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  'CW',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            );
          },
        ),
        if (showText) ...[
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'codiwheel',
                style: TextStyle(
                  color: AppColors.primaryBlue,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              const Text(
                'ACESSIBILIDADE EM MOVIMENTO',
                style: TextStyle(
                  color: AppColors.primaryBlue,
                  fontSize: 8,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ],
    );

    if (isClickable) {
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          );
        },
        child: logoContent,
      );
    }

    return logoContent;
  }
}