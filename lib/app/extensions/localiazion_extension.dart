import 'package:ecom_craftybey/l10n/app_localizations.dart';
import 'package:flutter/cupertino.dart';

extension LocaliazionExtension on BuildContext{
  AppLocalizations get localization=> AppLocalizations.of(this)!;
}