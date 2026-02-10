import 'package:flutter/material.dart';
import 'package:mizan_app/core/constants/app_strings.dart';
import 'package:mizan_app/features/aqsat/presentation/widgets/cell.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Cell(text: AppStrings.installmentNameHint,),
        Cell(text: AppStrings.date),
        Cell(text: AppStrings.notes),
      ],
    );
  }
}
