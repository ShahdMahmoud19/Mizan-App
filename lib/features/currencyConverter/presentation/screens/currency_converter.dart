import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mizan_app/core/constants/app_constants.dart';
import 'package:mizan_app/core/theme/app_colors.dart';
import 'package:mizan_app/core/constants/app_strings.dart';
import 'package:mizan_app/core/theme/text_styles.dart';
import 'package:mizan_app/core/widgets/top_screen_widget.dart';
import 'package:mizan_app/features/currencyConverter/presentation/widgets/currency_drop_down_widget.dart';

class Currencyconverter extends StatefulWidget {
  const Currencyconverter({super.key});

  @override
  State<Currencyconverter> createState() => _CurrencyconverterState();
}

class _CurrencyconverterState extends State<Currencyconverter> {
  String? currency = 'Egypt (EGP)';
  TextEditingController controller = TextEditingController();
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  double? result;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kPrimaryColor,
      appBar: AppBar(
        backgroundColor: AppColors.kPrimaryColor,
        title: Padding(
          padding: const EdgeInsets.only(right: 32.0),
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(AppStrings.appName, style: TextStyles.buttonText),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            TopScreenWidget(title: AppStrings.converterDescription),
            Gap(30),
            CurrencyDropDownWidget(
              currencySelected: (String? val) {
                setState(() {
                  currency = val;
                });
              },
            ),
            Gap(30),

            SizedBox(
              width: 190,
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Form(
                  key: formkey,
                  child: TextFormField(
                    controller: controller,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return AppStrings.enterAmountError;
                      }
                    
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: AppStrings.enterAmount,
                      hintStyle: TextStyle(fontSize: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 19,
                        horizontal: 12,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Gap(35),
            InkWell(
              onTap: () {
                if (formkey.currentState!.validate()) {
                  setState(() {
                    result =
                        double.parse(controller.text) / moneyFelow[currency]!;
                  });
                }
              },

              child: Container(
                alignment: Alignment.center,
                height: 60,
                width: 140,
                decoration: BoxDecoration(
                  color: AppColors.textOnCard,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(AppStrings.convert, style: TextStyles.convert),
              ),
            ),
            Gap(30),
            Container(
              alignment: Alignment.center,
              padding: EdgeInsets.all(10),
              constraints: BoxConstraints(minHeight: 115),
              width: 310,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.borderFocused, width: 2.5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Align(
                alignment: AlignmentGeometry.center,
                child: Text(
                  '${currency ?? 'Egypt (EGP)'} (${controller.text}) = ${result?.toStringAsFixed(3) ?? '0.000'} USD',
                  style: TextStyles.convert,
                  maxLines: null,
                  softWrap: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
