import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  CameraController? _controller;
  Future<void>? _initializeControllerFuture;
  bool _isCameraInitialized = false;
  XFile? _capturedImage;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      final camera = cameras.first;
      _controller = CameraController(
        camera,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      _initializeControllerFuture = _controller!.initialize();
      await _initializeControllerFuture;

      setState(() => _isCameraInitialized = true);
    } catch (e) {
      debugPrint("Gagal inisialisasi kamera: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Tidak bisa akses kamera: $e")),
        );
      }
    }
  }

  Future<void> _takeSnapshot() async {
    if (!_isCameraInitialized || _controller == null) return;

    try {
      await _initializeControllerFuture;
      final image = await _controller!.takePicture();

      // simpan file ke direktori dokumen
      final dir = await getApplicationDocumentsDirectory();
      final newPath = path.join(
        dir.path,
        '${DateTime.now().millisecondsSinceEpoch}.jpg',
      );
      await image.saveTo(newPath);

      setState(() {
        _capturedImage = XFile(newPath);
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Foto tersimpan di: $newPath')),
        );
      }
    } catch (e) {
      debugPrint("Gagal mengambil snapshot: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal mengambil foto: $e")),
        );
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kamera Aktif')),
      body: Center(
        child: _isCameraInitialized
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: _controller!.value.aspectRatio,
                      child: CameraPreview(_controller!),
                    ),
                  ),
                  if (_capturedImage != null)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          const Text(
                            'Hasil Snapshot:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Image.file(File(_capturedImage!.path), height: 200),
                        ],
                      ),
                    ),
                ],
              )
            : const Text('Memuat kamera...'),
      ),
      floatingActionButton: _isCameraInitialized
          ? FloatingActionButton(
              onPressed: _takeSnapshot,
              tooltip: 'Ambil Snapshot',
              child: const Icon(Icons.camera_alt),
            )
          : null,
    );
  }
}
