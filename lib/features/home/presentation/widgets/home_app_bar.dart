import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../app/asset_path.dart';
import 'circle_icon_button.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: SvgPicture.asset(
        AssetPaths.logoSvg,
        width: 100,
        height: 32,
        fit: BoxFit.contain,
      ),
      actions: [
        CircleIconButton(
            icon: Icons.person,
            onTap: () {}
        ),
        const SizedBox(width:8),
        CircleIconButton(
            icon: Icons.call,
            onTap: () {}
        ),
        const SizedBox(width:8),
        CircleIconButton(
          icon: Icons.notifications_active_outlined,
          onTap: () {},
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
