import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'constants/api_constants.dart';
import 'auth_service.dart';

class AnalysisDetailsPage extends StatefulWidget {
  final int analysisId;
  final String inspectionType;
  final String result;
  final IconData icon;

  const AnalysisDetailsPage({
    super.key,
    required this.analysisId,
    required this.inspectionType,
    required this.result,
    required this.icon,
  });

  @override
  State<AnalysisDetailsPage> createState() => _AnalysisDetailsPageState();
}

class _AnalysisDetailsPageState extends State<AnalysisDetailsPage> {
  Map<String, dynamic>? analysisDetails;
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadAnalysisDetails();
  }

  Future<void> _loadAnalysisDetails() async {
    try {
      final authHeaders = await AuthService.getAuthHeaders();
      final response = await http.post(
        Uri.parse(ApiConstants.analysisItemEndpoint),
        headers: {
          ...authHeaders,
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'analysis_id': widget.analysisId,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          analysisDetails = data['analysis'];
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Failed to load analysis details: ${response.statusCode}';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Error loading analysis details: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPass = widget.result == 'PASS';
    final isPending = widget.result == 'PENDING';
    final resultColor = isPending 
        ? const Color(0xFFFF9800) // Orange for pending
        : isPass 
            ? const Color(0xFF27AE60) // Green for pass
            : const Color(0xFFE74C3C); // Red for fail

    if (isLoading) {
      return Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          title: const Text(
            'Analysis Details',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2C3E50),
            ),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF2C3E50)),
            onPressed: () => Navigator.of(context).pop(),
          ),
          systemOverlayStyle: SystemUiOverlayStyle.dark,
        ),
        body: const Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF4A90E2)),
          ),
        ),
      );
    }

    if (errorMessage != null) {
      return Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          title: const Text(
            'Analysis Details',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2C3E50),
            ),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF2C3E50)),
            onPressed: () => Navigator.of(context).pop(),
          ),
          systemOverlayStyle: SystemUiOverlayStyle.dark,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                errorMessage!,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _loadAnalysisDetails,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A90E2),
                  foregroundColor: Colors.white,
                ),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }
    
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          'Analysis Details',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2C3E50),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF2C3E50)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: resultColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: resultColor.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            widget.icon,
                            size: 24,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            analysisDetails?['checklist_section'] ?? widget.inspectionType,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Detailed analysis results and findings',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Result Status Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: resultColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            isPending 
                                ? Icons.access_time
                                : isPass 
                                    ? Icons.check_circle 
                                    : Icons.cancel,
                            color: resultColor,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Inspection Result',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2C3E50),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: resultColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: resultColor.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        analysisDetails?['result'] ?? widget.result,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: resultColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Description Card
              GestureDetector(
                onTap: () {
                  final description = analysisDetails?['analysis_description'] ?? _getDescription(widget.inspectionType);
                  _showScrollableDialog('Description', description);
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF4A90E2).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.description_outlined,
                              color: Color(0xFF4A90E2),
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Description',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2C3E50),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        analysisDetails?['analysis_description'] ?? _getDescription(widget.inspectionType),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF6C757D),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: const [
                          Text(
                            'Tap to view full content',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF4A90E2),
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward,
                            size: 16,
                            color: Color(0xFF4A90E2),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Location Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE74C3C).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.location_on_outlined,
                            color: Color(0xFFE74C3C),
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Location',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2C3E50),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _getLocationText(),
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6C757D),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Analysis Details Card
              GestureDetector(
                onTap: () {
                  _showScrollableDialog('Analysis Details', _getChecklistActions());
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF27AE60).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.analytics_outlined,
                              color: Color(0xFF27AE60),
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Analysis Details',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2C3E50),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _getChecklistActions(),
                        maxLines: 5,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF6C757D),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: const [
                          Text(
                            'Tap to view full content',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF4A90E2),
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward,
                            size: 16,
                            color: Color(0xFF4A90E2),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Recommendations Card (only show if status is Finish)
              if (analysisDetails?['status'] == 'Finish')
                GestureDetector(
                  onTap: () {
                    final recommendations = analysisDetails!['recommendations'] ?? 'No recommendations available at this time.';
                    _showScrollableDialog('Recommendations', recommendations);
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF9800).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.lightbulb_outline,
                                color: Color(0xFFFF9800),
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              'Recommendations',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2C3E50),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          analysisDetails?['recommendations'] ?? 'No recommendations available at this time.',
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6C757D),
                            height: 1.5,
                          ),
                        ),
                        if (analysisDetails?['recommendations'] != null) ...[
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: const [
                              Text(
                                'Tap to view full content',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF4A90E2),
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.arrow_forward,
                                size: 16,
                                color: Color(0xFF4A90E2),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              
              if (analysisDetails?['status'] == 'Finish')
                const SizedBox(height: 20),

              // Selected Checklist Items Card
              if (_getChecklistItems().isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF27AE60).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.checklist_outlined,
                              color: Color(0xFF27AE60),
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Selected Checklist Items',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2C3E50),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ..._getChecklistItems().map((item) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(top: 4),
                              child: const Icon(
                                Icons.check_circle,
                                color: Color(0xFF27AE60),
                                size: 20,
                              ),
                            ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Show section if available, make it bigger
                            if (item['section'] != null && item['section'].toString().isNotEmpty)
                              Text(
                                item['section'],
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF2C3E50),
                                  height: 1.4,
                                ),
                              ),
                            // Show actions with smaller text
                            if (item['actions'] != null && item['actions'].toString().isNotEmpty)
                              Padding(
                                padding: EdgeInsets.only(top: item['section'] != null && item['section'].toString().isNotEmpty ? 4 : 0),
                                child: Text(
                                  item['actions'],
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF6C757D),
                                    height: 1.5,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                          ],
                        ),
                      )).toList(),
                    ],
                  ),
                ),
              
              if (_getChecklistItems().isNotEmpty)
                const SizedBox(height: 20),
              
              // Entire Protection Button
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 20),
                child: ElevatedButton(
                  onPressed: () => _launchEntireProtection(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4A90E2),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),  
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.security_outlined, size: 20),
                      SizedBox(width: 12),
                      Text(
                        'Entire Protection',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.star, size: 16, color: Colors.amber),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getDescription(String inspectionType) {
    switch (inspectionType) {
      case 'Tyres & Wheels':
        return 'Comprehensive inspection of vehicle tyres and wheels including tread depth measurement, sidewall condition assessment, wheel alignment check, and overall structural integrity evaluation. This inspection ensures road safety and compliance with vehicle standards.';
      case 'Brakes':
        return 'Detailed examination of the vehicle\'s braking system including brake pad condition, disc/drum wear assessment, brake fluid level and quality check, brake line integrity, and overall braking performance evaluation. Critical for vehicle safety and stopping power.';
      case 'Engine':
        return 'Complete engine inspection including oil level and quality check, coolant system evaluation, belt and hose condition assessment, air filter inspection, and overall engine performance analysis. Ensures optimal engine operation and longevity.';
      case 'Lights & Electrical':
        return 'Comprehensive electrical system inspection covering all vehicle lights (headlights, taillights, indicators), battery condition and voltage, alternator performance, wiring integrity, and electrical component functionality. Essential for safety and reliability.';
      case 'Suspension':
        return 'Detailed suspension system evaluation including shock absorber condition, spring integrity, bushings and joints assessment, wheel alignment check, and overall ride quality analysis. Critical for vehicle handling and comfort.';
      case 'Exhaust System':
        return 'Complete exhaust system inspection including muffler condition, catalytic converter functionality, exhaust pipe integrity, emission levels check, and noise level assessment. Ensures environmental compliance and optimal performance.';
      default:
        return 'Vehicle inspection details and findings.';
    }
  }

  String _getLocation(String inspectionType) {
    switch (inspectionType) {
      case 'Tyres & Wheels':
        return 'Vehicle Inspection Station - Bay 3\n123 Inspection Lane, Melbourne VIC 3000\nInspected by: Robert Dwyer\nDate: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}';
      case 'Brakes':
        return 'Vehicle Inspection Station - Bay 3\n123 Inspection Lane, Melbourne VIC 3000\nInspected by: Robert Dwyer\nDate: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}';
      case 'Engine':
        return 'Vehicle Inspection Station - Bay 2\n123 Inspection Lane, Melbourne VIC 3000\nInspected by: Sarah Mitchell\nDate: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}';
      case 'Lights & Electrical':
        return 'Vehicle Inspection Station - Bay 1\n123 Inspection Lane, Melbourne VIC 3000\nInspected by: David Chen\nDate: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}';
      case 'Suspension':
        return 'Vehicle Inspection Station - Bay 4\n123 Inspection Lane, Melbourne VIC 3000\nInspected by: Lisa Thompson\nDate: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}';
      case 'Exhaust System':
        return 'Vehicle Inspection Station - Bay 5\n123 Inspection Lane, Melbourne VIC 3000\nInspected by: Michael Brown\nDate: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}';
      default:
        return 'Vehicle Inspection Station\n123 Inspection Lane, Melbourne VIC 3000';
    }
  }

  String _getLocationText() {
    if (analysisDetails?['country'] != null || analysisDetails?['state'] != null) {
      List<String> locationParts = [];
      if (analysisDetails?['state'] != null) {
        locationParts.add(analysisDetails!['state']);
      }
      if (analysisDetails?['country'] != null) {
        locationParts.add(analysisDetails!['country']);
      }
      return locationParts.isNotEmpty ? locationParts.join(', ') : 'Location not specified';
    }
    return _getLocation(widget.inspectionType);
  }

  String _getChecklistActions() {
    if (analysisDetails?['checklist_actions'] != null) {
      return analysisDetails!['checklist_actions'];
    }
    return _getAnalysisDetails(widget.inspectionType, widget.result);
  }

  List<Map<String, dynamic>> _getChecklistItems() {
    if (analysisDetails?['checklist_items'] != null) {
      // Return the checklist items array from backend
      return List<Map<String, dynamic>>.from(analysisDetails!['checklist_items']);
    } else if (analysisDetails?['checklist_actions'] != null) {
      // Fallback to parsing as string for backwards compatibility
      return analysisDetails!['checklist_actions']
          .toString()
          .split('\n')
          .where((item) => item.trim().isNotEmpty)
          .map((item) => {'actions': item.trim()})
          .toList();
    }
    return [];
  }

  void _showScrollableDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2C3E50),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Flexible(
                child: SingleChildScrollView(
                  child: Text(
                    content,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6C757D),
                      height: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4A90E2),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getAnalysisDetails(String inspectionType, String result) {
    switch (inspectionType) {
      case 'Tyres & Wheels':
        if (result == 'PASS') {
          return 'All tyres meet minimum tread depth requirements (3mm+). No visible sidewall damage or bulges detected. Wheels are properly aligned and balanced. Tyre pressure within recommended range. No signs of uneven wear patterns. Overall condition satisfactory for road use.';
        } else {
          return 'Tread depth below minimum requirement on front tyres (2.1mm). Minor sidewall cracking detected on rear left tyre. Wheel alignment slightly off-center. Tyre pressure below recommended levels. Uneven wear pattern indicates potential suspension issues. Immediate attention required before road use.';
        }
      case 'Brakes':
        if (result == 'PASS') {
          return 'Brake pads have adequate thickness remaining (8mm+). Disc surfaces are smooth with minimal wear. Brake fluid level is optimal and fluid quality is good. Brake lines show no signs of leakage or damage. Braking performance meets safety standards. System functioning correctly.';
        } else {
          return 'Brake pads worn below minimum thickness (3mm). Disc surfaces show excessive wear and scoring. Brake fluid level low and fluid appears contaminated. Minor brake line corrosion detected. Braking performance below acceptable standards. Immediate brake system service required.';
        }
      case 'Engine':
        if (result == 'PASS') {
          return 'Engine oil level optimal with good quality. Coolant system functioning properly with adequate fluid levels. All belts and hoses in good condition with no visible wear. Air filter clean and functioning correctly. Engine performance within normal parameters. No unusual noises or vibrations detected.';
        } else {
          return 'Engine oil level low and appears contaminated. Coolant system shows signs of leakage. Drive belt showing excessive wear and cracking. Air filter dirty and needs replacement. Engine performance below optimal with unusual noises detected. Immediate service recommended.';
        }
      case 'Lights & Electrical':
        if (result == 'PASS') {
          return 'All vehicle lights functioning correctly including headlights, taillights, indicators, and brake lights. Battery voltage within normal range (12.6V). Alternator charging properly. All electrical components operational. Wiring harness in good condition with no visible damage.';
        } else {
          return 'Left headlight bulb burnt out. Right indicator not functioning properly. Battery voltage low (11.8V) indicating potential charging issues. Alternator belt loose and needs adjustment. Minor wiring damage detected near engine bay. Electrical system requires attention.';
        }
      case 'Suspension':
        if (result == 'PASS') {
          return 'Shock absorbers functioning properly with no visible leaks. Springs in good condition with proper tension. All bushings and joints within acceptable wear limits. Wheel alignment within specifications. Ride quality smooth with no unusual noises or vibrations.';
        } else {
          return 'Front shock absorbers showing signs of oil leakage. Rear springs showing signs of fatigue and reduced tension. Lower control arm bushings worn and need replacement. Wheel alignment out of specifications. Suspension system requires immediate attention for safety.';
        }
      case 'Exhaust System':
        if (result == 'PASS') {
          return 'Muffler in good condition with no visible damage or corrosion. Catalytic converter functioning properly. Exhaust pipes secure with no leaks detected. Emission levels within acceptable limits. Exhaust noise levels within legal requirements. System operating efficiently.';
        } else {
          return 'Muffler showing signs of corrosion and potential failure. Catalytic converter efficiency below acceptable levels. Exhaust pipe connection loose with minor gas leakage. Emission levels above legal limits. Exhaust system requires immediate repair for compliance.';
        }
      default:
        return 'Analysis details and findings for this inspection.';
    }
  }

  Future<void> _launchEntireProtection(BuildContext context) async {
    // Show upgrade dialog first
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF4A90E2).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.security_outlined,
                color: Color(0xFF4A90E2),
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Entire Protection',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: Color(0xFF4A90E2),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Upgrade to Entire Protection for comprehensive vehicle services based on your analysis:',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF6C757D),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF4A90E2).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFF4A90E2).withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildServiceItem('🔧 Complete Vehicle Inspection'),
                  _buildServiceItem('🛡️ Preventive Maintenance Plan'),
                  _buildServiceItem('📋 Detailed Service Recommendations'),
                  _buildServiceItem('💰 Priority Service Booking'),
                  _buildServiceItem('📱 Real-time Service Updates'),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF6C757D),
            ),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _launchIkalypsoWebsite(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4A90E2),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Upgrade Now'),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceItem(String service) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        service,
        style: const TextStyle(
          fontSize: 13,
          color: Color(0xFF2C3E50),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Future<void> _launchIkalypsoWebsite(BuildContext context) async {
    final Uri url = Uri.parse('https://www.ikalypso.com/');
    try {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (e) {
      _showErrorDialog(context, 'Error opening website: $e');
    }
  }

  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFE74C3C).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.error_outline,
                color: Color(0xFFE74C3C),
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Error',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: Color(0xFFE74C3C),
              ),
            ),
          ],
        ),
        content: Text(
          message,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF6C757D),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF4A90E2),
            ),
            child: const Text('OK', style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
