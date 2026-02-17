import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goldy/features/gold/data/repo/repo.dart';
import 'package:goldy/features/gold/presentation/cubit/god_cubit.dart';
import 'package:goldy/features/gold/presentation/cubit/gold_states.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/widgets/custom_text.dart';

class GoldScreen extends StatelessWidget {
  const GoldScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double sWidth = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (context) {
        return GoldCubit(Repo())..getGold();
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Gold',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
        ),
        body: BlocBuilder<GoldCubit, GoldState>(
          builder: (context, state) {
            if (state is GoldLoadingState) {
              return Center(child: CircularProgressIndicator());
            }
            else if(state is GoldErrorState){
              return Center(child: Text(state.errM.toString()));
            }
            else if(state is GoldSuccessState){
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 0.25 * sWidth),
                    child: Image.asset(AppImages.goldIcon),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(text: state.goldModel.price.toString()),
                      SizedBox(width: 0.05 * sWidth / 2),
                      CustomText(text: "USD"),
                    ],
                  ),
                  // SizedBox(height: 0.85*sHeight,)
                ],
              );
            }
            else {
              return SizedBox();
            }
          },
        ),
      ),
    );
  }
}
