import 'package:flutter/material.dart';
import 'package:mizan_app/core/theme/app_colors.dart';
import 'package:mizan_app/core/constants/app_constants.dart';
import 'package:mizan_app/core/constants/app_strings.dart';
import 'package:mizan_app/core/theme/text_styles.dart';

class CurrencyDropDownWidget extends StatefulWidget {
  final Function(String?) currencySelected;

  const CurrencyDropDownWidget({super.key, required this.currencySelected});

  @override
  State<CurrencyDropDownWidget> createState() => _CountryWidgetState();
}

class _CountryWidgetState extends State<CurrencyDropDownWidget> {
  @override
  void initState() {
    super.initState();
  }

  String? selectedCurrency;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        spacing: 22,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            AppStrings.selectCurrency,
            style: TextStyles.dropdownText.copyWith(
              fontFamily: 'ReadexPro',
              fontSize: 14,
            ),
          ),

          DropdownMenu(
            initialSelection: items[0],
            width: 160,
            trailingIcon: Icon(Icons.arrow_downward, size: 30),
            selectedTrailingIcon: Icon(
              Icons.arrow_drop_up,
              color: const Color.fromARGB(255, 102, 156, 104),
              size: 35,
            ),
            inputDecorationTheme: InputDecorationTheme(),
            enabled: true,
            textStyle: TextStyles.smallText,
            menuHeight: 650,
            dropdownMenuEntries: items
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
                selectedCurrency = newValue;
              });
              widget.currencySelected(newValue);
            },
          ),
        ],
      ),
    );
  }
}
