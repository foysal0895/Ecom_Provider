import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../app/asset_path.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key, this.widht=120,
  });
  final double widht;
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(AssetPaths.logoSvg,width: 120,);
  }
}