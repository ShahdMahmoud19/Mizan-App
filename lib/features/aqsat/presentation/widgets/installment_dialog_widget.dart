import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mizan_app/core/constants/app_strings.dart';
import 'package:mizan_app/core/theme/app_colors.dart';
import 'package:mizan_app/core/theme/text_styles.dart';
import 'package:mizan_app/features/aqsat/data/models/aqsat_model.dart';
import 'package:mizan_app/features/auth/data/models/hive_model.dart';

class AddInstallmentDialog extends StatefulWidget {
  const AddInstallmentDialog({super.key});

  @override
  State<AddInstallmentDialog> createState() => _AddInstallmentDialogState();
}

class _AddInstallmentDialogState extends State<AddInstallmentDialog> {
  final TextEditingController monthlyInstallmentController =
      TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController notesController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  HiveModel hiveModel = HiveModel();
  @override
  void dispose() {
    monthlyInstallmentController.dispose();
    dateController.dispose();
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.dialogcolor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      insetPadding: EdgeInsets.symmetric(horizontal: 55),
      child: SingleChildScrollView(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppStrings.addMonthlyInstallment,
                    style: TextStyles.number.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Gap(25),

                  TextFormField(
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppStrings.emptyFieldError;
                      }
                      return null;
                    },
                    controller: monthlyInstallmentController,
                    decoration: InputDecoration(
                      labelText: AppStrings.installmentNameHint,
                      labelStyle: TextStyle(fontSize: 19),
                    ),
                  ),
                  Gap(15),
                  TextFormField(
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppStrings.emptyFieldError;
                      }
                      return null;
                    },
                    controller: dateController,
                    decoration: InputDecoration(
                      labelText: AppStrings.date,
                      labelStyle: TextStyle(fontSize: 19),
                    ),
                  ),
                  Gap(15),
                  TextFormField(
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppStrings.emptyFieldError;
                      }
                      return null;
                    },
                    controller: notesController,
                    decoration: InputDecoration(
                      labelText: AppStrings.notes,
                      labelStyle: TextStyle(fontSize: 19),
                    ),
                  ),
                  Gap(25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          AppStrings.cancel,
                          style: TextStyles.button2Text,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            setState(() {
                              hiveModel.addAqsat(
                                AqsatModel(
                                  aqsat: monthlyInstallmentController.text,
                                  date: dateController.text,
                                  notes: notesController.text,
                                ),
                              );
                            });
                            Navigator.pop(context);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.kPrimaryColor3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 31,
                            vertical: 13,
                          ),
                        ),
                        child: Text(
                          AppStrings.add,
                          style: TextStyles.button2Text,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
