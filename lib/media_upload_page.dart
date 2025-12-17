import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:camera/camera.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:convert';
import 'config.dart';
import 'section_selection_dialog.dart';
import 'auth_service.dart';
import 'login_page.dart';

class MediaUploadPage extends StatefulWidget {
  const MediaUploadPage({super.key});

  @override
  State<MediaUploadPage> createState() => _MediaUploadPageState();
}

class _MediaUploadPageState extends State<MediaUploadPage> {
  final ImagePicker _picker = ImagePicker();
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isRecording = false;
  bool _isUploading = false;
  String? _selectedImagePath;
  String? _recordedVideoPath;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    _cameras = await availableCameras();
    if (_cameras!.isNotEmpty) {
      _cameraController = CameraController(
        _cameras![0],
        ResolutionPreset.high,
        enableAudio: true,
      );
      await _cameraController!.initialize();
      setState(() {});
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );
      
      if (image != null) {
        setState(() {
          _selectedImagePath = image.path;
          _recordedVideoPath = null; // Clear video if image is selected
        });
      }
    } catch (e) {
      _showErrorDialog('Error picking image: $e');
    }
  }

  Future<void> _takePicture() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );
      
      if (image != null) {
        setState(() {
          _selectedImagePath = image.path;
          _recordedVideoPath = null; // Clear video if image is selected
        });
      }
    } catch (e) {
      _showErrorDialog('Error taking picture: $e');
    }
  }

  Future<void> _startVideoRecording() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      _showErrorDialog('Camera not initialized');
      return;
    }

    try {
      await _cameraController!.startVideoRecording();
      setState(() {
        _isRecording = true;
        _selectedImagePath = null; // Clear image if video is being recorded
      });
    } catch (e) {
      _showErrorDialog('Error starting video recording: $e');
    }
  }

  Future<void> _stopVideoRecording() async {
    if (_cameraController == null || !_isRecording) return;

    try {
      final XFile video = await _cameraController!.stopVideoRecording();
      setState(() {
        _isRecording = false;
        _recordedVideoPath = video.path;
      });
    } catch (e) {
      _showErrorDialog('Error stopping video recording: $e');
    }
  }

  Future<void> _uploadMedia() async {
    if (_selectedImagePath == null && _recordedVideoPath == null) {
      _showErrorDialog('Please select an image or record a video first');
      return;
    }

    // Show section selection dialog first
    String mediaType = _selectedImagePath != null ? 'image' : 'video';
    final selectedSection = await showDialog<String>(
      context: context,
      builder: (context) => SectionSelectionDialog(mediaType: mediaType),
    );

    if (selectedSection == null) {
      // User cancelled section selection
      return;
    }

    setState(() {
      _isUploading = true;
    });

    try {
      String? filePath = _selectedImagePath ?? _recordedVideoPath;
      
      File file = File(filePath!);
      
      // Get authentication token
      final token = await AuthService.getToken();
      
      if (token == null) {
        _showErrorDialog('Not authenticated. Please login again.', isAuthError: true);
        setState(() {
          _isUploading = false;
        });
        return;
      }
      
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(mediaType == 'image' 
            ? ApiConfig.imageUploadEndpoint 
            : ApiConfig.videoUploadEndpoint),
      );
      
      request.headers.addAll({
        'Authorization': 'Bearer $token',
      });
      
      request.files.add(await http.MultipartFile.fromPath(
        'file',
        file.path,
        filename: file.path.split('/').last,
      ));
      
      request.fields['media_type'] = mediaType;
      request.fields['section'] = selectedSection;
      
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        // Parse the response
        Map<String, dynamic> responseData = jsonDecode(response.body);
        _showSuccessDialog('Media uploaded successfully!\nFile: ${responseData['filename']}');
        setState(() {
          _selectedImagePath = null;
          _recordedVideoPath = null;
        });
      } else {
        Map<String, dynamic> errorData = jsonDecode(response.body);
        String errorMessage = errorData['detail'] ?? 'Unknown error';
        bool isAuthError = _isAuthenticationError(errorMessage, response.statusCode);
        _showErrorDialog('Upload failed: $errorMessage', isAuthError: isAuthError);
      }
    } catch (e) {
      String errorMessage = e.toString();
      bool isAuthError = _isAuthenticationError(errorMessage, null);
      _showErrorDialog('Error uploading media: $e', isAuthError: isAuthError);
    } finally {
      setState(() {
        _isUploading = false;
      });
    }
  }

  bool _isAuthenticationError(String message, int? statusCode) {
    String lowerMessage = message.toLowerCase();
    return lowerMessage.contains('invalid token') ||
           lowerMessage.contains('unauthorized') ||
           lowerMessage.contains('authentication failed') ||
           lowerMessage.contains('token expired') ||
           lowerMessage.contains('not authenticated') ||
           lowerMessage.contains('no authentication token') ||
           statusCode == 401;
  }

  void _showErrorDialog(String message, {bool isAuthError = false}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              if (isAuthError) {
                // Log out the user
                await AuthService.logout();
                // Navigate to login page
                if (context.mounted) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                    (route) => false,
                  );
                }
              }
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Success'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Media Upload'),
        backgroundColor: const Color(0xFF4A90E2),
        elevation: 1,
        shadowColor: Colors.black.withOpacity(0.1),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary.withOpacity(0.1),
                    Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.upload_file,
                    size: 48,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Upload Media',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose to upload an image or record a video',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Image Upload Section
            _buildMediaSection(
              title: 'Upload Image',
              icon: Icons.image,
              color: Colors.blue,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildActionButton(
                        title: 'Gallery',
                        icon: Icons.photo_library,
                        onPressed: _pickImage,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildActionButton(
                        title: 'Camera',
                        icon: Icons.camera_alt,
                        onPressed: _takePicture,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
                if (_selectedImagePath != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        File(_selectedImagePath!),
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            
            const SizedBox(height: 30),
            
            // Video Recording Section
            _buildMediaSection(
              title: 'Record Video',
              icon: Icons.videocam,
              color: Colors.red,
              children: [
                if (_cameraController != null && _cameraController!.value.isInitialized) ...[
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CameraPreview(_cameraController!),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildActionButton(
                          title: _isRecording ? 'Stop Recording' : 'Start Recording',
                          icon: _isRecording ? Icons.stop : Icons.play_arrow,
                          onPressed: _isRecording ? _stopVideoRecording : _startVideoRecording,
                          color: _isRecording ? Colors.red : Colors.green,
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.camera_alt, size: 48, color: Colors.grey),
                          SizedBox(height: 8),
                          Text('Camera initializing...'),
                        ],
                      ),
                    ),
                  ),
                ],
                if (_recordedVideoPath != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.videocam, size: 48, color: Colors.red),
                            SizedBox(height: 8),
                            Text('Video recorded successfully!'),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            
            const SizedBox(height: 30),
            
            // Upload Button
            ElevatedButton(
              onPressed: _isUploading ? null : _uploadMedia,
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
              ),
              child: _isUploading
                  ? const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        ),
                        SizedBox(width: 12),
                        Text('Uploading...'),
                      ],
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.cloud_upload),
                        SizedBox(width: 8),
                        Text('Upload Media', style: TextStyle(fontSize: 16)),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaSection({
    required String title,
    required IconData icon,
    required Color color,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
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
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String title,
    required IconData icon,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 8),
          Text(title),
        ],
      ),
    );
  }
}
