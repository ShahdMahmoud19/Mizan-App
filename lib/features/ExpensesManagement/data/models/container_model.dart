import 'package:mizan_app/core/constants/app_strings.dart';

class ContainerModel {
  final String title;
  final String percentage;

  final List<String> subtitle;

  ContainerModel({
    required this.title,
    required this.percentage,
    required this.subtitle,
  });
}

List<ContainerModel> list = [
  ContainerModel(
    title: AppStrings.fixedExpensesTitle,
    percentage: AppStrings.fixedExpensesPercentage,
    subtitle: [
      AppStrings.utilities,
      AppStrings.educationExpenses,
      AppStrings.healthInsurance,
      AppStrings.transportation,
      AppStrings.communications,
    ],
  ),

  ContainerModel(
    title: AppStrings.variableExpensesTitle,
    percentage: AppStrings.variableExpensesPercentage,
    subtitle: [
      AppStrings.shopping,
      AppStrings.entertainment,
      AppStrings.trips,
      AppStrings.gift,
    ],
  ),
  ContainerModel(
    title: AppStrings.savingsTitle,
    percentage: AppStrings.savingsPercentage,
    subtitle: [
      AppStrings.increaseSavings,
      AppStrings.debtPayment,
      AppStrings.emergencyFund,
    ],
  ),
];
