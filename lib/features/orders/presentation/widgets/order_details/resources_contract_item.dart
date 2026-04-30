import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/widgets/inapp_notification.dart';
import 'package:hulul/features/orders/presentation/widgets/order_details/custom_component.dart';
import 'package:hulul/features/settings/data/models/undertaking_response.dart';
import 'package:hulul/features/settings/presentation/cubit/contracts/contracts_cubit.dart';
import 'package:hulul/features/settings/presentation/cubit/contracts/contracts_state.dart';
import 'package:http/http.dart' as http;
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';

/// Which action the user has selected for this undertaking
enum _UndertakingAction { none, accepted, declined }

class ResourcesContractItem extends StatefulWidget {
  const ResourcesContractItem({
    super.key,
    required this.contract,
    required this.isSelected,
  });

  final UndertakingModel contract;
  final bool isSelected;

  @override
  State<ResourcesContractItem> createState() => _ResourcesContractItemState();
}

class _ResourcesContractItemState extends State<ResourcesContractItem> {
  final PdfViewerController _pdfViewerController = PdfViewerController();

  Uint8List? _signedPdfBytes; // non-null means user placed a signature
  _UndertakingAction _action = _UndertakingAction.none;
  bool _isLoading = false;

  // ─── helpers ───────────────────────────────────────────────────────────────

  bool get _hasSignature => _signedPdfBytes != null;
  bool get _isFinalized =>
      widget.contract.status == 'accepted' ||
      widget.contract.status == 'completed';

  // ─── build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return BlocListener<ContractsCubit, ContractsState>(
      listener: (context, state) {
        if (state.status == ContractsStatus.failure) {
          setState(() => _isLoading = false);
          InAppNotification.showTopNotification(
            context,
            InAppNotification.successStyle(state.message),
          );
        } else if (state.status == ContractsStatus.success) {
          setState(() => _isLoading = false);
        } else if (state.status == ContractsStatus.loading) {
          setState(() => _isLoading = true);
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 18.w, vertical: 5.h),
        decoration: BoxDecoration(
          color: AppColors.lighterGrey,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow:
              widget.isSelected
                  ? [
                    BoxShadow(
                      color: AppColors.greenSuccess.withAlpha(80),
                      spreadRadius: 0,
                      blurRadius: 20,
                    ),
                  ]
                  : null,
          border:
              widget.isSelected
                  ? Border.all(color: AppColors.greenSuccess, width: 1.5)
                  : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(),
            if (widget.isSelected || _isFinalized) ...[
              _buildPdfPreview(),
              if (_hasSignature) _buildSignedBanner(),
              _buildActions(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(12.r),
      child: Row(
        children: [
          Icon(
            Icons.assignment_turned_in,
            color: AppColors.orange,
            size: 24.r,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${AppStrings.instance.underTakings} #${widget.contract.id}",
                  style: AppTextStyles.fontCairo14DarkBlueMedium,
                ),
                Text(
                  _getLocalizedStatus(widget.contract.status),
                  style: AppTextStyles.fontCairo12BlackMedium.copyWith(
                    color:
                        _isFinalized ? AppColors.greenSuccess : AppColors.grey,
                  ),
                ),
              ],
            ),
          ),
          if (_isFinalized)
            const Icon(
              Icons.check_circle,
              color: AppColors.greenSuccess,
            )
          else
            Icon(
              widget.isSelected ? Icons.expand_less : Icons.expand_more,
              color: AppColors.grey,
            ),
        ],
      ),
    );
  }

  String _getLocalizedStatus(String? status) {
    switch (status?.toLowerCase()) {
      case 'accepted':
        return AppStrings.instance.undertakingAccepted;
      case 'rejected':
        return AppStrings.instance.undertakingRejected;
      case 'pending':
        return AppStrings.instance.undertakingPending;
      case 'completed':
        return AppStrings.instance.undertakingCompleted;
      default:
        return status ?? '';
    }
  }

  // ─── pdf thumbnail ─────────────────────────────────────────────────────────

  Widget _buildPdfPreview() {
    return ClipRRect(
      borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
      child: SizedBox(
        height: 140.h,
        child:
            _hasSignature
                ? SfPdfViewer.memory(
                  _signedPdfBytes!,
                  controller: _pdfViewerController,
                  canShowScrollHead: false,
                  pageSpacing: 0,
                  interactionMode: PdfInteractionMode.pan,
                  enableTextSelection: false,
                )
                : widget.contract.pdfView != null
                ? SfPdfViewer.network(
                  widget.contract.pdfView!,
                  controller: _pdfViewerController,
                  canShowScrollHead: false,
                  pageSpacing: 0,
                  interactionMode: PdfInteractionMode.pan,
                  enableTextSelection: false,
                )
                : const SizedBox.shrink(),
      ),
    );
  }

  // ─── signed banner ─────────────────────────────────────────────────────────

  Widget _buildSignedBanner() {
    return Container(
      color: AppColors.greenSuccess.withAlpha(30),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.verified, color: AppColors.greenSuccess, size: 16.r),
              SizedBox(width: 6.w),
              Text(
                AppStrings.instance.signatureAdded,
                style: AppTextStyles.fontCairo12BlackMedium.copyWith(
                  color: AppColors.greenSuccess,
                ),
              ),
            ],
          ),
          // Reset button — lets user discard the signature
          GestureDetector(
            onTap: _resetSignature,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppColors.lightPink,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.refresh_rounded,
                    color: AppColors.gradientOrangeDark,
                    size: 14.r,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    AppStrings.instance.deleteSignature,
                    style: AppTextStyles.fontCairo10DarkBlueMedium.copyWith(
                      color: AppColors.gradientOrangeDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── action row ────────────────────────────────────────────────────────────

  Widget _buildActions() {
    if (_isFinalized) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.isSelected) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildRadioAction(true),
                _buildRadioAction(false),
              ],
            ),
            if (_action != _UndertakingAction.none) ...[
              SizedBox(height: 10.h),
              _buildConfirmButton(),
            ],
            SizedBox(height: 10.h),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomComponent(
                title: AppStrings.instance.viewUndertaking,
                onTap: () => _openPdfDialog(context, widget.contract),
                iconPath: AppIcons.view,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRadioAction(bool isAccept) {
    final isSelected =
        isAccept
            ? _action == _UndertakingAction.accepted
            : _action == _UndertakingAction.declined;

    final color =
        isAccept ? AppColors.greenSuccess : AppColors.gradientOrangeDark;

    return GestureDetector(
      onTap: () {
        setState(() {
          _action =
              isAccept
                  ? _UndertakingAction.accepted
                  : _UndertakingAction.declined;
        });
      },
      child: Row(
        children: [
          Container(
            width: 16.w,
            height: 16.h,
            padding: EdgeInsets.all(2.r),
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: color,
                width: 1,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? color : null,
                shape: BoxShape.circle,
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Text(
            isAccept
                ? AppStrings.instance.acceptUndertaking
                : AppStrings.instance.rejectUndertaking,
            style: AppTextStyles.fontCairo12BlackMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmButton() {
    final isAccept = _action == _UndertakingAction.accepted;
    final canConfirm = !isAccept || _hasSignature;

    return SizedBox(
      width: double.infinity,
      height: 42.h,
      child: ElevatedButton(
        onPressed: (_isLoading || !canConfirm) ? null : _handleConfirm,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              isAccept ? AppColors.greenSuccess : AppColors.gradientOrangeDark,
          disabledBackgroundColor: AppColors.lightGrey,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          elevation: 0,
        ),
        child:
            _isLoading
                ? SizedBox(
                  width: 20.r,
                  height: 20.r,
                  child: const CircularProgressIndicator(
                    color: AppColors.white,
                    strokeWidth: 2,
                  ),
                )
                : Text(
                  !canConfirm && isAccept
                      ? AppStrings.instance.pleaseSignFirst
                      : (isAccept
                          ? AppStrings.instance.confirmAcceptance
                          : AppStrings.instance.confirmRejection),
                  style: AppTextStyles.fontCairo16WhiteRegular.copyWith(
                    fontSize: 14.sp,
                  ),
                ),
      ),
    );
  }

  // ─── PDF dialog ────────────────────────────────────────────────────────────

  void _openPdfDialog(BuildContext context, UndertakingModel contract) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (dialogContext) {
        return _PdfViewerDialog(
          contract: contract,
          initialBytes: _signedPdfBytes,
          onSignatureAdded: (Uint8List signedBytes) {
            setState(() => _signedPdfBytes = signedBytes);
          },
        );
      },
    );
  }

  // ─── confirm handler ───────────────────────────────────────────────────────

  Future<void> _handleConfirm() async {
    final cubit = context.read<ContractsCubit>();
    final general = context.read<GeneralCubit>();
    final token = general.state.token ?? '';
    final lang = AppStrings.instance.languageCode;
    final id = widget.contract.id;

    if (_action == _UndertakingAction.accepted) {
      // If user signed → attach first then accept; otherwise just accept
      cubit.acceptUndertaking(
        token,
        lang,
        id,
        _hasSignature ? widget.contract.taskId : null,
        _hasSignature ? _signedPdfBytes!.toList() : null,
      );
    } else {
      // Show rejection reason dialog
      final reason = await _showRejectReasonDialog();
      if (reason == null) return; // user dismissed
      cubit.rejectUndertaking(token, lang, id, reason);
    }
  }

  Future<String?> _showRejectReasonDialog() {
    final controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder:
          (ctx) => Dialog(
            backgroundColor: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(20.r),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header
                  Row(
                    children: [
                      Container(
                        width: 36.r,
                        height: 36.r,
                        decoration: BoxDecoration(
                          color: AppColors.lightPink,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Icon(
                          Icons.cancel_outlined,
                          color: AppColors.gradientOrangeDark,
                          size: 20.r,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        AppStrings.instance.rejectionReason,
                        style: AppTextStyles.fontCairo16DarkBlackBold,
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  // Input
                  TextField(
                    controller: controller,
                    maxLines: 4,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(
                      hintText: AppStrings.instance.writeRejectionReason,
                      hintStyle: AppTextStyles.fontCairo12TextGreyRegular,
                      filled: true,
                      fillColor: AppColors.lighterGrey,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(ctx),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.lightGrey),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),
                          child: Text(
                            AppStrings.instance.cancel,
                            style: AppTextStyles.fontCairo14DarkBlueMedium,
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            if (controller.text.trim().isEmpty) return;
                            Navigator.pop(ctx, controller.text.trim());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.gradientOrangeDark,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),
                          child: Text(
                            AppStrings.instance.confirm,
                            style: AppTextStyles.fontCairo16WhiteRegular
                                .copyWith(fontSize: 14.sp),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
    );
  }

  void _resetSignature() {
    setState(() => _signedPdfBytes = null);
  }
}

// ─── PDF Viewer Dialog (separate stateful widget for clean setState) ─────────

class _PdfViewerDialog extends StatefulWidget {
  const _PdfViewerDialog({
    required this.contract,
    required this.initialBytes,
    required this.onSignatureAdded,
  });

  final UndertakingModel contract;
  final Uint8List? initialBytes;
  final ValueChanged<Uint8List> onSignatureAdded;

  @override
  State<_PdfViewerDialog> createState() => _PdfViewerDialogState();
}

class _PdfViewerDialogState extends State<_PdfViewerDialog> {
  // Own controller so pageNumber reflects what the user sees inside this dialog,
  // not the thumbnail viewer in the parent widget.
  final PdfViewerController _controller = PdfViewerController();
  late Uint8List? _bytes = widget.initialBytes;
  bool _isApplyingSignature = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── dialog header
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColors.lighterGrey,
              borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.touch_app_outlined,
                  color: AppColors.primaryOrange,
                  size: 20.r,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    AppStrings.instance.tapToSignHint,
                    style: AppTextStyles.fontCairo12TextGreyRegular.copyWith(
                      color: AppColors.primaryOrange,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(Icons.close, size: 20.r, color: AppColors.grey),
                ),
              ],
            ),
          ),

          // ── pdf viewer
          Flexible(
            child:
                _isApplyingSignature
                    ? SizedBox(
                      height: 405.h,
                      child: const Center(child: CircularProgressIndicator()),
                    )
                    : AspectRatio(
                      aspectRatio: 1 / 1.4,
                      child:
                          _bytes != null
                              ? SfPdfViewer.memory(
                                _bytes!,
                                controller: _controller,
                                canShowScrollHead: false,
                                pageSpacing: 0,
                                interactionMode: PdfInteractionMode.pan,
                                enableTextSelection: false,
                                onTap:
                                    (details) =>
                                        _onTapPdf(details.pagePosition),
                              )
                              : widget.contract.pdfView != null
                              ? SfPdfViewer.network(
                                widget.contract.pdfView!,
                                controller: _controller,
                                canShowScrollHead: false,
                                pageSpacing: 0,
                                interactionMode: PdfInteractionMode.pan,
                                enableTextSelection: false,
                                onTap:
                                    (details) =>
                                        _onTapPdf(details.pagePosition),
                              )
                              : const SizedBox.shrink(),
                    ),
          ),
        ],
      ),
    );
  }

  Future<void> _onTapPdf(Offset pagePosition) async {
    // Step 1: ask user to draw signature
    final signatureBytes = await showDialog<Uint8List>(
      context: context,
      builder: (_) => const _SignatureDialog(),
    );
    if (signatureBytes == null) return;

    setState(() => _isApplyingSignature = true);

    try {
      // Step 2: download / reuse pdf bytes
      Uint8List pdfBytes;
      if (_bytes != null) {
        pdfBytes = _bytes!;
      } else {
        final response = await http.get(
          Uri.parse(widget.contract.pdfDownload!),
        );
        pdfBytes = response.bodyBytes;
      }

      // Step 3: merge signature into pdf
      final doc = PdfDocument(inputBytes: pdfBytes);
      final page = doc.pages[_controller.pageNumber - 1];
      page.graphics.drawImage(
        PdfBitmap(signatureBytes),
        Rect.fromLTWH(pagePosition.dx, pagePosition.dy, 100, 50),
      );
      final updatedBytes = Uint8List.fromList(await doc.save());
      doc.dispose();

      setState(() {
        _bytes = updatedBytes;
        _isApplyingSignature = false;
      });

      // Notify parent so it stores signed bytes and shows the banner
      widget.onSignatureAdded(updatedBytes);

      if (mounted) {
        InAppNotification.showTopNotification(
          context,
          InAppNotification.successStyle(
            AppStrings.instance.signatureAddedSuccessfully,
          ),
        );
      }
    } on Exception catch (_) {
      setState(() => _isApplyingSignature = false);
      if (mounted) {
        InAppNotification.showTopNotification(
          context,
          InAppNotification.successStyle(
            AppStrings.instance.errorAddingSignature,
          ),
        );
      }
    }
  }
}

// ─── Redesigned Signature Dialog ─────────────────────────────────────────────

class _SignatureDialog extends StatefulWidget {
  const _SignatureDialog();

  @override
  State<_SignatureDialog> createState() => _SignatureDialogState();
}

class _SignatureDialogState extends State<_SignatureDialog> {
  final GlobalKey<SfSignaturePadState> _padKey = GlobalKey();
  bool _hasDrawn = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Row(
              children: [
                Container(
                  width: 38.r,
                  height: 38.r,
                  decoration: BoxDecoration(
                    gradient: AppColors.orangeGradient,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(
                    Icons.draw_outlined,
                    color: AppColors.white,
                    size: 20.r,
                  ),
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.instance.addYourSignature,
                      style: AppTextStyles.fontCairo16DarkBlackBold,
                    ),
                    Text(
                      AppStrings.instance.drawYourSignature,
                      style: AppTextStyles.fontCairo10DarkBlueMedium.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16.h),

            // Signature pad
            Container(
              height: 160.h,
              decoration: BoxDecoration(
                color: AppColors.lighterGrey,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: AppColors.lightGrey,
                  style: BorderStyle.solid,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: SfSignaturePad(
                  key: _padKey,
                  backgroundColor: Colors.transparent,
                  strokeColor: AppColors.darkBlack,
                  minimumStrokeWidth: 1.5,
                  maximumStrokeWidth: 4.0,
                  onDrawEnd: () => setState(() => _hasDrawn = true),
                ),
              ),
            ),

            SizedBox(height: 12.h),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _padKey.currentState?.clear();
                      setState(() => _hasDrawn = false);
                    },
                    icon: Icon(
                      Icons.refresh_rounded,
                      size: 16.r,
                      color: AppColors.grey,
                    ),
                    label: Text(
                      AppStrings.instance.clear,
                      style: AppTextStyles.fontCairo14DarkBlueMedium.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.lightGrey),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: _saveSignature,
                    icon: Icon(Icons.check, size: 16.r, color: AppColors.white),
                    label: Text(
                      AppStrings.instance.saveSignature,
                      style: AppTextStyles.fontCairo16WhiteRegular.copyWith(
                        fontSize: 14.sp,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryOrange,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveSignature() async {
    if (!_hasDrawn) return;
    final image = await _padKey.currentState!.toImage(pixelRatio: 3.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) return;
    final bytes = byteData.buffer.asUint8List();
    if (mounted) Navigator.of(context).pop(bytes);
  }
}
