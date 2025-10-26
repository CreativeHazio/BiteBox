import 'package:flutter/material.dart';

import '../../../styles/Styles.dart';

Widget PrimaryButton({required Function() onPressed, required SizedBox size, required Widget child}) {
  return SizedBox(
    width: size.width ?? double.infinity,
    child: FilledButton(
      onPressed: onPressed,
      style: kJuicyRedButton,
      child: child,
    ),
  );
}
