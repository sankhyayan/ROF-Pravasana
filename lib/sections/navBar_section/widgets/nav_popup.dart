import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';
import 'package:website/data/content.dart';

/// Popup menu for smaller screens
class NavPopup extends StatelessWidget {
  final AnimationController animationController;
  final void Function(String key) onJump;
  final VoidCallback toggleMenu;

  const NavPopup({
    super.key,
    required this.animationController,
    required this.onJump,
    required this.toggleMenu,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: 'Menu',
      icon: AnimatedIcon(
        icon: AnimatedIcons.menu_close,
        progress: animationController,
        size: 28,
        color: AppConst.primaryColor,
      ),
      onSelected: (value) {
        onJump(value);
        toggleMenu();
      },
      onCanceled: toggleMenu,
      onOpened: toggleMenu,
      itemBuilder: (context) => [
        for (final item in NavBArItems.navItems)
          PopupMenuItem<String>(
            value: item,
            child: Container(
              decoration: item == "Contact"
                  ? BoxDecoration(
                      color: AppConst.primaryColor,
                      borderRadius: BorderRadius.circular(8),
                    )
                  : null,
              padding:
                  const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              child: Row(
                children: [
                  const Icon(Icons.chevron_right,
                      size: 18, color: AppConst.primaryColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: item == "Contact"
                                ? Colors.white
                                : AppConst.primaryColor,
                            fontWeight: item == "Contact"
                                ? FontWeight.w800
                                : FontWeight.w600,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
      offset: const Offset(0, 40),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      color: Colors.white,
      elevation: 6,
    );
  }
}
