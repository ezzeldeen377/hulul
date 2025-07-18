import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/widgets/alert_dialog.dart';
import 'package:hulul/core/widgets/inapp_notification.dart';
import 'package:hulul/features/orders/data/models/contract_model.dart';
import 'package:hulul/features/orders/presentation/widgets/order_details/contract_dialog.dart';
import 'package:hulul/features/orders/presentation/widgets/order_details/custom_component.dart';
import 'package:hulul/features/settings/data/models/undertaking_response.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';

class ResourcesContractItem extends StatefulWidget {
  ResourcesContractItem({
    super.key,
    required this.contract,
    required this.isSelected,
  });
  UndertakingModel contract;
  final bool isSelected;
  @override
  State<ResourcesContractItem> createState() => _ResourcesContractItemState();
}

class _ResourcesContractItemState extends State<ResourcesContractItem> {
  Offset? _signaturePosition;
  final PdfViewerController _pdfViewerController = PdfViewerController();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 18.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: AppColors.lighterGrey,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: widget.isSelected
            ? [
                BoxShadow(
                  color: AppColors.greenSuccess.withAlpha(127),
                  spreadRadius: 0,
                  blurRadius: 20,
                  offset: Offset(0, 0),
                ),
              ]
            : null,
        border: widget.isSelected
            ? Border.all(color: AppColors.greenSuccess, width: 1)
            : null,
      ),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 13.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 100.h,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SfPdfViewer.memory(
                base64Decode(widget.contract.base64Content),
                controller: _pdfViewerController,
                canShowScrollHead: false,
                pageSpacing: 0,
                initialZoomLevel: 1.0,
                enableDoubleTapZooming: true,
                maxZoomLevel: 3.0,
                pageLayoutMode: PdfPageLayoutMode.continuous,
                scrollDirection: PdfScrollDirection.vertical,
                interactionMode: PdfInteractionMode.pan,
                enableTextSelection: false,
              ),
            ),
          ),
          SizedBox(height: 20.h),
          if (widget.isSelected)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () async {
                    InAppNotification.showTopNotification(
                      context,
                      InAppNotification.successStyle(
                          "اضغط على المكان المراد التوقيع فيه"),
                    );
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
                            color: AppColors.greenSuccess,
                            width: 1,
                          ),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: false ? AppColors.greenSuccess : null,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        "قبول التعهد",
                        style: AppTextStyles.fontCairo12BlackMedium,
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    changeContractStatus(false);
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
                            color: AppColors.gradientOrangeDark,
                            width: 1,
                          ),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: true ? null : AppColors.gradientOrangeDark,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        "رفض التعهد",
                        style: AppTextStyles.fontCairo12BlackMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          if (widget.isSelected) SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomComponent(
                title: "عرض التعهد",
                onTap: () {
                  showCustomContractDialog(context, widget.contract);
                },
                iconPath: AppIcons.view,
              ),
            ],
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }

  void showCustomContractDialog(
    BuildContext context,
    UndertakingModel contract,
  ) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: AppColors.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 600.h,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SfPdfViewer.memory(
                    base64Decode(contract.base64Content),
                    canShowScrollHead: false,
                    pageSpacing: 0,
                    initialZoomLevel: 1.0,
                    enableDoubleTapZooming: true,
                    maxZoomLevel: 3.0,
                    pageLayoutMode: PdfPageLayoutMode.continuous,
                    scrollDirection: PdfScrollDirection.vertical,
                    interactionMode: PdfInteractionMode.pan,
                    enableTextSelection: false,
                    onTap: (PdfGestureDetails details) {
                      setState(() {
                        _signaturePosition = details.position;
                      });
                      if (_signaturePosition != null) {
                        Navigator.pop(context);
                        showSignaturePadAndApply(_signaturePosition!);
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> showSignaturePadAndApply(Offset position) async {
    Uint8List? signatureBytes = await showDialog(
      context: context,
      builder: (_) => SignatureDialog(),
    );

    if (signatureBytes == null) return;

    final Uint8List pdfBytes = base64Decode(widget.contract.base64Content);
    final PdfDocument document = PdfDocument(inputBytes: pdfBytes);

    final PdfPage page = document.pages[_pdfViewerController.pageNumber - 1];
    
    double pdfX = position.dx * page.size.width / context.size!.width;
    double pdfY = position.dy * page.size.height / context.size!.height;

    page.graphics.drawImage(
      PdfBitmap(signatureBytes),
      Rect.fromLTWH(pdfX, pdfY, 100, 50),
    );

    final List<int> updatedBytes = await document.save();
    document.dispose();

    final String newBase64 = base64Encode(updatedBytes);

    setState(() {
      widget.contract.base64Content = newBase64;
      _signaturePosition = null;
    });

    InAppNotification.showTopNotification(
      context,
      InAppNotification.successStyle("تم التوقيع على التعهد بنجاح"),
    );
  }

  void changeContractStatus(bool status) {
    setState(() {});
  }
}

class SignatureDialog extends StatefulWidget {
  @override
  State<SignatureDialog> createState() => _SignatureDialogState();
}

class _SignatureDialogState extends State<SignatureDialog> {
  final GlobalKey<SfSignaturePadState> _signatureKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("أضف توقيعك"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            height: 150,
            child: SfSignaturePad(
              key: _signatureKey,
              backgroundColor: Colors.white,
              strokeColor: Colors.black,
              minimumStrokeWidth: 1.0,
              maximumStrokeWidth: 4.0,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {
                  _signatureKey.currentState?.clear();
                },
                child: const Text("مسح"),
              ),
              ElevatedButton(
                onPressed: () async {
                  final image = await _signatureKey.currentState!.toImage();
                  final byteData = await image.toByteData(
                    format: ui.ImageByteFormat.png,
                  );
                  final bytes = byteData!.buffer.asUint8List();
                  Navigator.of(context).pop(bytes);
                },
                child: const Text("حفظ التوقيع"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
