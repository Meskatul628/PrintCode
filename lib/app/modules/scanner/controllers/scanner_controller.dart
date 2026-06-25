import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerController extends GetxController {
  final MobileScannerController cameraController = MobileScannerController();

  void onDetect(BarcodeCapture capture) {
    final List<Barcode> barcodes = capture.barcodes;
    if (barcodes.isNotEmpty && barcodes.first.rawValue != null) {
      Get.back(result: barcodes.first.rawValue);
    }
  }

  @override
  void onClose() {
    cameraController.dispose();
    super.onClose();
  }
}
