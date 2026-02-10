import 'package:flutter/material.dart';
import 'package:mizan_app/core/theme/app_colors.dart';
import 'package:mizan_app/core/constants/app_constants.dart';
import 'package:mizan_app/core/constants/app_strings.dart';
import 'package:mizan_app/core/theme/text_styles.dart';

class CountryWidget extends StatefulWidget {
  final Function(String?) onCountrySelected;
  final double dropdownWidth;
  final TextStyle textStyle;
  final TextStyle menuText;
  final Icon tralingicon;
  final String? initialCountry;

  const CountryWidget({
    super.key,
    required this.onCountrySelected,
    required this.dropdownWidth,
    required this.textStyle,
    required this.menuText,
    required this.tralingicon,
    this.initialCountry,
  });

  @override
  State<CountryWidget> createState() => _CountryWidgetState();
}

class _CountryWidgetState extends State<CountryWidget> {
  @override
  void initState() {
    super.initState();
    selectedCountry = widget.initialCountry;
  }

  String? selectedCountry;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        spacing: 15,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(AppStrings.country, style: widget.textStyle),

          DropdownMenu(
            initialSelection: selectedCountry,

            width: widget.dropdownWidth,
            trailingIcon: widget.tralingicon,
            selectedTrailingIcon: Icon(
              Icons.arrow_drop_up,
              color: const Color.fromARGB(255, 102, 156, 104),
              size: 35,
            ),
            inputDecorationTheme: InputDecorationTheme(
            ),
            enabled: true,
            textStyle: widget.menuText,
            menuHeight: 650,
            dropdownMenuEntries: items1
                .map(
                  (item) => DropdownMenuEntry(
                    value: item,
                    label: item,
                    style: ButtonStyle(
                      textStyle: WidgetStatePropertyAll(TextStyles.smallText),
                      backgroundColor: WidgetStatePropertyAll(
                        AppColors.buttonPrimary,
                      ),
                    ),
                  ),
                )
                .toList(),
            onSelected: (String? newValue) {
              setState(() {
                selectedCountry = newValue;
              });
              widget.onCountrySelected(newValue);
            },
          ),
        ],
      ),
    );
  }
}
