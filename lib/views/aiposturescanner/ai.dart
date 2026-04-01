import 'package:flutter/material.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:image_picker/image_picker.dart';

class AIPostureScanner extends StatefulWidget {
  const AIPostureScanner({super.key});

  @override
  State<AIPostureScanner> createState() => _AIPostureScannerState();
}

class _AIPostureScannerState extends State<AIPostureScanner> {
  // Image selection
  File? _frontImage;
  File? _sideImage;
  File? _backImage;
  bool _isLoading = false;
  String _analysisResult = '';

  // Selected values using dropdowns only
  String _selectedGender = 'Male';
  String _selectedAgeRange = '25-30 years';
  String _selectedActivityLevel = 'Sedentary (office job)';
  String _selectedPainArea = 'None / No pain';

  // Dropdown options
  final List<String> _genders = ['Male', 'Female', 'Other'];

  final List<String> _ageRanges = [
    'Under 18 years',
    '18-24 years',
    '25-30 years',
    '31-35 years',
    '36-40 years',
    '41-45 years',
    '46-50 years',
    '51-55 years',
    '56-60 years',
    '60+ years',
  ];

  final List<String> _activityLevels = [
    'Sedentary (office job)',
    'Lightly active (stands occasionally)',
    'Moderately active (moves frequently)',
    'Very active (physical job)',
    'Athlete (intense training)',
  ];

  final List<String> _painAreas = [
    'None / No pain',
    'Lower back pain',
    'Upper back pain',
    'Neck pain',
    'Shoulder pain',
    'Hip pain',
    'Knee pain',
    'Multiple areas',
  ];

  // Gemini API Key
  final String _apiKey = 'A';

  Future<void> _pickImage(ImageSource source, {required String view}) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);

    if (image != null) {
      setState(() {
        switch (view) {
          case 'front':
            _frontImage = File(image.path);
            break;
          case 'side':
            _sideImage = File(image.path);
            break;
          case 'back':
            _backImage = File(image.path);
            break;
        }
        _analysisResult = '';
      });
    }
  }

  void _showImageSourceDialog({required String view}) {
    String viewName = view == 'front' ? 'Front' : view == 'side' ? 'Side' : 'Back';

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
                title: Text(
                  'Gallery - $viewName View',
                  style: const TextStyle(color: Colors.black87),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery, view: view);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Colors.blue),
                title: Text(
                  'Camera - $viewName View',
                  style: const TextStyle(color: Colors.black87),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera, view: view);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _analyzePosture() async {
    if (_frontImage == null && _sideImage == null && _backImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please upload at least one posture photo')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _analysisResult = '';
    });

    try {
      // Prepare the parts array for the request
      List<Map<String, dynamic>> parts = [];

      // Add the text prompt first
      String prompt = '''
You are a professional posture specialist and physical therapist. Analyze these posture images and data to provide a comprehensive posture assessment.

**PERSONAL PROFILE:**
- Gender: $_selectedGender
- Age Range: $_selectedAgeRange
- Activity Level: $_selectedActivityLevel
- Reported Pain Areas: $_selectedPainArea

**IMAGES PROVIDED:**
${_frontImage != null ? "- Front view: Yes" : "- Front view: No"}
${_sideImage != null ? "- Side view: Yes" : "- Side view: No"}
${_backImage != null ? "- Back view: Yes" : "- Back view: No"}

Provide a detailed posture analysis with the following sections:

## 📊 POSTURE SCORE (0-100)
Calculate an overall posture health score based on:
- Spinal alignment (40%)
- Shoulder position (20%)
- Pelvic tilt (20%)
- Head position (20%)

## 🔍 POSTURE DEVIATIONS ANALYSIS

### Front View Assessment
${_frontImage != null ? "Analyze front view images for:" : "No front view provided - skip front analysis"}
- Shoulder height symmetry
- Hip level alignment
- Head tilt
- Knee alignment
- Foot pronation/supination

### Side View Assessment
${_sideImage != null ? "Analyze side view images for:" : "No side view provided - skip side analysis"}
- Forward head posture
- Thoracic kyphosis (rounded shoulders)
- Lumbar lordosis (lower back curve)
- Pelvic tilt (anterior/posterior)
- Knee hyperextension

### Back View Assessment
${_backImage != null ? "Analyze back view images for:" : "No back view provided - skip back analysis"}
- Scoliosis indicators
- Shoulder blade symmetry
- Spinal curvature
- Muscle imbalances
- Hip alignment

## ⚠️ IDENTIFIED ISSUES

### Primary Postural Deviations
1. [Deviation name] - [Severity: Mild/Moderate/Severe]
2. [Deviation name] - [Severity: Mild/Moderate/Severe]
3. [Deviation name] - [Severity: Mild/Moderate/Severe]

### Secondary Issues
- [List 2-3 additional observations]

## 🎯 CORRECTIVE EXERCISES

### Daily Stretches (for tight muscles)
| Stretch | Duration | Frequency | Target Area |
|---------|----------|-----------|-------------|
| [Stretch name] | 30 sec | 2x daily | [Muscle group] |
| [Stretch name] | 30 sec | 2x daily | [Muscle group] |
| [Stretch name] | 30 sec | 2x daily | [Muscle group] |

### Strengthening Exercises (for weak muscles)
| Exercise | Sets x Reps | Frequency | Target Area |
|----------|-------------|-----------|-------------|
| [Exercise name] | 3x12 | Daily | [Muscle group] |
| [Exercise name] | 3x12 | Daily | [Muscle group] |
| [Exercise name] | 3x12 | Daily | [Muscle group] |

## 🧘 ERGONOMIC RECOMMENDATIONS

### Workplace Setup
- [Specific recommendation for desk setup]
- [Screen height adjustment]
- [Chair position]

### Daily Habits
- [Sleeping position advice]
- [Phone usage tips]
- [Standing posture cues]

## 📈 PROGRESS TRACKING

### 1-Week Goals
- [Achievable short-term goal]

### 1-Month Goals
- [Medium-term improvement target]

### 3-Month Goals
- [Long-term posture correction target]

## ⚕️ PAIN MANAGEMENT
${_selectedPainArea != 'None / No pain' ? '''
Based on reported $_selectedPainArea:
- [Specific pain relief recommendation]
- [Activity modification advice]
- [When to seek professional help]
''' : '''
- No specific pain reported, focus on prevention
- Maintain current awareness
- Regular posture checks recommended
'''}

---
*Note: This is an AI-based posture assessment. For persistent pain or severe deviations, consult a physical therapist or healthcare professional.*
''';

      // Add text prompt
      parts.add({"text": prompt});

      // Add front image if exists
      if (_frontImage != null) {
        List<int> frontImageBytes = await _frontImage!.readAsBytes();
        String base64FrontImage = base64Encode(frontImageBytes);
        parts.add({
          "inline_data": {
            "mime_type": "image/jpeg",
            "data": base64FrontImage,
          },
        });
      }

      // Add side image if exists
      if (_sideImage != null) {
        List<int> sideImageBytes = await _sideImage!.readAsBytes();
        String base64SideImage = base64Encode(sideImageBytes);
        parts.add({
          "inline_data": {
            "mime_type": "image/jpeg",
            "data": base64SideImage,
          },
        });
      }

      // Add back image if exists
      if (_backImage != null) {
        List<int> backImageBytes = await _backImage!.readAsBytes();
        String base64BackImage = base64Encode(backImageBytes);
        parts.add({
          "inline_data": {
            "mime_type": "image/jpeg",
            "data": base64BackImage,
          },
        });
      }

      // Create the request body with all parts
      var requestBody = {
        "contents": [
          {
            "parts": parts,
          },
        ],
        "generationConfig": {
          "temperature": 0.2,
          "topK": 40,
          "topP": 0.95,
          "maxOutputTokens": 4096,
        },
      };

      // Make the API call with all images included
      var response = await http
          .post(
        Uri.parse(
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$_apiKey',
        ),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      )
          .timeout(const Duration(seconds: 60));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        if (data['candidates'] != null && data['candidates'].isNotEmpty) {
          String resultText =
              data['candidates'][0]['content']['parts'][0]['text'] ??
                  'No analysis generated';

          setState(() {
            _analysisResult = resultText;
          });
        }
      } else {
        setState(() {
          _analysisResult = 'Analysis failed. Status: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _analysisResult =
        'Error: Unable to analyze. Please check your connection.';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
    required IconData icon,
    String? description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),
          if (description != null) ...[
            const SizedBox(height: 4),
            Text(
              description,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          ],
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: value,
                isExpanded: true,
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.purple.shade700,
                ),
                items: items.map((String item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Icon(icon, size: 18, color: Colors.purple.shade400),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item,
                              style: const TextStyle(
                                color: Colors.black87,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageUploadCard({
    required String title,
    required String subtitle,
    required File? imageFile,
    required VoidCallback onTap,
    required VoidCallback onRemove,
    required IconData icon,
    required Color color,
    required String view,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 140,
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: imageFile != null
                ? color.withValues(alpha: 0.5)
                : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: imageFile != null
            ? Stack(
          fit: StackFit.expand,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.file(imageFile, fit: BoxFit.cover),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        )
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 28, color: color),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                subtitle,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade600,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'AI Posture Scanner',
          style: TextStyle(
            color: Color.fromRGBO(0, 0, 0, 0.87),
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color.fromRGBO(0, 0, 0, 0.87)),
        centerTitle: false,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.shade200, height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Posture Info Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purple.shade50, Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.purple.shade100),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.purple.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.accessibility_new,
                      color: Colors.purple.shade700,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'AI Posture Analysis',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.purple.shade800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Upload photos from different angles to get a comprehensive posture assessment and corrective exercises.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.purple.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Image Upload Section - 3 views
            const Text(
              'Upload Posture Photos',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color.fromRGBO(0, 0, 0, 0.87),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'For best results, upload photos from all 3 angles',
              style: TextStyle(
                fontSize: 13,
                color: Color.fromRGBO(0, 0, 0, 0.54),
              ),
            ),
            const SizedBox(height: 16),

            // Front View
            _buildImageUploadCard(
              title: 'FRONT VIEW',
              subtitle: 'Face forward, arms relaxed',
              imageFile: _frontImage,
              onTap: () => _showImageSourceDialog(view: 'front'),
              onRemove: () => setState(() => _frontImage = null),
              icon: Icons.accessibility,
              color: Colors.blue,
              view: 'front',
            ),
            const SizedBox(height: 12),

            // Side View
            _buildImageUploadCard(
              title: 'SIDE VIEW',
              subtitle: 'Profile view, both sides',
              imageFile: _sideImage,
              onTap: () => _showImageSourceDialog(view: 'side'),
              onRemove: () => setState(() => _sideImage = null),
              icon: Icons.switch_access_shortcut,
              color: Colors.orange,
              view: 'side',
            ),
            const SizedBox(height: 12),

            // Back View
            _buildImageUploadCard(
              title: 'BACK VIEW',
              subtitle: 'Back to camera',
              imageFile: _backImage,
              onTap: () => _showImageSourceDialog(view: 'back'),
              onRemove: () => setState(() => _backImage = null),
              icon: Icons.assignment_ind,
              color: Colors.green,
              view: 'back',
            ),

            const SizedBox(height: 24),

            // Profile Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade100,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.person_outline, color: Colors.purple.shade700),
                      const SizedBox(width: 8),
                      const Text(
                        'Additional Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(0, 0, 0, 0.87),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Divider(),
                  const SizedBox(height: 8),

                  _buildDropdownField(
                    label: 'Gender',
                    value: _selectedGender,
                    items: _genders,
                    onChanged: (value) =>
                        setState(() => _selectedGender = value!),
                    icon: Icons.people,
                  ),

                  _buildDropdownField(
                    label: 'Age Range',
                    value: _selectedAgeRange,
                    items: _ageRanges,
                    onChanged: (value) =>
                        setState(() => _selectedAgeRange = value!),
                    icon: Icons.cake,
                  ),

                  _buildDropdownField(
                    label: 'Activity Level',
                    value: _selectedActivityLevel,
                    items: _activityLevels,
                    onChanged: (value) =>
                        setState(() => _selectedActivityLevel = value!),
                    icon: Icons.directions_walk,
                  ),

                  _buildDropdownField(
                    label: 'Pain Areas (if any)',
                    value: _selectedPainArea,
                    items: _painAreas,
                    onChanged: (value) =>
                        setState(() => _selectedPainArea = value!),
                    icon: Icons.medical_services,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Analyze Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _analyzePosture,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  elevation: 3,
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
                      'Analyzing Posture...',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                )
                    : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.analytics, size: 22),
                    SizedBox(width: 12),
                    Text(
                      'Analyze My Posture',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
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
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.purple,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Posture Analysis Results',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Color.fromRGBO(0, 0, 0, 0.87),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.purple.shade200),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.shade100.withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: MarkdownBody(
                  data: _analysisResult,
                  styleSheet: MarkdownStyleSheet(
                    p: const TextStyle(
                      fontSize: 15,
                      color: Color.fromRGBO(0, 0, 0, 0.87),
                      height: 1.6,
                    ),
                    h1: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                    h2: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                    ),
                    h3: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color.fromRGBO(0, 0, 0, 0.87),
                    ),
                    strong: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                    listBullet: const TextStyle(
                      fontSize: 16,
                      color: Colors.purple,
                    ),
                    tableBorder: TableBorder.all(color: Colors.grey.shade300),
                    tableHead: const TextStyle(fontWeight: FontWeight.bold),
                    blockquote: const TextStyle(
                      color: Color.fromRGBO(0, 0, 0, 0.6),
                      fontStyle: FontStyle.italic,
                    ),
                    blockquoteDecoration: BoxDecoration(
                      color: Colors.purple.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.purple.shade200),
                    ),
                    blockquotePadding: const EdgeInsets.all(16),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 30),

            // Disclaimer
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.purple.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.purple.shade700, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'AI-powered posture assessment. This is not a medical diagnosis. Consult a healthcare professional for persistent pain or concerns.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.purple.shade800,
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