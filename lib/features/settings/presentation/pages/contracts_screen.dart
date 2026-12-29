import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/orders/data/models/contract_model.dart';
import 'package:hulul/features/orders/presentation/widgets/order_details/resources_contract_item.dart';
import 'package:hulul/features/settings/presentation/cubit/contracts/contracts_cubit.dart';
import 'package:hulul/features/settings/presentation/cubit/contracts/contracts_state.dart';

class ContractsScreen extends StatefulWidget {
  const ContractsScreen({super.key});

  @override
  State<ContractsScreen> createState() => _ContractsScreenState();
}

class _ContractsScreenState extends State<ContractsScreen> {
  // Track index of selected contract, -1 means no selection
  int selectedContractIndex = -1;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContractsCubit>();
    final generalCubit = context.read<GeneralCubit>();
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text(AppStrings.instance.underTakings, style: AppTextStyles.fontCairo22BlackMedium),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: BlocBuilder<ContractsCubit, ContractsState>(

        builder: (context, state) {
           if (state.isLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.gradientOrangeDark,
              backgroundColor: AppColors.grey,
              strokeWidth: 5.r,
            ),
          );
        }
        if (state.isFailure) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(state.message),
                const SizedBox(height: 16),
                CustomButton(
                  text: AppStrings.instance.tryAgain,
                  onPressed: () {
                    cubit.getUnderTakings(
                      generalCubit.state.token!,
                      generalCubit.currentLocale.languageCode,
                    );
                  },
                  gradientColors: AppColors.primaryGradient,
                  width: 200.w,
                  height: 40.h,
                ),
              ],
            ),
          );
        }
        if (state.contracts.isEmpty) {
          return Center(
            child:  Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.description_outlined, size: 64.r, color: AppColors.grey),
                  SizedBox(height: 16.h),
                  Text(
                    AppStrings.instance.noUnderTakingsTillNow,
                    style: TextStyle(
                      fontSize: 18.sp,
                      color: AppColors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
          );
        }
        final contracts = state.contracts;
          return ListView.separated(
            padding: EdgeInsets.zero,
            separatorBuilder: (context, index) => SizedBox(height: 10.h),
            shrinkWrap: true,
            itemCount: contracts.length,
            itemBuilder:
                (context, index) => GestureDetector(
                  onTap: () {
                    setState(() {
                      // If this item is already selected, unselect it
                      if (selectedContractIndex == index) {
                        selectedContractIndex = -1;
                      } else {
                        // Otherwise select this item
                        selectedContractIndex = index;
                      }
                    });
                  },
                  child: ResourcesContractItem(
                    contract: contracts[index],
                    isSelected: selectedContractIndex == index,
                  ),
                ),
          );
        },
      ),
    );
  }
}
