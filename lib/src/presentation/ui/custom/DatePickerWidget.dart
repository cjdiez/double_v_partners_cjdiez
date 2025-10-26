// ignore: file_names
import 'package:double_v_partners_cjdiez/src/utils/StringUtils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DatePickerWidget extends StatefulWidget {

  final String? initialDate;
  final bool allowPastDates, allowFutureDates;
  final Function onSelected;
  const DatePickerWidget({super.key, this.initialDate, this.allowPastDates = false, this.allowFutureDates = false, required this.onSelected});

  @override
  State<DatePickerWidget> createState() => _DatePickerState();
}

class _DatePickerState extends State<DatePickerWidget> {

  DateTime? selectedDate;
  final Color bgColor = const Color.fromRGBO(93, 75, 128, 1);
  final TextEditingController controller = TextEditingController();

  late DateTime minimumDateValue;
  late DateTime maximumDateValue;
  late DateTime initialDateTimeValue;
  late DateTime normalizedNow;

  @override
  void initState() {
    selectedDate = widget.initialDate != null ? DateTime.parse(widget.initialDate!) : null;

    // Normalize dates by removing time component
    DateTime now = DateTime.now();
    normalizedNow = DateTime(now.year, now.month, now.day);
    
    if (widget.allowPastDates) {
      initialDateTimeValue = selectedDate != null ? DateTime(selectedDate!.year, selectedDate!.month, selectedDate!.day) : normalizedNow;
      minimumDateValue = DateTime(1900, 1, 1);
      maximumDateValue = normalizedNow;
    } else {
      if (widget.allowFutureDates) {
        minimumDateValue = normalizedNow;
        maximumDateValue = DateTime(now.year + 10, 12, 31);
        initialDateTimeValue = selectedDate != null ? DateTime(selectedDate!.year, selectedDate!.month, selectedDate!.day) : normalizedNow;
      } else {
        initialDateTimeValue = selectedDate != null ? DateTime(selectedDate!.year, selectedDate!.month, selectedDate!.day) : normalizedNow;
        minimumDateValue = normalizedNow;
        maximumDateValue = DateTime(now.year, 12, 31);
      }
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Localizations.override(
      context: context,
      //locale: const Locale('es'),
      child: Builder(builder: (context) =>
        CupertinoTheme(
          data: const CupertinoThemeData(
            //primaryColor: Color.fromARGB(97, 241, 240, 240),
            textTheme: CupertinoTextThemeData(
              dateTimePickerTextStyle: TextStyle(color : Color.fromARGB(255, 241, 240, 240), fontSize: 16),
              pickerTextStyle: TextStyle(color: Color.fromARGB(97, 241, 240, 240))
            )
          ),
          child: Container(
            height: size.height * 0.25,
            width: size.width,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10)
              ),
              color: bgColor
            ),
            child: Column(children: [
              Expanded(
                flex: 2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(AppLocalizations.of(context)!.cancel, style: const TextStyle(color: Colors.white, fontSize: 16))
                    ),
                    CupertinoButton(
                      onPressed: () {
                        selectedDate ??= normalizedNow;
                        setState(() {
                          controller.clear();
                          controller.text = selectedDate.toString().toServerDateFormat();
                        });
                        widget.onSelected.call(controller.text);
                        Navigator.pop(context);
                      },
                      child: Text(AppLocalizations.of(context)!.ok, style: const TextStyle(color: Colors.white, fontSize: 16))
                    )
                  ]
                )
              ),
              Expanded(
                flex: 5,
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  use24hFormat: true,
                  //backgroundColor: Color.fromARGB(255, 5, 82, 101),
                  onDateTimeChanged: (value) {
                    //if (value != selectedDate) {
                      setState(() => selectedDate = value);
                    //}
                  },
                  minimumDate: minimumDateValue,
                  initialDateTime: initialDateTimeValue,
                  maximumDate: maximumDateValue
                )
              ),
              const Spacer(),
              Container(height: 6)
            ])
          )
        )
      )
    );
  }
} 