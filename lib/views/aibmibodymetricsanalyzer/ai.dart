import 'package:flutter/material.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:image_picker/image_picker.dart';

class AIBMIAnalyzer extends StatefulWidget {
  const AIBMIAnalyzer({super.key});

  @override
  State<AIBMIAnalyzer> createState() => _AIBMIAnalyzerState();
}

class _AIBMIAnalyzerState extends State<AIBMIAnalyzer> {
  File? _selectedImage;
  bool _isLoading = false;
  String _analysisResult = '';

  // Input controllers
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _waistController = TextEditingController();

  // Selected values - FIXED: Match exactly with dropdown items
  String _selectedGender = 'Male';
  String _selectedActivityLevel = 'Moderately active (3-5 days/week)'; // FIXED: Full match
  String _selectedUnit = 'Metric (cm/kg)';

  // Dropdown options
  final List<String> _genders = ['Male', 'Female', 'Other'];
  final List<String> _activityLevels = [
    'Sedentary (little or no exercise)',
    'Lightly active (1-3 days/week)',
    'Moderately active (3-5 days/week)',
    'Very active (6-7 days/week)',
    'Extremely active (athlete)'
  ];
  final List<String> _units = ['Metric (cm/kg)', 'Imperial (ft/in/lbs)'];

  // Gemini API Key
  final String _apiKey = 'A';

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

  double? _calculateBMI() {
    double? height = double.tryParse(_heightController.text);
    double? weight = double.tryParse(_weightController.text);

    if (height == null || weight == null || height <= 0 || weight <= 0) {
      return null;
    }

    if (_selectedUnit == 'Metric (cm/kg)') {
      // Convert cm to meters
      double heightInMeters = height / 100;
      return weight / (heightInMeters * heightInMeters);
    } else {
      // Imperial: (weight in lbs * 703) / (height in inches^2)
      // Assuming height in feet.inches format (e.g., 5.8 for 5'8")
      int feet = height.floor();
      double inches = (height - feet) * 10;
      double totalInches = (feet * 12) + inches;
      return (weight * 703) / (totalInches * totalInches);
    }
  }

  String _getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal weight';
    if (bmi < 30) return 'Overweight';
    if (bmi < 35) return 'Obese Class I';
    if (bmi < 40) return 'Obese Class II';
    return 'Obese Class III';
  }

  Color _getBMIColor(double bmi) {
    if (bmi < 18.5) return Colors.blue;
    if (bmi < 25) return Colors.green;
    if (bmi < 30) return Colors.orange;
    return Colors.red;
  }

  Future<void> _analyzeMetrics() async {
    // Validate inputs
    if (_heightController.text.isEmpty || _weightController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter height and weight')),
      );
      return;
    }

    double? bmi = _calculateBMI();
    if (bmi == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid numbers')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _analysisResult = '';
    });

    try {
      String imageAnalysis = '';

      // If image is selected, analyze it too
      if (_selectedImage != null) {
        List<int> imageBytes = await _selectedImage!.readAsBytes();
        String base64Image = base64Encode(imageBytes);

        // First, get image analysis
        String imagePrompt = '''
        Analyze this person's body composition from the image. Focus on:
        - Estimated body fat percentage
        - Muscle development
        - Fat distribution pattern
        - Visual health indicators
        
        Keep it concise and professional.
        ''';

        var imageRequestBody = {
          "contents": [
            {
              "parts": [
                {"text": imagePrompt},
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
            "maxOutputTokens": 512,
          }
        };

        try {
          var imageResponse = await http.post(
            Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$_apiKey'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(imageRequestBody),
          ).timeout(const Duration(seconds: 30));

          if (imageResponse.statusCode == 200) {
            var imageData = jsonDecode(imageResponse.body);
            imageAnalysis = imageData['candidates'][0]['content']['parts'][0]['text'] ?? '';
          }
        } catch (e) {
          imageAnalysis = 'Image analysis unavailable';
        }
      }

      // Extract activity level for prompt
      String activityLevel = _selectedActivityLevel.split('(')[0].trim();

      // Comprehensive analysis prompt
      String prompt = '''
You are a health and fitness expert. Analyze this health data and provide a comprehensive assessment.

**PERSONAL DATA:**
- Gender: $_selectedGender
- Age: ${_ageController.text.isEmpty ? 'Not provided' : _ageController.text} years
- Height: ${_heightController.text} ${_selectedUnit == 'Metric (cm/kg)' ? 'cm' : 'ft/in'}
- Weight: ${_weightController.text} ${_selectedUnit == 'Metric (cm/kg)' ? 'kg' : 'lbs'}
- Waist: ${_waistController.text.isEmpty ? 'Not provided' : _waistController.text} ${_selectedUnit == 'Metric (cm/kg)' ? 'cm' : 'in'}
- Activity Level: $activityLevel

**CALCULATED METRICS:**
- BMI: ${bmi.toStringAsFixed(1)}
- BMI Category: ${_getBMICategory(bmi)}

${imageAnalysis.isNotEmpty ? "**VISUAL ASSESSMENT FROM IMAGE:**\n$imageAnalysis\n" : ""}

Provide a detailed analysis with the following sections:

## 📊 Health Score (0-100)
Calculate an overall health score based on:
- BMI appropriateness (30%)
- Age-adjusted factors (20%)
- Activity level (25%)
- Body composition indicators (25%)

## 📈 BMI Analysis
- Current BMI interpretation
- Ideal weight range for this height
- Health implications

## 🔥 Metabolic Assessment
- Estimated BMR (Basal Metabolic Rate)
- Daily calorie needs for current weight
- Calories for weight goals (maintain/lose/gain)

## ⚕️ Health Risk Assessment
- Waist-to-height ratio analysis (if waist provided)
- Disease risk factors
- Areas of concern

## 🎯 Personalized Recommendations
**Dietary Adjustments:**
- 3 specific nutrition recommendations

**Exercise Plan:**
- 3 tailored exercise suggestions

**Lifestyle Modifications:**
- 2 actionable lifestyle changes

## 📅 30-Day Action Plan
Brief step-by-step plan for the next month

---
*Format with clear markdown. Be encouraging and realistic. Include specific numbers where possible.*
''';

      var requestBody = {
        "contents": [
          {
            "parts": [
              {"text": prompt}
            ]
          }
        ],
        "generationConfig": {
          "temperature": 0.3,
          "topK": 40,
          "topP": 0.95,
          "maxOutputTokens": 2048,
        }
      };

      var response = await http.post(
        Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$_apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        if (data['candidates'] != null && data['candidates'].isNotEmpty) {
          String resultText = data['candidates'][0]['content']['parts'][0]['text'] ??
              'No analysis generated';

          setState(() {
            _analysisResult = resultText;
          });
        }
      } else {
        setState(() {
          _analysisResult = 'Analysis failed. Please try again.';
        });
      }
    } catch (e) {
      setState(() {
        _analysisResult = 'Error: Unable to analyze. Please check your connection.';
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

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    String? hint,
    TextInputType? keyboardType,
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
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: TextField(
              controller: controller,
              keyboardType: keyboardType ?? TextInputType.number,
              style: const TextStyle(color: Colors.black87),
              decoration: InputDecoration(
                hintText: hint ?? 'Enter $label',
                hintStyle: TextStyle(color: Colors.grey.shade500),
                prefixIcon: Icon(icon, color: Colors.blue, size: 20),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
    required IconData icon,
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
              color: Colors.grey.shade700,
            ),
          ),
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
                icon: Icon(Icons.arrow_drop_down, color: Colors.blue),
                items: items.map((String item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Icon(icon, size: 18, color: Colors.blue.shade300),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item,
                              style: const TextStyle(color: Colors.black87),
                              overflow: TextOverflow.ellipsis,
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

  @override
  Widget build(BuildContext context) {
    double? bmi = _calculateBMI();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'AI BMI & Health Analyzer',
          style: TextStyle(
            color: Color.fromRGBO(0, 0, 0, 0.87),
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color.fromRGBO(0, 0, 0, 0.87)),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Live BMI Display
            if (bmi != null) ...[
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      _getBMIColor(bmi).withValues(alpha: 0.1),
                      Colors.white,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _getBMIColor(bmi).withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Your BMI',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color.fromRGBO(0, 0, 0, 0.54),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            bmi.toStringAsFixed(1),
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: _getBMIColor(bmi),
                            ),
                          ),
                          Text(
                            _getBMICategory(bmi),
                            style: TextStyle(
                              fontSize: 16,
                              color: _getBMIColor(bmi),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: _getBMIColor(bmi).withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        bmi < 18.5 ? Icons.arrow_downward :
                        bmi < 25 ? Icons.check_circle :
                        bmi < 30 ? Icons.warning :
                        Icons.dangerous,
                        color: _getBMIColor(bmi),
                        size: 30,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Input Form
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  _buildDropdownField(
                    label: 'Unit System',
                    value: _selectedUnit,
                    items: _units,
                    onChanged: (value) {
                      setState(() {
                        _selectedUnit = value!;
                        _heightController.clear();
                        _weightController.clear();
                        _waistController.clear();
                      });
                    },
                    icon: Icons.settings,
                  ),

                  _buildDropdownField(
                    label: 'Gender',
                    value: _selectedGender,
                    items: _genders,
                    onChanged: (value) => setState(() => _selectedGender = value!),
                    icon: Icons.person,
                  ),

                  _buildInputField(
                    label: 'Age (years)',
                    controller: _ageController,
                    icon: Icons.cake,
                    hint: 'Optional',
                  ),

                  _buildInputField(
                    label: 'Height',
                    controller: _heightController,
                    icon: Icons.height,
                    hint: _selectedUnit == 'Metric (cm/kg)' ? 'Enter height in cm' : 'Enter height (e.g., 5.8 for 5\'8")',
                  ),

                  _buildInputField(
                    label: 'Weight',
                    controller: _weightController,
                    icon: Icons.monitor_weight,
                    hint: _selectedUnit == 'Metric (cm/kg)' ? 'Enter weight in kg' : 'Enter weight in lbs',
                  ),

                  _buildInputField(
                    label: 'Waist Circumference',
                    controller: _waistController,
                    icon: Icons.straighten,
                    hint: 'Optional - for better accuracy',
                  ),

                  _buildDropdownField(
                    label: 'Activity Level',
                    value: _selectedActivityLevel,
                    items: _activityLevels,
                    onChanged: (value) => setState(() => _selectedActivityLevel = value!),
                    icon: Icons.fitness_center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Image Selection Area
            GestureDetector(
              onTap: _showImageSourceDialog,
              child: Container(
                width: double.infinity,
                height: 120,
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
                    ? SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                      Icon(
                        Icons.add_a_photo,
                        size: 30,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Add photo for visual analysis (optional)',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 16,
                        ),
                      ),
                                        ],
                                      ),
                    )
                    : Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.file(
                        _selectedImage!,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedImage = null;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Analyze Button
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _analyzeMetrics,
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
                      'Analyzing Health Metrics...',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                )
                    : const Text(
                  'Get Health Analysis',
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
                      'Your Health Analysis',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color.fromRGBO(0, 0, 0, 0.87),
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
                    p: const TextStyle(fontSize: 16, color: Color.fromRGBO(0, 0, 0, 0.87), height: 1.5),
                    h1: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color.fromRGBO(0, 0, 0, 1)),
                    h2: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.blue),
                    h3: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color.fromRGBO(0, 0, 0, 0.87)),
                    strong: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
                    listBullet: const TextStyle(fontSize: 16, color: Colors.blue),
                    blockquote: const TextStyle(color: Color.fromRGBO(0, 0, 0, 0.54), fontStyle: FontStyle.italic),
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
                      'This is an AI-generated health assessment. Always consult healthcare professionals for medical advice.',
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
    _heightController.dispose();
    _weightController.dispose();
    _ageController.dispose();
    _waistController.dispose();
    super.dispose();
  }
}