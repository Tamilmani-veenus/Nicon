
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
class CaptureUploadScreen extends StatefulWidget {
  const CaptureUploadScreen({super.key});

  @override
  State<CaptureUploadScreen> createState() =>
      _CaptureUploadScreenState();
}

class _CaptureUploadScreenState extends State<CaptureUploadScreen> {
  final TextEditingController nameController =
  TextEditingController();

  final ImagePicker picker = ImagePicker();

  File? capturedImage;
  bool isLoading = false;

  // Capture Image
  Future<void> captureImage() async {
    final XFile? image = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (image != null) {
      setState(() {
        capturedImage = File(image.path);
      });
    }
  }

  // API Call
  Future<void> uploadData() async {
    if (nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter name")),
      );
      return;
    }

    if (capturedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Capture an image")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      // FormData formData = FormData.fromMap({
      //   "personId": nameController.text.trim(),
      //   "name": nameController.text.trim(),
      //   "image": await MultipartFile.fromFile(
      //     capturedImage!.path,
      //     filename: capturedImage!.path.split('/').last,
      //   ),
      // });
      //
      // final response = await Dio().post(
      //   "http://192.168.0.250:8080/test/api/FaceTest/register",
      //   data: formData,
      //   options: Options(
      //     contentType: "multipart/form-data",
      //   ),
      // );
      FormData formData = FormData.fromMap({
        "image": await MultipartFile.fromFile(
          capturedImage!.path,
          filename: capturedImage!.path.split('/').last,
        ),
        "includeAllScores": false,
      });

      final response = await Dio().post(
        "http://192.168.0.250:8080/test/api/FaceTest/match",
        data: formData,
        options: Options(
          contentType: "multipart/form-data",
        ),
      );

      debugPrint("Response: ${response.data}");

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Uploaded successfully")),
      );
    } on DioException catch (e) {
      debugPrint("========== API ERROR ==========");
      debugPrint("Status Code: ${e.response?.statusCode}");
      debugPrint("Response Data: ${e.response?.data}");
      debugPrint("Response Headers: ${e.response?.headers}");
      debugPrint("Request URL: ${e.requestOptions.uri}");
      debugPrint("Request Method: ${e.requestOptions.method}");
      debugPrint("Request Data: ${e.requestOptions.data}");
      debugPrint("Error Message: ${e.message}");
      debugPrint("===============================");

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Upload failed: ${e.response?.data ?? e.message}",
          ),
        ),
      );

    } catch (e, stackTrace) {
      debugPrint("Upload Error: $e");
      debugPrint("Stack Trace: $stackTrace");
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Capture Image"),
        backgroundColor: const Color(0xFF4A3AFF),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Name",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 8),

            TextFormField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "Enter name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Capture Image",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 10),

            InkWell(
              onTap: captureImage,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                height: 220,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                ),
                child: capturedImage != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    capturedImage!,
                    fit: BoxFit.cover,
                  ),
                )
                    : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.camera_alt_outlined,
                      size: 45,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(height: 8),
                    const Text("Tap to capture image"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: captureImage,
                icon: const Icon(Icons.camera_alt),
                label: const Text("Capture Image"),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: isLoading ? null : uploadData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A3AFF),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: isLoading
                    ? const SizedBox(
                  height: 22,
                  width: 22,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                    : const Text(
                  "Submit",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
