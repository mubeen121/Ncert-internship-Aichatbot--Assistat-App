import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Custom app bar with a black-to-red gradient, bot avatar,
/// online status, and a "clear chat" action button.
class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onClear;

  const ChatAppBar({super.key, required this.onClear});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.appBarGradient,
        boxShadow: [
          BoxShadow(color: Colors.black45, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.brightRed, width: 1.2),
                ),
                child: const Icon(Icons.smart_toy_rounded,
                    color: AppColors.brightRed, size: 22),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "AI Assistant",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "● Online",
                      style: TextStyle(
                        color: Color(0xFFFF8A80),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: "Clear chat",
                onPressed: onClear,
                icon: const Icon(Icons.delete_outline_rounded,
                    color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}
