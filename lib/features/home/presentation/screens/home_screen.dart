import 'package:flutter/material.dart';
import 'package:mizan_app/core/theme/app_colors.dart';
import 'package:mizan_app/core/constants/app_strings.dart';
import 'package:mizan_app/core/theme/text_styles.dart';
import 'package:mizan_app/features/aqsat/presentation/screens/aqsat_screen.dart';
import 'package:mizan_app/features/auth/data/models/hive_model.dart';
import 'package:mizan_app/features/currencyConverter/presentation/screens/currency_converter.dart';
import 'package:mizan_app/features/home/data/models/home_model.dart';
import 'package:mizan_app/core/widgets/top_screen_widget.dart';
import 'package:mizan_app/features/ExpensesManagement/presentation/screens/expenses_management.dart';
import 'package:mizan_app/features/profile/presentation/screens/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<HomeModel> homeItems;
  @override
  void initState() {
    homeItems = [
      HomeModel(
        title: AppStrings.currencyConverterTitle,
        image: Image.asset('assets/images/dolar.png'),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Currencyconverter()),
          );
        },
      ),
      HomeModel(
        title: AppStrings.installmentsTitle,
        image: Image.asset('assets/images/aqsat.jpg'),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Aqsat()),
          );
        },
      ),
      HomeModel(
        title: AppStrings.expensesTitle,
        image: Image.asset('assets/images/masrouf.png'),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ExpensesManagement()),
          ).then((_) {
            setState(() {});
          });
        },
      ),
      HomeModel(
        title: AppStrings.personalDataTitle,
        image: Image.asset('assets/images/data.jpg'),
        onTap: () {
        
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => PersonalData()),
          ).then((_) {
            setState(() {});
          });
        },
      ),
    ];

    super.initState();
  }

  HiveModel hiveModel = HiveModel();
  int index = 0;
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
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                TopScreenWidget(
                  title:
                      '${AppStrings.welcomeMessage} ${hiveModel.getData().last.name} ',
                ),
                SizedBox(height: 10),
              ],
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return InkWell(
                onTap: homeItems[index].onTap,
                child: Container(
                  height: 126,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 5,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.kPrimaryColor3,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        radius: 35,
                        backgroundImage: homeItems[index].image.image,
                      ),
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Expanded(
                          child: Text(
                            homeItems[index].title,
                            style: TextStyles.description,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }, childCount: homeItems.length),
          ),
        ],
      ),
    );
  }
}
