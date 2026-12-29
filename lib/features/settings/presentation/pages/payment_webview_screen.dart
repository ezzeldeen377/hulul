import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:hulul/core/helper/extensions.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/settings/presentation/cubit/payments/payments_cubit.dart';
import 'package:hulul/features/settings/presentation/cubit/payments/payments_state.dart';

class PaymentWebViewScreen extends StatelessWidget {
  final int paymentId;
  const PaymentWebViewScreen({super.key, required this.paymentId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PaymentsCubit, PaymentsState>(
      listener: (context, state) {
        if (state.isPaymentError && state.errorMessage != null) {
          CustomToast.showFailure(
            state.errorMessage ?? AppStrings.instance.tryAgain,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            surfaceTintColor: AppColors.white,
            title: Text(
              context.l10n.payment,
              style: const TextStyle(color: AppColors.black),
            ),
            centerTitle: true,
            elevation: 0,
            leading: IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: const Icon(Icons.arrow_back_ios_new),
            ),
          ),
          body: _buildBody(context, state),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, PaymentsState state) {
    if (state.isLoadingPayment || state.isInitial) {
      return Center(
        child: CircularProgressIndicator(
          color: AppColors.gradientOrangeDark,
          backgroundColor: AppColors.grey,
          strokeWidth: 5,
        ),
      );
    }

    if (state.isPaymentError || state.checkoutUrl == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              state.errorMessage ?? "Failed to create payment session",
              style: const TextStyle(color: AppColors.error),
            ),
            const SizedBox(height: 16),
            CustomButton(
              text: AppStrings.instance.tryAgain,
              onPressed: () {
                final generalCubit = context.read<GeneralCubit>();
                context.read<PaymentsCubit>().payInvoice(
                  paymentId,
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

    return InAppWebView(
      initialUrlRequest: URLRequest(url: WebUri(state.checkoutUrl!)),
      onUpdateVisitedHistory: (controller, url, isReload) {
        if (url != null) {
          final uri = Uri.parse(url.toString());
          if (uri.queryParameters["success"] == "true" ||
              url.toString().contains("success=true")) {
            Navigator.of(context).pop(true);
          }
        }
      },
    );
  }
}
