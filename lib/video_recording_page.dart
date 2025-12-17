import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:camera/camera.dart';
import 'dart:async';

class VideoRecordingPage extends StatefulWidget {
  const VideoRecordingPage({super.key});

  @override
  State<VideoRecordingPage> createState() => _VideoRecordingPageState();
}

class _VideoRecordingPageState extends State<VideoRecordingPage> {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isRecording = false;
  bool _isInitialized = false;
  String? _recordedVideoPath;
  DateTime? _recordingStartTime;
  Timer? _countdownTimer;
  int _remainingSeconds = 30;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras!.isNotEmpty) {
        _cameraController = CameraController(
          _cameras![0],
          ResolutionPreset.medium, // Use medium instead of high to reduce load
          enableAudio: true,
          imageFormatGroup: ImageFormatGroup.jpeg,
        );
        
        // Add timeout to camera initialization
        await _cameraController!.initialize().timeout(
          const Duration(seconds: 10),
          onTimeout: () {
            throw Exception('Camera initialization timeout');
          },
        );
        
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      print('Error initializing camera: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to initialize camera: ${e.toString()}'),
            backgroundColor: Colors.red,
            action: SnackBarAction(
              label: 'Retry',
              textColor: Colors.white,
              onPressed: _initializeCamera,
            ),
          ),
        );
      }
    }
  }

  Future<void> _reinitializeCamera() async {
    try {
      // Dispose current controller
      await _cameraController?.dispose();
      _cameraController = null;
      
      setState(() {
        _isInitialized = false;
        _isRecording = false;
        _recordedVideoPath = null;
        _recordingStartTime = null;
      });
      
      // Reinitialize
      await _initializeCamera();
    } catch (e) {
      print('Error reinitializing camera: $e');
    }
  }

  @override
  void dispose() {
    // Cancel countdown timer
    _countdownTimer?.cancel();
    
    // Stop recording if still recording (fire and forget)
    if (_isRecording && _cameraController != null) {
      try {
        _cameraController!.stopVideoRecording().timeout(
          const Duration(seconds: 5),
        ).ignore();
      } catch (e) {
        print('Error stopping recording during dispose: $e');
      }
    }
    
    // Dispose camera controller
    _cameraController?.dispose();
    super.dispose();
  }

  Future<void> _startRecording() async {
    if (!_cameraController!.value.isInitialized) return;

    try {
      // Add timeout to prevent hanging
      await _cameraController!.startVideoRecording().timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Camera recording start timeout');
        },
      );
      setState(() {
        _isRecording = true;
        _recordingStartTime = DateTime.now();
        _remainingSeconds = 30;
      });
      
      // Start countdown timer
      _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          _remainingSeconds--;
        });
        
        // Auto-stop after 30 seconds
        if (_remainingSeconds <= 0) {
          timer.cancel();
          _stopRecording();
        }
      });
    } catch (e) {
      print('Error starting video recording: $e');
      // Show error to user
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to start recording: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _stopRecording() async {
    if (!_isRecording) return;

    // Cancel countdown timer
    _countdownTimer?.cancel();

    // Check minimum recording duration
    if (_recordingStartTime != null) {
      final duration = DateTime.now().difference(_recordingStartTime!);
      if (duration.inSeconds < 2) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Please record for at least 2 seconds'),
              backgroundColor: Colors.orange,
            ),
          );
        }
        return;
      }
    }

    try {
      // Add timeout and better error handling
      final XFile video = await _cameraController!.stopVideoRecording().timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          throw Exception('Camera recording stop timeout');
        },
      );
      
      setState(() {
        _isRecording = false;
        _recordedVideoPath = video.path;
        _recordingStartTime = null;
        _remainingSeconds = 30;
      });
      
      print('Video recorded successfully: ${video.path}');
    } catch (e) {
      print('Error stopping video recording: $e');
      
      // Reset recording state even if there's an error
      setState(() {
        _isRecording = false;
        _recordingStartTime = null;
        _remainingSeconds = 30;
      });
      
      // Show error to user
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to stop recording: ${e.toString()}'),
            backgroundColor: Colors.red,
            action: SnackBarAction(
              label: 'Retry',
              textColor: Colors.white,
              onPressed: () {
                // Try to reinitialize camera
                _reinitializeCamera();
              },
            ),
          ),
        );
      }
    }
  }

  void _retakeVideo() {
    setState(() {
      _recordedVideoPath = null;
    });
  }

  void _confirmVideo() {
    Navigator.pop(context, _recordedVideoPath);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.black.withOpacity(0.1),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF2C3E50)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Record Video',
          style: TextStyle(color: Color(0xFF2C3E50)),
        ),
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: _isInitialized
          ? _recordedVideoPath != null
              ? _buildVideoPreview()
              : _buildCameraView()
          : const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
    );
  }

  Widget _buildCameraView() {
    return Stack(
      children: [
        // Camera Preview
        Positioned.fill(
          child: CameraPreview(_cameraController!),
        ),
        
        // Recording Indicator (Top Left)
        if (_isRecording)
          Positioned(
            top: 60,
            left: 20,
            child: Row(
              children: [
                Icon(
                  Icons.radio_button_checked,
                  color: Colors.red,
                  size: 24,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Recording...',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        
        // Countdown Timer (Top Right)
        if (_isRecording)
          Positioned(
            top: 60,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: _remainingSeconds <= 3 
                    ? Colors.red.withOpacity(0.9)
                    : Colors.black.withOpacity(0.7),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '$_remainingSeconds',
                style: TextStyle(
                  color: _remainingSeconds <= 3 ? Colors.white : Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        
        // Bottom Controls
        Positioned(
          bottom: 80,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Record/Stop Button
              GestureDetector(
                onTap: _isRecording ? _stopRecording : _startRecording,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _isRecording ? Colors.red : Colors.white,
                    border: Border.all(
                      color: Colors.white,
                      width: 4,
                    ),
                  ),
                  child: Icon(
                    _isRecording ? Icons.stop : Icons.videocam,
                    color: _isRecording ? Colors.white : Colors.red,
                    size: 40,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVideoPreview() {
    return Container(
      color: Colors.black,
      child: Column(
        children: [
          // Video Preview Area
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF2C3E50),
                        Color(0xFF34495E),
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.videocam_outlined,
                          size: 80,
                          color: Colors.white,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Video Recorded',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Ready to upload',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          // Action Buttons
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 40),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _retakeVideo,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[600],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.refresh, size: 20),
                        SizedBox(width: 8),
                        Text('Retake', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _confirmVideo,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE74C3C),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check, size: 20),
                        SizedBox(width: 8),
                        Text('Use Video', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
