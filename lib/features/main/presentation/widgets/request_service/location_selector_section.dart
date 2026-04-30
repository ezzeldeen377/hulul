import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hulul/core/common/screen/select_location_screen.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/widgets/custom_dropdown_menu.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_cubit.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_state.dart';

class LocationSelectorSection extends StatefulWidget {
  const LocationSelectorSection({super.key});

  @override
  State<LocationSelectorSection> createState() =>
      _LocationSelectorSectionState();
}

class _LocationSelectorSectionState extends State<LocationSelectorSection> {
  @override
  void initState() {
    context.read<RequestServiceCubit>().initializeDefaultBuilding(
      context.read<GeneralCubit>().state.user?.buildings ?? [],
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RequestServiceCubit>();
    final generalCubit = context.read<GeneralCubit>();
    final buildings = generalCubit.state.user?.buildings ?? [];

    return BlocBuilder<RequestServiceCubit, RequestServiceState>(
      builder: (context, state) {
        print("building : ${state.selectedBuilding?.address}");
        return Column(
          children: [
            CustomDropdownMenu(
              items: buildings,
              hint: AppStrings.instance.chooseOrderLocation,
              itemToString: (p0) => p0.address,
              value: state.selectedBuilding,
              onChanged: cubit.changeSelectedBuilding,
              backgroundColor: AppColors.white,
              horizontalPadding: 22.w,
            ),
            SizedBox(height: 10.h),
            SizedBox(
              height: 300.h,
              child: SelectLocationScreen(
                onTap: cubit.changeSelectedLocation,
                initialLatLng:
                    state.selectedBuilding != null
                        ? LatLng(
                          state.selectedBuilding!.latitude,
                          state.selectedBuilding!.longitude,
                        )
                        : LatLng(
                          generalCubit
                                  .state
                                  .user
                                  ?.buildings
                                  ?.firstOrNull
                                  ?.latitude ??
                              0,
                          generalCubit
                                  .state
                                  .user
                                  ?.buildings
                                  ?.firstOrNull
                                  ?.longitude ??
                              0,
                        ),
              ),
            ),
          ],
        );
      },
    );
  }
}
