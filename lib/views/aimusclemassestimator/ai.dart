import 'package:flutter/material.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:image_picker/image_picker.dart';

class AIMuscleEstimator extends StatefulWidget {
  const AIMuscleEstimator({super.key});

  @override
  State<AIMuscleEstimator> createState() => _AIMuscleEstimatorState();
}

class _AIMuscleEstimatorState extends State<AIMuscleEstimator> {
  // Image selection
  File? _currentImage;
  File? _previousImage;
  bool _isLoading = false;
  String _analysisResult = '';

  // Selected values using dropdowns only
  String _selectedGender = 'Male';
  String _selectedHeightRange = '170-175 cm (5\'7" - 5\'9")';
  String _selectedWeightRange = '70-75 kg (154-165 lbs)';
  String _selectedAgeRange = '25-30 years';
  String _selectedFitnessLevel = 'Intermediate (6-12 months training)';
  String _selectedTimeframe = '3 months';

  // Dropdown options
  final List<String> _genders = ['Male', 'Female', 'Other'];

  final List<String> _heightRanges = [
    '150-155 cm (4\'11" - 5\'1")',
    '155-160 cm (5\'1" - 5\'3")',
    '160-165 cm (5\'3" - 5\'5")',
    '165-170 cm (5\'5" - 5\'7")',
    '170-175 cm (5\'7" - 5\'9")',
    '175-180 cm (5\'9" - 5\'11")',
    '180-185 cm (5\'11" - 6\'1")',
    '185-190 cm (6\'1" - 6\'3")',
    '190-195 cm (6\'3" - 6\'5")',
    '195+ cm (6\'5"+)',
  ];

  final List<String> _weightRanges = [
    '50-55 kg (110-121 lbs)',
    '55-60 kg (121-132 lbs)',
    '60-65 kg (132-143 lbs)',
    '65-70 kg (143-154 lbs)',
    '70-75 kg (154-165 lbs)',
    '75-80 kg (165-176 lbs)',
    '80-85 kg (176-187 lbs)',
    '85-90 kg (187-198 lbs)',
    '90-95 kg (198-209 lbs)',
    '95-100 kg (209-220 lbs)',
    '100+ kg (220+ lbs)',
  ];

  final List<String> _ageRanges = [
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

  final List<String> _fitnessLevels = [
    'Beginner (0-6 months training)',
    'Intermediate (6-12 months training)',
    'Advanced (1-3 years training)',
    'Expert (3+ years training)',
    'Athlete (competitive)',
  ];

  final List<String> _timeframes = [
    '1 month',
    '3 months',
    '6 months',
    '1 year',
    '2 years',
  ];

  // Gemini API Key
  final String _apiKey = '';

  Future<void> _pickImage(ImageSource source, {bool isCurrent = true}) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);

    if (image != null) {
      setState(() {
        if (isCurrent) {
          _currentImage = File(image.path);
        } else {
          _previousImage = File(image.path);
        }
        _analysisResult = '';
      });
    }
  }

  void _showImageSourceDialog({required bool isCurrent}) {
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
                title: const Text(
                  'Gallery',
                  style: TextStyle(color: Colors.black87),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery, isCurrent: isCurrent);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Colors.blue),
                title: const Text(
                  'Camera',
                  style: TextStyle(color: Colors.black87),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera, isCurrent: isCurrent);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _estimateMuscleMass() async {
    if (_currentImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please upload a current photo')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _analysisResult = '';
    });

    try {
      // Convert current image to base64
      List<int> currentImageBytes = await _currentImage!.readAsBytes();
      String base64CurrentImage = base64Encode(currentImageBytes);

      // Extract values for prompt
      String fitnessLevel = _selectedFitnessLevel.split('(')[0].trim();
      String timeframe = _selectedTimeframe;

      // Prepare the parts array for the request
      List<Map<String, dynamic>> parts = [];

      // Add the text prompt first
      String prompt = '''
You are a professional fitness trainer and muscle development specialist. Analyze these images and data to provide a comprehensive muscle mass estimation.

**PERSONAL PROFILE:**
- Gender: $_selectedGender
- Age Range: $_selectedAgeRange
- Height Range: $_selectedHeightRange
- Weight Range: $_selectedWeightRange
- Fitness Level: $fitnessLevel
- Analysis Timeframe: $timeframe

**IMAGES PROVIDED:**
- Current photo: Yes
${_previousImage != null ? "- Previous (before) photo: Yes" : "- Previous (before) photo: No"}

Provide a detailed muscle mass estimation with the following sections:

## 💪 CURRENT MUSCLE ASSESSMENT

### Lean Mass Estimation
- **Estimated Lean Muscle Mass**: [X]% of body weight
- **Skeletal Muscle Mass**: [X] kg / [X] lbs
- **Muscle-to-Fat Ratio**: [X]:1

### Muscle Group Breakdown
| Muscle Group | Development (1-10) | Priority |
|--------------|-------------------|----------|
| Chest | [X/10] | [High/Med/Low] |
| Back | [X/10] | [High/Med/Low] |
| Shoulders | [X/10] | [High/Med/Low] |
| Arms (Biceps/Triceps) | [X/10] | [High/Med/Low] |
| Legs (Quads/Hams) | [X/10] | [High/Med/Low] |
| Core | [X/10] | [High/Med/Low] |

### Symmetry Score: [X]/10
- Assessment of muscle balance and proportion

## 📈 GROWTH TRACKING

${_previousImage != null ? '''
### Progress Analysis
- **Estimated Muscle Gained**: [X] kg / [X] lbs
- **Time Period**: $_selectedTimeframe
- **Growth Rate**: [X] kg per month
- **Comparison to Average**: [Above/Below/At] expected progress

### Visual Changes Detected
- [List 3-5 visible changes between images]
''' : '''
### Baseline Established
- First assessment recorded
- Track progress by adding a "before" photo next time
- Recommended to take progress photos every $_selectedTimeframe
'''}

## 🎯 MUSCLE POTENTIAL

### Natural Potential Estimate
- **Current Development**: [X]% of natural potential
- **Estimated Maximum Lean Mass**: [X] kg / [X] lbs
- **Years to Peak**: [X] years at current rate

### Projected Growth
- **Next $_selectedTimeframe**: +[X] kg muscle
- **6 Months**: +[X] kg muscle
- **1 Year**: +[X] kg muscle
- **2 Years**: +[X] kg muscle

## 📊 GENETIC INSIGHTS

- **Body Type**: [Ectomorph/Mesomorph/Endomorph/Combination]
- **Muscle Insertion Points**: [Favorable/Average/Challenging]
- **Recovery Capacity**: [High/Medium/Low]
- **Strength Potential**: [High/Medium/Low]

## 🔥 OPTIMIZATION STRATEGY

### Training Recommendations
Based on your muscle breakdown, focus on:
1. [Primary focus area] - [specific exercise]
2. [Secondary focus area] - [specific exercise]
3. [Maintenance area] - [specific exercise]

### Weekly Split Recommendation
- [Day 1: Body part]
- [Day 2: Body part]
- [Day 3: Body part]
- [Day 4: Body part]
- [Day 5: Body part]

### Nutrition for Muscle Growth
- **Daily Protein**: [X]g ([X]g per kg body weight)
- **Daily Calories**: [X] calories (maintenance + [X] surplus)
- **Key Nutrients**: [List 3 key nutrients]

## 📅 MILESTONE TRACKER

### Next 30 Days
- [Specific goal 1]
- [Specific goal 2]

### 90-Day Goals
- [Specific goal 1]
- [Specific goal 2]

### 6-Month Target
- [Primary achievement goal]

---
*Note: This is an AI-based estimate. Actual results vary based on genetics, consistency, nutrition, and training quality.*
''';

      // Add text prompt
      parts.add({"text": prompt});

      // Add current image
      parts.add({
        "inline_data": {
          "mime_type": "image/jpeg",
          "data": base64CurrentImage,
        },
      });

      // Add previous image if exists
      if (_previousImage != null) {
        List<int> previousImageBytes = await _previousImage!.readAsBytes();
        String base64PreviousImage = base64Encode(previousImageBytes);

        parts.add({
          "inline_data": {
            "mime_type": "image/jpeg",
            "data": base64PreviousImage,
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
          "temperature": 0.3,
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
          .timeout(const Duration(seconds: 60)); // Increased timeout for multiple images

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
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 15,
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
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade300),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade200,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: value,
                isExpanded: true,
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.blue.shade700,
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
                          Icon(icon, size: 18, color: Colors.blue.shade400),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item,
                              style: const TextStyle(
                                color: Colors.black87,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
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
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 160,
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: imageFile != null
                  ? color.withValues(alpha: 0.5)
                  : Colors.grey.shade300,
              width: 2,
            ),
            boxShadow: [
              if (imageFile != null)
                BoxShadow(
                  color: color.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
            ],
          ),
          child: imageFile != null
              ? Stack(
            fit: StackFit.expand,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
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
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 32, color: color),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey.shade600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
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
          'AI Muscle Mass Estimator',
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
            // Muscle Info Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green.shade50, Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.green.shade100),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.fitness_center,
                      color: Colors.green.shade700,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Muscle Mass Estimation',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.green.shade800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Upload photos to estimate lean muscle mass, track growth, and get personalized training recommendations.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Image Upload Section
            Row(
              children: [
                _buildImageUploadCard(
                  title: 'CURRENT',
                  subtitle: 'Upload current photo',
                  imageFile: _currentImage,
                  onTap: () => _showImageSourceDialog(isCurrent: true),
                  onRemove: () => setState(() => _currentImage = null),
                  icon: Icons.camera_alt,
                  color: Colors.blue,
                ),
                const SizedBox(width: 12),
                _buildImageUploadCard(
                  title: 'BEFORE',
                  subtitle: 'Upload previous photo (optional)',
                  imageFile: _previousImage,
                  onTap: () => _showImageSourceDialog(isCurrent: false),
                  onRemove: () => setState(() => _previousImage = null),
                  icon: Icons.history,
                  color: Colors.orange,
                ),
              ],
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
                      Icon(Icons.person_outline, color: Colors.blue.shade700),
                      const SizedBox(width: 8),
                      const Text(
                        'Your Profile',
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
                    description: 'Select your age group',
                  ),

                  _buildDropdownField(
                    label: 'Height Range',
                    value: _selectedHeightRange,
                    items: _heightRanges,
                    onChanged: (value) =>
                        setState(() => _selectedHeightRange = value!),
                    icon: Icons.height,
                  ),

                  _buildDropdownField(
                    label: 'Weight Range',
                    value: _selectedWeightRange,
                    items: _weightRanges,
                    onChanged: (value) =>
                        setState(() => _selectedWeightRange = value!),
                    icon: Icons.monitor_weight,
                  ),

                  _buildDropdownField(
                    label: 'Fitness Level',
                    value: _selectedFitnessLevel,
                    items: _fitnessLevels,
                    onChanged: (value) =>
                        setState(() => _selectedFitnessLevel = value!),
                    icon: Icons.trending_up,
                  ),

                  _buildDropdownField(
                    label: 'Analysis Timeframe',
                    value: _selectedTimeframe,
                    items: _timeframes,
                    onChanged: (value) =>
                        setState(() => _selectedTimeframe = value!),
                    icon: Icons.timeline,
                    description: 'For growth tracking and projections',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Estimate Button
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _estimateMuscleMass,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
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
                      'Estimating Muscle Mass...',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                )
                    : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.fitness_center, size: 24),
                    SizedBox(width: 12),
                    Text(
                      'Estimate Muscle Mass',
                      style: TextStyle(
                        fontSize: 18,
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
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Muscle Analysis Results',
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
                  border: Border.all(color: Colors.green.shade200),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.shade100.withValues(alpha: 0.3),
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
                      color: Colors.green,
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
                      color: Colors.green,
                    ),
                    listBullet: const TextStyle(
                      fontSize: 16,
                      color: Colors.green,
                    ),
                    tableBorder: TableBorder.all(color: Colors.grey.shade300),
                    tableHead: const TextStyle(fontWeight: FontWeight.bold),
                    blockquote: const TextStyle(
                      color: Color.fromRGBO(0, 0, 0, 0.6),
                      fontStyle: FontStyle.italic,
                    ),
                    blockquoteDecoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green.shade200),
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
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.insights, color: Colors.green.shade700, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'AI-powered muscle estimation. Results are estimates based on visual analysis. Track consistently for best results.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.green.shade800,
                        height: 1.4,
                        fontWeight: FontWeight.w500,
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