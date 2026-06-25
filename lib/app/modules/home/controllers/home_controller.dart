import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../../data/services/pdf_service.dart';
import '../../../routes/app_pages.dart';

class HomeController extends GetxController {
  final countTextController = '1'.obs;
  final barcodeTextController = ''.obs;
  final selectedType = 'Code 128'.obs;

  final types = [
    'Code 128',
    'Code 39',
    'Codabar',
    'EAN-13',
    'EAN-8',
    'UPC-A',
    'UPC-E',
    'ITF',
    'QR Code',
  ];



  final TextEditingController textEditingController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    textEditingController.text = barcodeTextController.value;
  }

  void updateBarcodeText(String value) {
    barcodeTextController.value = value;
    textEditingController.text = value;
  }

  Future<void> scanFromCamera() async {
    final result = await Get.toNamed(Routes.SCANNER);
    if (result != null && result is String) {
      updateBarcodeText(result);
    }
  }

  Future<void> scanFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      final MobileScannerController scannerController =
          MobileScannerController();
      final BarcodeCapture? capture = await scannerController.analyzeImage(
        image.path,
      );
      if (capture != null &&
          capture.barcodes.isNotEmpty &&
          capture.barcodes.first.rawValue != null) {
        updateBarcodeText(capture.barcodes.first.rawValue!);
      } else {
        Get.snackbar(
          'Error',
          'No barcode found in the selected image.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
      scannerController.dispose();
    }
  }

  void generatePdf() {
    int count = int.tryParse(countTextController.value) ?? 1;
    if (count < 1) count = 1;

    PdfService.generateAndDownloadPdf(
      count: count,
      text: barcodeTextController.value,
      type: selectedType.value,
    );
  }
}
