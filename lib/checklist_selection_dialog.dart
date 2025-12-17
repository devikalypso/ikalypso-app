import 'package:flutter/material.dart';
import 'checklist_service.dart';

class ChecklistSelectionDialog extends StatefulWidget {
  final String mediaType; // 'image' or 'video'
  
  const ChecklistSelectionDialog({
    super.key,
    required this.mediaType,
  });

  @override
  State<ChecklistSelectionDialog> createState() => _ChecklistSelectionDialogState();
}

class _ChecklistSelectionDialogState extends State<ChecklistSelectionDialog> {
  List<ChecklistItem> _checklists = [];
  Set<int> _selectedChecklistIds = {};
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadChecklists();
  }

  Future<void> _loadChecklists() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await ChecklistService.getChecklistsWithFallback();

      if (result['success']) {
        final checklists = List<ChecklistItem>.from(result['checklists'] ?? []);
        setState(() {
          _checklists = checklists;
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = result['message'] ?? 'Failed to load checklists';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Error loading checklists: $e';
        _isLoading = false;
      });
    }
  }

  void _toggleChecklist(int checklistId) {
    setState(() {
      if (_selectedChecklistIds.contains(checklistId)) {
        _selectedChecklistIds.remove(checklistId);
      } else {
        _selectedChecklistIds.add(checklistId);
      }
    });
  }

  void _submit() {
    if (_selectedChecklistIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one checklist item before proceeding'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Get selected checklists
    final selectedChecklists = _checklists
        .where((checklist) => _selectedChecklistIds.contains(checklist.id))
        .toList();

    Navigator.of(context).pop(selectedChecklists);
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
                    'Diagnose Specific Car Function',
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
              'Choose the checklist items for your ${widget.mediaType}\n(You can select multiple items)',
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
                        onPressed: _loadChecklists,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              )
            else if (_checklists.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Text(
                    'No checklist items available',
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
                  itemCount: _checklists.length,
                  itemBuilder: (context, index) {
                    final checklist = _checklists[index];
                    final isSelected = _selectedChecklistIds.contains(checklist.id);
                    
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: InkWell(
                        onTap: () => _toggleChecklist(checklist.id),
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
                                    ? Icons.check_box
                                    : Icons.check_box_outline_blank,
                                color: isSelected 
                                    ? const Color(0xFF4A90E2)
                                    : const Color(0xFF6C757D),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      checklist.section,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: isSelected 
                                            ? const Color(0xFF4A90E2)
                                            : const Color(0xFF2C3E50),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      checklist.item,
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
                                    if (checklist.country != 'GLOBAL') ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        'Country: ${checklist.country}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: isSelected 
                                              ? const Color(0xFF4A90E2).withOpacity(0.8)
                                              : const Color(0xFF6C757D),
                                        ),
                                      ),
                                    ],
                                  ],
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
            
            // Selected count indicator
            if (_selectedChecklistIds.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF4A90E2).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${_selectedChecklistIds.length} item${_selectedChecklistIds.length == 1 ? '' : 's'} selected',
                  style: const TextStyle(
                    color: Color(0xFF4A90E2),
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            
            const SizedBox(height: 16),
            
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
                      'Next',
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
