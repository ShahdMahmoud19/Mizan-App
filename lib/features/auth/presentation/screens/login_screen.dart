import 'package:flutter/material.dart';
import 'package:mizan_app/core/theme/app_colors.dart';
import 'package:mizan_app/core/constants/app_strings.dart';
import 'package:mizan_app/core/theme/text_styles.dart';
import 'package:mizan_app/features/auth/data/models/hive_model.dart';
import 'package:mizan_app/features/auth/data/models/login_model.dart';
import 'package:mizan_app/features/home/presentation/screens/home_screen.dart';
import 'package:mizan_app/core/widgets/country_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController salaryController = TextEditingController();
  TextEditingController balanceController = TextEditingController();
  String? country;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  bool isShowsalary = true;
  bool isShowbalance = true;
  HiveModel hiveModel = HiveModel();
  @override
  dispose() {
    nameController.dispose();
    emailController.dispose();
    salaryController.dispose();
    balanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.textOnPrimary,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CustomScrollView(
            slivers: [
              SliverList(
                delegate: SliverChildListDelegate([
                  Form(
                    key: formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      children: [
                        const SizedBox(height: 30),
                        Text(AppStrings.appName, style: TextStyles.loginTitle),
                        Image.asset('assets/images/login.gif', width: 240),
                        Directionality(
                          textDirection: TextDirection.rtl,
                          child: TextFormField(
                            controller: nameController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.emptyFieldError;
                              }

                              return null;
                            },
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 20.0,
                                horizontal: 12.0,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              labelText: AppStrings.name,
                              labelStyle: TextStyles.logintext,
                            ),
                          ),
                        ),
                        const SizedBox(height: 17),
                        Directionality(
                          textDirection: TextDirection.rtl,
                          child: TextFormField(
                            controller: emailController,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return AppStrings.emptyFieldError;
                              }

                              if (!emailRegExp.hasMatch(value)) {
                                return AppStrings.emailError;
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 20.0,
                                horizontal: 12.0,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              labelText: AppStrings.email,
                              labelStyle: TextStyles.logintext,
                            ),
                          ),
                        ),
                        const SizedBox(height: 17),
                        Directionality(
                          textDirection: TextDirection.rtl,
                          child: TextFormField(
                            controller: salaryController,
                            obscureText: isShowsalary,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStrings.emptyFieldError;
                              }

                              return null;
                            },
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 20.0,
                                horizontal: 12.0,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              labelText: AppStrings.monthlySalary,
                              labelStyle: TextStyles.logintext,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  isShowsalary
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isShowsalary = !isShowsalary;
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 17),
                        Directionality(
                          textDirection: TextDirection.rtl,
                          child: TextFormField(
                            controller: balanceController,
                            obscureText: isShowbalance,
                            validator: (value) =>
                                (value == null || value.isEmpty)
                                ? AppStrings.emptyFieldError
                                : null,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 20.0,
                                horizontal: 12.0,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              labelText: AppStrings.bankBalance,
                              labelStyle: TextStyles.logintext,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  isShowbalance
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isShowbalance = !isShowbalance;
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        CountryWidget(
                          onCountrySelected: (String? value) {
                            setState(() {
                              country = value;
                            });
                          },
                          dropdownWidth: 220,
                          textStyle: TextStyles.logintext2,
                          menuText: TextStyles.smallText.copyWith(fontSize: 28),
                          tralingicon: Icon(
                            Icons.arrow_drop_down,
                            color: const Color.fromARGB(255, 102, 156, 104),
                            size: 35,
                          ),
                        ),
                        const SizedBox(height: 17),

                        ElevatedButton(
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              hiveModel.addData(
                                LoginModel(
                                  name: nameController.text,
                                  email: emailController.text,
                                  salary: double.parse(salaryController.text),
                                  balance: double.parse(balanceController.text),
                                  country: country ?? '',
                                ),
                              );
                              nameController.clear();
                              emailController.clear();
                              salaryController.clear();
                              balanceController.clear();

                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomeScreen(),
                                ),
                              );
                            }
                          },

                          style: ElevatedButton.styleFrom(
                            fixedSize: Size(280, 54),
                            backgroundColor: AppColors.buttonPrimary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 9,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Text(
                            AppStrings.login,
                            style: TextStyles.logintext3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
