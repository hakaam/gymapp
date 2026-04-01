import 'package:flutter/material.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:image_picker/image_picker.dart';

class AIBodyFatScanner extends StatefulWidget {
  const AIBodyFatScanner({super.key});

  @override
  State<AIBodyFatScanner> createState() => _AIBodyFatScannerState();
}

class _AIBodyFatScannerState extends State<AIBodyFatScanner> {
  File? _selectedImage;
  bool _isLoading = false;
  String _analysisResult = '';

  // Gemini API Key (directly included as per requirement)
  final String _apiKey = '';

  Future<void> _pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);

    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
        _analysisResult = '';
      });
    }
  }

  Future<void> _analyzeBodyFat() async {
    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an image first')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _analysisResult = '';
    });

    try {
      // Compress image if needed
      List<int> imageBytes = await _selectedImage!.readAsBytes();
      String base64Image = base64Encode(imageBytes);

      // Enhanced prompt
      String prompt = '''
You are a board-certified fitness physician and body composition specialist. 
Analyze this image and provide a comprehensive body composition assessment.

**REQUIRED OUTPUT FORMAT:**

## 📊 Body Fat Analysis
- **Estimated Range**: [X-Y]%
- **Confidence**: [Low/Medium/High]
- **Category**: [Athletic/Fit/Average/Above Average]

## 📍 Fat Distribution
- **Pattern**: [Android/Gynoid/Even]
- **Primary Areas**: [List specific areas]
- **Subcutaneous Level**: [Low/Medium/High]

## 💪 Muscle Assessment
- **Definition Score**: [1-10]
- **Visible Muscles**: [List visible groups]
- **Symmetry**: [Good/Moderate/Needs Work]

## 🏃 Body Type
- **Classification**: [Type]
- **Characteristics**: [Brief description]

## 🎯 Action Plan
**Fitness Focus:**
- [Specific recommendation 1]
- [Specific recommendation 2]

**Nutrition Focus:**
- [Specific recommendation 1]
- [Specific recommendation 2]

---
*Note: This is an AI-based estimate. Consult a fitness professional for accurate assessment.*
''';

      var requestBody = {
        "contents": [
          {
            "parts": [
              {"text": prompt},
              {
                "inline_data": {
                  "mime_type": "image/jpeg",
                  "data": base64Image
                }
              }
            ]
          }
        ],
        "generationConfig": {
          "temperature": 0.2,
          "topK": 40,
          "topP": 0.95,
          "maxOutputTokens": 2048,
        }
      };

      // Try with different models if one fails
      List<String> modelsToTry = [
        'gemini-1.5-flash',
        'gemini-1.5-pro',
        'gemini-1.0-pro'
      ];

      http.Response? response;
      String? usedModel;

      for (String model in modelsToTry) {
        try {
          response = await http.post(
            Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$_apiKey'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(requestBody),
          ).timeout(const Duration(seconds: 30));

          if (response.statusCode == 200) {
            usedModel = model;
            break;
          }
        } catch (e) {
          continue; // Try next model
        }
      }

      if (response != null && response.statusCode == 200) {
        var data = jsonDecode(response.body);

        if (data['candidates'] != null && data['candidates'].isNotEmpty) {
          String resultText = data['candidates'][0]['content']['parts'][0]['text'] ??
              'No analysis generated';

          // Add model info to response
          resultText += '\n\n---\n*Analyzed using: $usedModel*';

          setState(() {
            _analysisResult = resultText;
          });
        }
      } else {
        setState(() {
          _analysisResult = 'Analysis failed. Please try again with a clearer image.';
        });
      }
    } catch (e) {
      setState(() {
        _analysisResult = 'Error: Unable to analyze image. Please check your connection.';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library, color: Colors.blue),
                title: const Text('Gallery', style: TextStyle(color: Colors.black87)),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Colors.blue),
                title: const Text('Camera', style: TextStyle(color: Colors.black87)),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'AI Body Fat Scanner',
          style: TextStyle(
            color: Color.fromRGBO(0, 0, 0, 0.87), // Alpha value 0.87 instead of withOpacity
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color.fromRGBO(0, 0, 0, 0.87)), // Alpha value 0.87
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade50, Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.blue.shade100),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.info_outline,
                      color: Colors.blue.shade700,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'How it works',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue.shade800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Upload a photo for AI-powered body composition analysis. Results are estimates only.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.blue.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Image Selection Area
            GestureDetector(
              onTap: _showImageSourceDialog,
              child: Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.grey.shade300,
                    width: 2,
                  ),
                  image: _selectedImage != null
                      ? DecorationImage(
                    image: FileImage(_selectedImage!),
                    fit: BoxFit.cover,
                  )
                      : null,
                ),
                child: _selectedImage == null
                    ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_a_photo,
                      size: 50,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Tap to select an image',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 16,
                      ),
                    ),
                  ],
                )
                    : null,
              ),
            ),

            const SizedBox(height: 20),

            // Analyze Button
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _analyzeBodyFat,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                ),
                child: _isLoading
                    ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Analyzing...',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                )
                    : const Text(
                  'Analyze Body Composition',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Results Section
            if (_analysisResult.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Analysis Results',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color.fromRGBO(0, 0, 0, 0.87), // Alpha value 0.87
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade300),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: MarkdownBody(
                  data: _analysisResult,
                  styleSheet: MarkdownStyleSheet(
                    p: const TextStyle(fontSize: 16, color: Color.fromRGBO(0, 0, 0, 0.87), height: 1.5), // Alpha value 0.87
                    h1: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color.fromRGBO(0, 0, 0, 1)), // Alpha value 1
                    h2: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color.fromRGBO(0, 0, 0, 0.87)), // Alpha value 0.87
                    h3: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.blue),
                    strong: const TextStyle(fontWeight: FontWeight.bold, color: Color.fromRGBO(0, 0, 0, 1)), // Alpha value 1
                    listBullet: const TextStyle(fontSize: 16, color: Colors.blue),
                    blockquote: const TextStyle(color: Color.fromRGBO(0, 0, 0, 0.54), fontStyle: FontStyle.italic), // Alpha value 0.54
                    blockquoteDecoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    blockquotePadding: const EdgeInsets.all(12),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 30),

            // Disclaimer
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning_amber, color: Colors.amber.shade800, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'This is an AI-based estimate and should not replace professional medical advice.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.amber.shade800,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}