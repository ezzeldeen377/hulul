import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class LottieScreen extends StatefulWidget {
  const LottieScreen({Key? key}) : super(key: key);

  @override
  State<LottieScreen> createState() => _LottieScreenState();
}

class _LottieScreenState extends State<LottieScreen> {
  final GlobalKey<SfSignaturePadState> _signaturePadKey = GlobalKey();
  Uint8List? _signedPdfBytes;
  Uint8List? _signatureImageBytes;

  Future<void> _handleSaveSignature() async {
    try {
      // 1. Export signature as image bytes
      final ui.Image signatureImage =
          await _signaturePadKey.currentState!.toImage();
      final ByteData? byteData = await signatureImage.toByteData(
        format: ui.ImageByteFormat.png,
      );
      final Uint8List signatureBytes = byteData!.buffer.asUint8List();

      // Save signature image bytes for preview
      setState(() {
        _signatureImageBytes = signatureBytes;
      });

      // 2. Load your existing PDF from assets (or use file picker)
      final ByteData pdfData = await rootBundle.load('assets/sample.pdf');
      final PdfDocument document = PdfDocument(
        inputBytes: pdfData.buffer.asUint8List(),
      );

      // 3. Add signature to first page at position (adjust as needed)
      final PdfPage page = document.pages[0];
      page.graphics.drawImage(
        PdfBitmap(signatureBytes),
        const Rect.fromLTWH(100, 500, 150, 80), // Customize placement and size
      );

      // 4. Save the modified PDF
      final List<int> updatedBytes = await document.save();
      document.dispose();

      setState(() {
        _signedPdfBytes = Uint8List.fromList(updatedBytes);
      });

      CustomToast.showSuccess(AppStrings.instance.complaintCreated);
    } catch (e) {
      print("Error saving signature: $e");
    }
  }

  Future<void> _handleClearSignature() async {
    _signaturePadKey.currentState!.clear();
    setState(() {
      _signatureImageBytes = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Signature Pad'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _handleSaveSignature,
          ),
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: _handleClearSignature,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SfSignaturePad(
              key: _signaturePadKey,
              backgroundColor: AppColors.lighterGrey,
              strokeColor: AppColors.black,
              minimumStrokeWidth: 1.0,
              maximumStrokeWidth: 4.0,
            ),
          ),
          if (_signatureImageBytes != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 100,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.grey),
                ),
                child: Image.memory(_signatureImageBytes!),
              ),
            ),
          if (_signedPdfBytes != null)
            SizedBox(
              height: 400,
              child: SfPdfViewer.memory(_signedPdfBytes!),
            ),
        ],
      ),
    );
  }
}
