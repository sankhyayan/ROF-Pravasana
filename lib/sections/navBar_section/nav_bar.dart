import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';
import 'package:website/data/content.dart';
import 'package:website/sections/navBar_section/widgets/nav_button.dart';
import 'package:website/sections/navBar_section/widgets/nav_popup.dart';

class TopNav extends StatefulWidget {
  const TopNav({super.key, required this.onJump});
  final void Function(String key) onJump;

  @override
  State<TopNav> createState() => _TopNavState();
}

class _TopNavState extends State<TopNav>
    with SingleTickerProviderStateMixin {
  bool _isMenuOpen = false;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    setState(() {
      _isMenuOpen = !_isMenuOpen;
      if (_isMenuOpen) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWide = width > 900; // breakpoint

    return Row(
      children: [
        const SizedBox(width: 8),
        const Icon(Icons.apartment, size: 26, weight: 100, color: AppConst.primaryColor,),
        const SizedBox(width: 8),
        Text(
          AppConst.appName,
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w800,color: AppConst.primaryColor),
        ),
        const Spacer(),
        if (isWide)
          ...[
            for (final item in NavBArItems.navItems)
              NavButton(
                item: item,
                onTap: () => widget.onJump(item),
              )
          ]
        else
          NavPopup(
            animationController: _animationController,
            onJump: widget.onJump,
            toggleMenu: _toggleMenu,
          ),
      ],
    );
  }
}
