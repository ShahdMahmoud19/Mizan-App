import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mizan_app/core/theme/app_colors.dart';
import 'package:mizan_app/core/constants/app_strings.dart' show AppStrings;
import 'package:mizan_app/core/theme/text_styles.dart';
import 'package:mizan_app/core/widgets/top_screen_widget.dart';
import 'package:mizan_app/features/aqsat/data/models/aqsat_model.dart';
import 'package:mizan_app/features/aqsat/presentation/widgets/installment_dialog_widget.dart';
import 'package:mizan_app/features/aqsat/presentation/widgets/installments_table_widget.dart';
import 'package:mizan_app/features/auth/data/models/hive_model.dart';

class Aqsat extends StatefulWidget {
  const Aqsat({super.key});

  @override
  State<Aqsat> createState() => _AqsatState();
}

class _AqsatState extends State<Aqsat> {
  HiveModel hiveModel = HiveModel();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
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
      body: ValueListenableBuilder(
        valueListenable: Hive.box('myBox').listenable(),
        builder: (context, Box box, _) {
          final aqsatList = box.values
              .where((e) => e['aqsat'] != null)
              .map((e) => AqsatModel.fromJson(Map<String, dynamic>.from(e)))
              .toList();

          if (aqsatList.isEmpty) {
            return Column(
              children: [
                TopScreenWidget(title: AppStrings.installmentsDescription),
                Gap(30),
                Text(AppStrings.noInstallments, style: TextStyles.amountText),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    height: 386,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.fill,
                        image: AssetImage('assets/images/no quest.gif'),
                      ),
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                ),
              ],
            );
          }

          return Column(
            children: [
              TopScreenWidget(title: AppStrings.installmentsDescription),
              Gap(20),
              Directionality(
                textDirection: TextDirection.rtl,
                child: InstallmentsTable(list: aqsatList),
              ),
            ],
          );
        },
      ),
      floatingActionButton: SizedBox(
        width: 68,
        height: 70,
        child: FloatingActionButton(
          backgroundColor: AppColors.kPrimaryColor3,
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AddInstallmentDialog(),
            );
          },

          child: Icon(Icons.add, size: 30),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }
}
