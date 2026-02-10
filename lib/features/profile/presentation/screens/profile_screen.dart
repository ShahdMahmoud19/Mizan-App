import 'package:flutter/material.dart';
import 'package:mizan_app/core/theme/app_colors.dart';
import 'package:mizan_app/core/constants/app_strings.dart';
import 'package:mizan_app/core/theme/text_styles.dart';
import 'package:mizan_app/features/auth/data/models/hive_model.dart';
import 'package:mizan_app/features/auth/data/models/login_model.dart';
import 'package:mizan_app/features/profile/presentation/widgets/edit_button.dart';
import 'package:percent_indicator/percent_indicator.dart';

class PersonalData extends StatefulWidget {
  const PersonalData({super.key});

  @override
  State<PersonalData> createState() => _PersonalDataState();
}

class _PersonalDataState extends State<PersonalData> {
  HiveModel hiveModel = HiveModel();
  late LoginModel data;
  @override
  void initState() {
    data = hiveModel.getData().last;
    super.initState();
  }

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
      body: Stack(
        children: [
          Positioned(
            left: 20,
            top: 120,
            right: 20,
            child: Container(
              width: 490,
              height: 510,
              decoration: BoxDecoration(
                color: AppColors.kPrimaryColor2,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Column(
                spacing: 25,
                children: [
                  SizedBox(height: 76),
                  Text(data.name, style: TextStyles.detailName),
                  Text(data.email, style: TextStyles.detailemail),
                  Container(
                    alignment: Alignment.center,
                    width: 130,
                    height: 55,
                    decoration: BoxDecoration(
                      color: AppColors.kPrimaryColor3,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(data.country, style: TextStyles.detailcountry),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      CircularPercentIndicator(
                        radius: 55.0,
                        lineWidth: 8.0,
                        percent: 0.6,
                        footer: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            AppStrings.monthlySalary,
                            style: TextStyles.detailsText,
                          ),
                        ),
                        center: Text(
                          data.salary.toString(),
                          style: TextStyles.number,
                        ),
                        progressColor: AppColors.kPrimaryColor,
                        backgroundColor: const Color.fromARGB(
                          255,
                          181,
                          187,
                          208,
                        ),

                        circularStrokeCap: CircularStrokeCap.butt,
                      ),
                      CircularPercentIndicator(
                        radius: 55.0,
                        lineWidth: 8.0,
                        percent: 0.6,
                        footer: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                           AppStrings.bank,
                            style: TextStyles.detailsText,
                          ),
                        ),
                        center: Text(
                          data.balance.toString(),
                          style: TextStyles.number,
                        ),
                        progressColor: AppColors.kPrimaryColor,
                        backgroundColor: const Color.fromARGB(
                          255,
                          181,
                          187,
                          208,
                        ),

                        circularStrokeCap: CircularStrokeCap.butt,
                      ),
                    ],
                  ),
                  Editbutton(
                    onUpdated: () {
                      setState(() {
                        data = hiveModel.getData().last;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 110,
            top: 50,
            child: CircleAvatar(
              backgroundColor: AppColors.kPrimaryColor2,
              radius: 80,
              child: CircleAvatar(
                radius: 65,
                backgroundImage: AssetImage('assets/images/slogan.gif'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
