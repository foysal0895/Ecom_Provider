import 'dart:async';

import 'package:flutter/cupertino.dart';

class OtpTimeProvider extends ChangeNotifier {
  final int secondsForResendOtp;

  Timer? _timer;
  int _secondsLeft = 0;

  int get secondsLeft => _secondsLeft;

  OtpTimeProvider(this.secondsForResendOtp);

  void startTimer() {
    _timer?.cancel();
    _secondsLeft = secondsForResendOtp;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_secondsLeft == 1) {
        _timer?.cancel();
        _secondsLeft = 0;
      } else {
        _secondsLeft--;
      }
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
