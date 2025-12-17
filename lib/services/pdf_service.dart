import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart';

class PdfService {
  static Future<void> generateAnalysisReport(List<Map<String, dynamic>> analyses) async {
    if (analyses.isEmpty) {
      throw Exception('No analyses provided to generate report');
    }

    try {
      final pdf = pw.Document();

      for (int i = 0; i < analyses.length; i++) {
        final analysis = analyses[i];

        pdf.addPage(
          pw.MultiPage(
            pageFormat: PdfPageFormat.a4,
            margin: const pw.EdgeInsets.all(40),
            build: (pw.Context context) {
              return [
                // Header
                _buildHeader(analysis),
                pw.SizedBox(height: 30),
                
                // Result Status
                _buildResultSection(analysis),
                pw.SizedBox(height: 20),
                
                // Analysis Information
                _buildAnalysisInfo(analysis),
                pw.SizedBox(height: 20),
                
                // Description
                if (analysis['analysis_description'] != null && 
                    analysis['analysis_description'].toString().trim().isNotEmpty)
                  _buildDescriptionSection(analysis),
                if (analysis['analysis_description'] != null && 
                    analysis['analysis_description'].toString().trim().isNotEmpty)
                  pw.SizedBox(height: 20),
                
                // Checklist Actions
                if (analysis['checklist_actions'] != null && 
                    analysis['checklist_actions'].toString().trim().isNotEmpty)
                  _buildChecklistActions(analysis),
                if (analysis['checklist_actions'] != null && 
                    analysis['checklist_actions'].toString().trim().isNotEmpty)
                  pw.SizedBox(height: 20),
                
                // Checklist Items
                if (analysis['checklist_items'] != null && 
                    (analysis['checklist_items'] is List) &&
                    (analysis['checklist_items'] as List).isNotEmpty)
                  _buildChecklistItems(analysis),
                if (analysis['checklist_items'] != null && 
                    (analysis['checklist_items'] is List) &&
                    (analysis['checklist_items'] as List).isNotEmpty)
                  pw.SizedBox(height: 20),
                
                // Recommendations
                if (analysis['recommendations'] != null && 
                    analysis['recommendations'].toString().trim().isNotEmpty &&
                    (analysis['status'] == 'Finish' || analysis['status'] == null))
                  _buildRecommendations(analysis),
                
                // Footer
                pw.Spacer(),
                _buildFooter(analysis),
              ];
            },
          ),
        );
      }

      await _saveAndOpenPdf(pdf);
    } catch (e) {
      throw Exception('Error generating PDF document: $e');
    }
  }

  static pw.Widget _buildHeader(Map<String, dynamic> analysis) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(20),
      decoration: pw.BoxDecoration(
        color: PdfColors.blue50,
        borderRadius: pw.BorderRadius.circular(10),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'iKalypso Analysis Report',
            style: pw.TextStyle(
              fontSize: 24,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.blue900,
            ),
          ),
          pw.SizedBox(height: 8),
          pw.Text(
            analysis['checklist_section'] ?? 
            analysis['item_checked'] ?? 
            'Vehicle Inspection',
            style: pw.TextStyle(
              fontSize: 18,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.grey800,
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildResultSection(Map<String, dynamic> analysis) {
    final result = analysis['result'] ?? 'UNKNOWN';
    final isPass = result == 'PASS';
    final isPending = result == 'PENDING';
    final resultColor = isPending
        ? PdfColors.orange
        : isPass
            ? PdfColors.green
            : PdfColors.red;
    
    // Use lighter shades for background
    final backgroundColor = isPending
        ? PdfColors.orange100
        : isPass
            ? PdfColors.green100
            : PdfColors.red100;

    return pw.Container(
      padding: const pw.EdgeInsets.all(20),
      decoration: pw.BoxDecoration(
        color: backgroundColor,
        borderRadius: pw.BorderRadius.circular(10),
        border: pw.Border.all(color: resultColor, width: 2),
      ),
      child: pw.Center(
        child: pw.Text(
          'Result: $result',
          style: pw.TextStyle(
            fontSize: 28,
            fontWeight: pw.FontWeight.bold,
            color: resultColor,
          ),
        ),
      ),
    );
  }

  static pw.Widget _buildAnalysisInfo(Map<String, dynamic> analysis) {
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');
    String dateStr = 'N/A';
    
    try {
      if (analysis['created_at'] != null) {
        final date = DateTime.parse(analysis['created_at']);
        dateStr = dateFormat.format(date);
      }
    } catch (e) {
      dateStr = analysis['created_at']?.toString() ?? 'N/A';
    }

    String location = 'N/A';
    if (analysis['state'] != null || analysis['country'] != null) {
      List<String> locationParts = [];
      if (analysis['state'] != null) {
        locationParts.add(analysis['state']);
      }
      if (analysis['country'] != null) {
        locationParts.add(analysis['country']);
      }
      location = locationParts.isNotEmpty ? locationParts.join(', ') : 'N/A';
    }

    return pw.Container(
      padding: const pw.EdgeInsets.all(15),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        borderRadius: pw.BorderRadius.circular(10),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Analysis Information',
            style: pw.TextStyle(
              fontSize: 16,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.grey800,
            ),
          ),
          pw.SizedBox(height: 10),
          _buildInfoRow('Date', dateStr),
          _buildInfoRow('Location', location),
          if (analysis['language'] != null)
            _buildInfoRow('Language', analysis['language']),
        ],
      ),
    );
  }

  static pw.Widget _buildInfoRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 5),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(
            width: 100,
            child: pw.Text(
              '$label:',
              style: pw.TextStyle(
                fontSize: 12,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.grey700,
              ),
            ),
          ),
          pw.Expanded(
            child: pw.Text(
              value,
              style: pw.TextStyle(
                fontSize: 12,
                color: PdfColors.grey800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildDescriptionSection(Map<String, dynamic> analysis) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(15),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        borderRadius: pw.BorderRadius.circular(10),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Description',
            style: pw.TextStyle(
              fontSize: 16,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.grey800,
            ),
          ),
          pw.SizedBox(height: 10),
          pw.Text(
            analysis['analysis_description'] ?? '',
            style: pw.TextStyle(
              fontSize: 12,
              color: PdfColors.grey800,
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildChecklistActions(Map<String, dynamic> analysis) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(15),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        borderRadius: pw.BorderRadius.circular(10),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Analysis Details',
            style: pw.TextStyle(
              fontSize: 16,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.grey800,
            ),
          ),
          pw.SizedBox(height: 10),
          pw.Text(
            analysis['checklist_actions'] ?? '',
            style: pw.TextStyle(
              fontSize: 12,
              color: PdfColors.grey800,
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildChecklistItems(Map<String, dynamic> analysis) {
    final items = analysis['checklist_items'] as List?;
    if (items == null || items.isEmpty) {
      return pw.SizedBox.shrink();
    }

    return pw.Container(
      padding: const pw.EdgeInsets.all(15),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        borderRadius: pw.BorderRadius.circular(10),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Selected Checklist Items',
            style: pw.TextStyle(
              fontSize: 16,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.grey800,
            ),
          ),
          pw.SizedBox(height: 10),
          ...items.map((item) {
            return pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 8),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    '• ',
                    style: pw.TextStyle(
                      fontSize: 14,
                      color: PdfColors.green,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        if (item['section'] != null && item['section'].toString().isNotEmpty)
                          pw.Text(
                            item['section'],
                            style: pw.TextStyle(
                              fontSize: 13,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.grey800,
                            ),
                          ),
                        if (item['actions'] != null && item['actions'].toString().isNotEmpty)
                          pw.Text(
                            item['actions'],
                            style: pw.TextStyle(
                              fontSize: 12,
                              color: PdfColors.grey700,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  static pw.Widget _buildRecommendations(Map<String, dynamic> analysis) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(15),
      decoration: pw.BoxDecoration(
        color: PdfColors.orange50,
        borderRadius: pw.BorderRadius.circular(10),
        border: pw.Border.all(color: PdfColors.orange, width: 1),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            children: [
              pw.Text(
                '💡 ',
                style: pw.TextStyle(fontSize: 16),
              ),
              pw.Text(
                'Recommendations',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.orange900,
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 10),
          pw.Text(
            analysis['recommendations'] ?? '',
            style: pw.TextStyle(
              fontSize: 12,
              color: PdfColors.grey800,
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildFooter(Map<String, dynamic> analysis) {
    final dateFormat = DateFormat('dd/MM/yyyy');
    final now = DateTime.now();
    
    return pw.Container(
      padding: const pw.EdgeInsets.all(15),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey200,
        borderRadius: pw.BorderRadius.circular(10),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          pw.Text(
            'Generated by iKalypso',
            style: pw.TextStyle(
              fontSize: 12,
              color: PdfColors.grey700,
            ),
          ),
          pw.SizedBox(height: 5),
          pw.Text(
            'Report generated on: ${dateFormat.format(now)}',
            style: pw.TextStyle(
              fontSize: 10,
              color: PdfColors.grey600,
            ),
          ),
        ],
      ),
    );
  }

  static Future<void> _saveAndOpenPdf(pw.Document pdf) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final filename = 'ikalypso_report_$timestamp.pdf';
      final file = File('${directory.path}/$filename');
      
      final bytes = await pdf.save();
      await file.writeAsBytes(bytes);
      
      try {
        await Share.shareXFiles(
          [XFile(file.path)],
          text: 'iKalypso Analysis Report',
          subject: 'Analysis Report',
        );
      } catch (shareError) {
        try {
          await Printing.layoutPdf(
            onLayout: (PdfPageFormat format) async => bytes,
          );
        } catch (printError) {
          throw Exception(
            'PDF saved successfully to: ${file.path}\n'
            'However, sharing failed: $shareError\n'
            'Print also failed: $printError\n'
            'You can find the PDF in your device\'s documents folder.'
          );
        }
      }
    } catch (e) {
      if (e.toString().contains('PDF saved successfully')) {
        throw e;
      } else {
        throw Exception('Failed to save or share PDF: $e');
      }
    }
  }
}

