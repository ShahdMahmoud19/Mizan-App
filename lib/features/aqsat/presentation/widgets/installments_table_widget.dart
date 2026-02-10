import 'package:flutter/material.dart';
import 'package:mizan_app/features/aqsat/data/models/aqsat_model.dart';
import 'package:mizan_app/features/aqsat/presentation/widgets/cell.dart';
import 'package:mizan_app/features/aqsat/presentation/widgets/header.dart';

class InstallmentsTable extends StatelessWidget {
  final List<AqsatModel> list;

  const InstallmentsTable({super.key, required this.list});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Header(),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final item = list[index];

              return Row(
                children: [
                  Cell(text: item.aqsat),
                  Cell(text: item.date),
                  Cell(text: item.notes),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}


