import 'package:flutter/material.dart';
import 'package:leli/viewModel/AuthViewModel/auth_provider.dart';

class SignViewModel{

  static Widget passwordRules(AuthProvider p) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _rule("Minimum of 8 characters", p.minLength),
            _rule("Uppercase letter", p.upperCase),
          ],
        ),

        _rule("At least 1 special character", p.specialChar),
      ],
    );
  }

  static Widget _rule(String text, bool valid) {
    return Row(
      children: [
        Icon(
          valid ? Icons.check_circle : Icons.radio_button_unchecked,
          color: valid ? Colors.blue : Colors.red,
          size: 15,
        ),
        const SizedBox(width: 6.0),
        Text(text, style: TextStyle(color: valid ? Colors.black : Colors.red, fontSize: 14)),
      ],
    );
  }


}
