
import 'package:flutter/material.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';

class PinCodeBox extends StatelessWidget {
  const PinCodeBox({
    super.key,
    required this.pinBoxMax,
    required this.otpCtrl,
  });

  final int pinBoxMax;
  final TextEditingController otpCtrl;

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      controller: otpCtrl,
      pinBoxWidth: 40,
      pinBoxHeight: 40,
      pinBoxOuterPadding: EdgeInsets.all(5.0),
      defaultBorderColor: Colors.grey.withOpacity(0.5),
      pinBoxColor: Colors.white,
      pinBoxBorderWidth: 1.0,
      autofocus: false,
      keyboardType: TextInputType.number,
      pinBoxRadius: 10.0,
      onDone: (val){},
      maxLength: pinBoxMax,
    );
  }
}
