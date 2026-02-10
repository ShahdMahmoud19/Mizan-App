import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mizan_app/core/theme/app_colors.dart';
import 'package:mizan_app/core/constants/app_strings.dart';
import 'package:mizan_app/core/theme/text_styles.dart';
import 'package:mizan_app/features/auth/data/models/hive_model.dart';
import 'package:mizan_app/features/auth/data/models/login_model.dart';
import 'package:mizan_app/core/widgets/country_widget.dart';

class Editbutton extends StatefulWidget {
  final VoidCallback onUpdated;

  const Editbutton({super.key, required this.onUpdated});

  @override
  State<Editbutton> createState() => _EditbuttonState();
}

class _EditbuttonState extends State<Editbutton> {
  final HiveModel hiveModel = HiveModel();

  late TextEditingController nameController;

  late TextEditingController emailController;

  late TextEditingController salaryController;

  late TextEditingController balanceController;
  String selectedCountry = "";
  bool sal = true;
  bool bal = true;
  late LoginModel data;
  @override
  void initState() {
    data = hiveModel.getData().last;
    nameController = TextEditingController(text: data.name);
    emailController = TextEditingController(text: data.email);
    salaryController = TextEditingController(text: data.salary.toString());
    balanceController = TextEditingController(text: data.balance.toString());
    selectedCountry = data.country;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return StatefulBuilder(
              builder:
                  (
                    BuildContext context,
                    void Function(void Function()) setState,
                  ) {
                    return Dialog(
                      backgroundColor: AppColors.kPrimaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                      child: SizedBox(
                        height: 620,
                        width: 275,
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: Padding(
                            padding: const EdgeInsets.all(30.0),
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  Text(
                                    maxLines: 2,
                                    AppStrings.editPersonalData,
                                    style: TextStyles.editData,
                                  ),
                                  Gap(20),
                                  TextFormField(
                                    controller: nameController,
                                    decoration: InputDecoration(
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 20.0,
                                        horizontal: 15.0,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(11),
                                      ),
                                      labelText: (AppStrings.name),
                                      labelStyle: TextStyles.savebutton
                                          .copyWith(fontSize: 20),
                                    ),
                                  ),
                                  Gap(16),
                                  TextFormField(
                                    controller: emailController,
                                    decoration: InputDecoration(
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 20.0,
                                        horizontal: 15.0,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(11),
                                      ),
                                      labelText: AppStrings.email,
                                      labelStyle: TextStyles.savebutton
                                          .copyWith(fontSize: 20),
                                    ),
                                  ),
                                  Gap(16),

                                  TextFormField(
                                    obscureText: bal,
                                    obscuringCharacter: '\$',
                                    controller: balanceController,
                                    decoration: InputDecoration(
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 20.0,
                                        horizontal: 15.0,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(11),
                                      ),
                                      labelText: (AppStrings.bankBalance),
                                      labelStyle: TextStyles.salarystyle,
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          bal
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            bal = !bal;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                  Gap(16),

                                  TextFormField(
                                    obscureText: sal,
                                    obscuringCharacter: '\$',
                                    controller: salaryController,
                                    decoration: InputDecoration(
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 20.0,
                                        horizontal: 15.0,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(11),
                                      ),
                                      labelText: AppStrings.monthlySalary,
                                      labelStyle: TextStyles.salarystyle,
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          sal
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            sal = !sal;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                  Gap(10),
                                  CountryWidget(
                                    onCountrySelected: (val) {
                                      setState(() {
                                        selectedCountry = val!;
                                      });
                                    },
                                    dropdownWidth: 110,
                                    textStyle: TextStyles.smallText.copyWith(
                                      fontFamily: 'readexpro',
                                      fontSize: 16,
                                    ),
                                    menuText: TextStyles.smallText.copyWith(
                                      fontSize: 20,
                                    ),
                                    tralingicon: Icon(
                                      Icons.arrow_downward,
                                      size: 30,
                                      color: AppColors.textSecondary,
                                    ),
                                    initialCountry: selectedCountry,
                                  ),
                                  Gap(20),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },

                                        child: Text(
                                          AppStrings.cancel,
                                          style: TextStyles.savebutton,
                                        ),
                                      ),

                                      ElevatedButton(
                                        onPressed: () {
                                          LoginModel model = LoginModel(
                                            name: nameController.text,
                                            email: emailController.text,
                                            salary: double.parse(
                                              salaryController.text,
                                            ),
                                            balance: double.parse(
                                              balanceController.text,
                                            ),
                                            country: selectedCountry,
                                          );
                                          hiveModel.updateData(
                                            hiveModel.getData().length - 1,
                                            model,
                                          );
                                          Navigator.pop(context);
                                          widget.onUpdated();
                                        },
                                        style: ElevatedButton.styleFrom(
                                          fixedSize: Size(110, 40),
                                          backgroundColor:
                                              AppColors.textSecondary,
                                        ),
                                        child: Text(
                                          AppStrings.save,
                                          style: TextStyles.savebutton,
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
                  },
            );
          },
        );
      },
      child: Container(
        alignment: Alignment.center,
        height: 45,
        width: 110,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 252, 241, 225),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(AppStrings.edit, style: TextStyles.editButton),
      ),
    );
  }
}
