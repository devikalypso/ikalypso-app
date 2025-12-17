import 'package:flutter/material.dart';
import 'section_service.dart';

class SectionSelectionDialog extends StatefulWidget {
  final String mediaType; // 'image' or 'video'
  
  const SectionSelectionDialog({
    super.key,
    required this.mediaType,
  });

  @override
  State<SectionSelectionDialog> createState() => _SectionSelectionDialogState();
}

class _SectionSelectionDialogState extends State<SectionSelectionDialog> {
  List<String> _sections = [];
  String? _selectedSection;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadSections();
  }

  Future<void> _loadSections() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // First try to get sections by user's country (includes GLOBAL sections)
      final userCountry = await SectionService.getUserCountry();
      Map<String, dynamic> result;
      
      if (userCountry != null && userCountry.isNotEmpty) {
        result = await SectionService.getSectionsByCountry(userCountry);
        
        // If no sections found for country, try GLOBAL sections as fallback
        if (!result['success'] || (result['sections'] as List).isEmpty) {
          result = await SectionService.getGlobalSections();
        }
      } else {
        // If no country is available, try GLOBAL sections first, then all sections
        result = await SectionService.getGlobalSections();
        if (!result['success'] || (result['sections'] as List).isEmpty) {
          result = await SectionService.getAllSections();
        }
      }

      if (result['success']) {
        final sections = List<String>.from(result['sections'] ?? []);
        setState(() {
          _sections = sections;
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = result['message'] ?? 'Failed to load sections';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Error loading sections: $e';
        _isLoading = false;
      });
    }
  }

  void _submit() {
    if (_selectedSection == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a section before proceeding'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Navigator.of(context).pop(_selectedSection);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400, maxHeight: 600),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  widget.mediaType == 'image' ? Icons.image : Icons.videocam,
                  color: const Color(0xFF4A90E2),
                  size: 28,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Select Inspection Section',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2C3E50),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                  color: const Color(0xFF6C757D),
                ),
              ],
            ),
            
            const SizedBox(height: 8),
            
            Text(
              'Choose the inspection section for your ${widget.mediaType}\n(Sections include country-specific and GLOBAL options)',
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6C757D),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Content
            if (_isLoading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (_errorMessage != null)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: 48,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _errorMessage!,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadSections,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              )
            else if (_sections.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Text(
                    'No sections available',
                    style: TextStyle(
                      color: Color(0xFF6C757D),
                      fontSize: 14,
                    ),
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: _sections.length,
                  itemBuilder: (context, index) {
                    final section = _sections[index];
                    final isSelected = _selectedSection == section;
                    
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _selectedSection = section;
                          });
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isSelected 
                                ? const Color(0xFF4A90E2).withOpacity(0.1)
                                : Colors.white,
                            border: Border.all(
                              color: isSelected 
                                  ? const Color(0xFF4A90E2)
                                  : const Color(0xFFE9ECEF),
                              width: isSelected ? 2 : 1,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                isSelected 
                                    ? Icons.radio_button_checked
                                    : Icons.radio_button_unchecked,
                                color: isSelected 
                                    ? const Color(0xFF4A90E2)
                                    : const Color(0xFF6C757D),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  section,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: isSelected 
                                        ? FontWeight.w600 
                                        : FontWeight.w400,
                                    color: isSelected 
                                        ? const Color(0xFF4A90E2)
                                        : const Color(0xFF2C3E50),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            
            const SizedBox(height: 24),
            
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: Color(0xFF6C757D)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        color: Color(0xFF6C757D),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4A90E2),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Continue',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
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
}
