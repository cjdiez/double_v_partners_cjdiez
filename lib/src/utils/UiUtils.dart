

import 'package:double_v_partners_cjdiez/src/presentation/ui/custom/DatePickerWidget.dart';
import 'package:flutter/material.dart';

Widget getTextFormField(
    String label, String invalidTxt, TextEditingController? controller, bool passwordMask,
    [TextInputType? keyboardType, Widget? prefixIcon, int maxLines = 1, bool readOnly = false, int? maxLength, double verticalPadding = 8]
  ) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 4, vertical: verticalPadding),
    child: TextFormField(
      maxLines: maxLines,
      controller: controller,
      obscureText: passwordMask,
      keyboardType: keyboardType,
      readOnly: readOnly,
      maxLength: maxLength,
      decoration: InputDecoration(border: const OutlineInputBorder(), labelText: label, prefixIcon: prefixIcon ?? prefixIcon),
      validator: (value) => (value == null || value.isEmpty) ? invalidTxt : null
    )
  );

void customShowDatePicker(
  BuildContext context, String? initialDate, bool allowPastDates, bool allowFutureDates, Function onSelected
) =>
  showModalBottomSheet(
    useSafeArea: true,
    context: context,
    builder: (BuildContext _) => DatePickerWidget(
      initialDate: initialDate,
      allowPastDates: allowPastDates,
      allowFutureDates: allowFutureDates,
      onSelected: onSelected
    )
  );

void showSuccessMessage(BuildContext context, String message) =>
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), backgroundColor: Colors.green)
  );

void showErrorMessage(BuildContext context, String message) =>
  ScaffoldMessenger.of(context).showSnackBar( 
    SnackBar(content: Text(message), backgroundColor: Colors.red)
  );