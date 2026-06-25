import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:barcode/barcode.dart';

class PdfService {
  static Barcode getBarcode(String type) {
    switch (type) {
      case 'Code 128':
        return Barcode.code128();
      case 'Code 39':
        return Barcode.code39();
      case 'Codabar':
        return Barcode.codabar();
      case 'EAN-13':
        return Barcode.ean13();
      case 'EAN-8':
        return Barcode.ean8();
      case 'UPC-A':
        return Barcode.upcA();
      case 'UPC-E':
        return Barcode.upcE();
      case 'ITF':
        return Barcode.itf();
      case 'QR Code':
        return Barcode.qrCode();
      default:
        return Barcode.code128();
    }
  }
  static Future<void> generateAndDownloadPdf({
    required int count,
    required String text,
    required String type,
  }) async {
    final pdf = pw.Document();

    final bc = getBarcode(type);
    
    // Calculate how many barcodes can fit in a grid on A4.

    final widgets = <pw.Widget>[];

    for (var i = 0; i < count; i++) {
      try {
        final svg = bc.toSvg(
          text.isEmpty ? '123456789' : text,
          width: 150,
          height: 80,
          drawText: false, // We will draw the text manually below if needed, or let barcode draw it
        );

        widgets.add(
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            child: pw.Column(
              mainAxisSize: pw.MainAxisSize.min,
              children: [
                pw.Text('SAM BRO', style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 5),
                pw.SvgImage(svg: svg, width: 150, height: 80),
                pw.SizedBox(height: 5),
                pw.Text(text.isEmpty ? '123456789' : text, style: const pw.TextStyle(fontSize: 10)),
              ],
            ),
          ),
        );
      } catch (e) {
        // Fallback or error handling for invalid barcode text
        widgets.add(pw.Text('Invalid Data: $text'));
      }
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (context) {
          return [
            pw.Wrap(
              spacing: 10,
              runSpacing: 20,
              alignment: pw.WrapAlignment.spaceEvenly,
              children: widgets,
            )
          ];
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: 'barcodes.pdf',
    );
  }
}
