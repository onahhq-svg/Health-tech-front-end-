//
// import 'package:flutter/material.dart';
//
//
// class MForm extends StatelessWidget {
//
//   final String hint;
//   final bool isPassword;
//   final int? min;
//   final int? max;
//   final bool preferLines;
//   final double? size;
//   final TextEditingController? valController;
//   final FormFieldValidator<String?> validator;
//   final String? errorText;
//   final TextInputType? textType;
//   final Function(String)? onChanged;
//   final Widget? suffixIcon;
//   final bool onTaped;
//   final Color? color;
//   final GlobalKey<FormFieldState> textKey;
//
//   const MForm({
//     required this.hint,
//     required this.textKey,
//     required this.validator,
//     this.min,
//     this.max,
//     this.isPassword = false,
//     this.preferLines = false,
//     this.size,
//     this.valController,
//     this.errorText,
//     this.textType,
//     this.onChanged,
//     this.suffixIcon,
//     this.onTaped = false,
//     this.color,
//     super.key,
//   });
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: size,
//       child: TextFormField(
//         key: textKey,
//         minLines: preferLines? min: 1,
//         maxLines: preferLines? max: 1,
//         onChanged: onChanged,
//         obscureText: isPassword,
//         controller: valController,
//         keyboardType: textType,
//         onTapAlwaysCalled: onTaped,
//         decoration: InputDecoration(
//
//           errorText: errorText,
//             hintText: hint,
//             hintStyle: TextStyle(color: errorText != null ? Colors.red : color ?? Colors.grey, fontWeight: FontWeight.w300),
//             suffixIcon: suffixIcon,
//             suffixIconColor: Colors.grey,
//           //   enabledBorder: OutlineInputBorder(
//           //       borderRadius: BorderRadius.circular(8.0),
//           //       borderSide: BorderSide(color: color ?? Colors.grey.withValues(alpha: 0.1), width: 2.0)
//           //   ),
//           //   focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.black,), borderRadius: BorderRadius.circular(8.0)),
//           // errorBorder: OutlineInputBorder(
//           //   borderRadius: BorderRadius.circular(8.0),
//           //   borderSide: BorderSide(color: Colors.red, width: 2.0),
//           // ),
//           // focusedErrorBorder: OutlineInputBorder(
//           //   borderSide: BorderSide(color: Colors.red),
//           //   borderRadius: BorderRadius.circular(8.0)
//           // )
//         ),
//       ),
//     );
//   }
// }
//
//
