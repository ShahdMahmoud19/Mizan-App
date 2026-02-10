import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mizan_app/core/theme/app_colors.dart';
import 'package:mizan_app/core/constants/app_strings.dart';
import 'package:mizan_app/core/theme/text_styles.dart';
import 'package:mizan_app/core/widgets/top_screen_widget.dart';
import 'package:mizan_app/features/ExpensesManagement/data/models/container_model.dart';
import 'package:mizan_app/features/auth/data/models/hive_model.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class ExpensesManagement extends StatefulWidget {
  const ExpensesManagement({super.key});

  @override
  State<ExpensesManagement> createState() => _ExpensesManagementState();
}

class _ExpensesManagementState extends State<ExpensesManagement> {
  HiveModel hiveModel = HiveModel();
  late double salary = 0;

  @override
  void initState() {
    salary = hiveModel.getData().last.salary;

    super.initState();
  }

  double get salary50 => salary * (50 / 100);
  double get salary30 => salary * (30 / 100);
  double get salary20 => salary * (20 / 100);
  List<dynamic> get salarypercent => [salary50, salary30, salary20];
  List percent = [0.5, 0.3, 0.2];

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
      body: Column(
        children: [
          TopScreenWidget(title: AppStrings.expensesDescription),
          Gap(30),
          IntrinsicWidth(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 30),
              alignment: Alignment.center,
              height: 85,
              decoration: BoxDecoration(
                color: AppColors.textSecondary,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                salary.toString(),
                style: TextStyles.number.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.background,
                  fontSize: 40,
                ),
              ),
            ),
          ),
          Gap(20),
          Directionality(
            textDirection: TextDirection.rtl,

            child: Expanded(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Container(
                      padding: EdgeInsets.all(11),
                      alignment: Alignment.topCenter,
                      height: 440,
                      width: 210,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: AppColors.borderFocused,
                          width: 3,
                        ),
                      ),
                      child: Column(
                        spacing: 16,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 28.0),
                            child: Text(
                              list[index].title,
                              style: TextStyles.cardTitle,
                            ),
                          ),
                          CircularPercentIndicator(
                            radius: 75.0,
                            lineWidth: 6.4,
                            percent: percent[index],
                            center: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  list[index].percentage,
                                  style: TextStyles.salary,
                                ),
                                Text(
                                  salarypercent[index].toString(),
                                  style: TextStyles.percentsalary,
                                ),
                              ],
                            ),
                            progressColor: AppColors.buttonPrimary,
                            backgroundColor: AppColors.borderFocused,

                            circularStrokeCap: CircularStrokeCap.butt,
                          ),
                         
                          Column(
                            children: list[index].subtitle
                                .map(
                                  (item) => Padding(
                                    padding: const EdgeInsets.only(bottom: 2.6),
                                    child: Text(
                                      item,
                                      style: TextStyles.categoryItem,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  );
                },

                itemCount: 3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
