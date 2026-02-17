import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goldy/features/gold/data/repo/repo.dart';
import 'package:goldy/features/silver/presentation/cubit/silver_states.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/widgets/custom_text.dart';
import '../../data/repo/silver_repo.dart';
import '../cubit/silver_cubit.dart';

class SilverScreen extends StatelessWidget {
  const SilverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double sWidth = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (context) {
        return SilverCubit(SilverRepo())..getSilver();
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Silver',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
        ),
        body: BlocBuilder<SilverCubit, SilverState>(
          builder: (context, state) {
            if (state is SilverLoadingState) {
              return Center(child: CircularProgressIndicator());
            }
            else if(state is SilverErrorState){
              return Center(child: Text(state.errM.toString()));
            }
            else if(state is SilverSuccessState){
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 0.25 * sWidth),
                    child: Image.asset(AppImages.silverIcon),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(text: state.silverModel.price.toString()),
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
