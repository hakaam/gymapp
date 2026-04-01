import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';

class AIFatLossSpecialist extends StatefulWidget {
  const AIFatLossSpecialist({super.key});

  @override
  AIFatLossSpecialistState createState() => AIFatLossSpecialistState();
}

class AIFatLossSpecialistState extends State<AIFatLossSpecialist> with SingleTickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;

  // Animation controller for progress indicators
  late AnimationController _animationController;

  // Gemini Flash 2.5 API Key
  final String _geminiApiKey = "";
  final String _apiUrl = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent";

  // User profile for fat loss recommendations
  final String _userGoal = "lose fat";
  double _currentWeight = 75.0;
  double _targetWeight = 65.0;
  double _height = 170.0;
  int _userAge = 30;
  String _gender = "female";
  String _activityLevel = "moderate";
  String _dietPreference = "balanced";
  String _timeline = "moderate"; // slow, moderate, aggressive
  final List<String> _problemAreas = [];

  // Fat loss metrics
  double get _bmi => _currentWeight / ((_height/100) * (_height/100));
  String get _bmiCategory {
    if (_bmi < 18.5) return "Underweight";
    if (_bmi < 25) return "Healthy";
    if (_bmi < 30) return "Overweight";
    return "Obese";
  }

  int get _dailyCalorieTarget {
    // Mifflin-St Jeor Equation
    double bmr;
    if (_gender == "male") {
      bmr = (10 * _currentWeight) + (6.25 * _height) - (5 * _userAge) + 5;
    } else {
      bmr = (10 * _currentWeight) + (6.25 * _height) - (5 * _userAge) - 161;
    }

    double activityMultiplier;
    switch (_activityLevel) {
      case 'sedentary': activityMultiplier = 1.2; break;
      case 'light': activityMultiplier = 1.375; break;
      case 'moderate': activityMultiplier = 1.55; break;
      case 'active': activityMultiplier = 1.725; break;
      case 'extreme': activityMultiplier = 1.9; break;
      default: activityMultiplier = 1.55;
    }

    int tdee = (bmr * activityMultiplier).round();

    // Apply deficit based on timeline
    switch (_timeline) {
      case 'slow': return (tdee * 0.85).round(); // 15% deficit
      case 'moderate': return (tdee * 0.8).round(); // 20% deficit
      case 'aggressive': return (tdee * 0.75).round(); // 25% deficit
      default: return (tdee * 0.8).round();
    }
  }

  int get _weeklyLossRate {
    switch (_timeline) {
      case 'slow': return 300; // 0.3 kg per week
      case 'moderate': return 500; // 0.5 kg per week
      case 'aggressive': return 800; // 0.8 kg per week
      default: return 500;
    }
  }

  int get _weeksToGoal {
    double totalLoss = _currentWeight - _targetWeight;
    return ((totalLoss * 1000) / _weeklyLossRate).ceil();
  }

  // Show fat loss profile sheet
  void _showProfileSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.9,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: _buildProfileSheet(),
      ),
    );
  }

  Widget _buildProfileSheet() {
    return StatefulBuilder(
      builder: (context, setState) {
        return Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.orange.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Header with progress indicator
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.orange, Colors.deepOrange],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.whatshot,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Fat Loss Profile',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Personalized for your journey',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Weight progress card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.orange.shade50, Colors.deepOrange.shade50],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.orange.shade200),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildWeightColumn('Current', _currentWeight, Icons.person),
                        const Icon(Icons.arrow_forward, color: Colors.orange),
                        _buildWeightColumn('Target', _targetWeight, Icons.flag),
                      ],
                    ),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: (_currentWeight - _targetWeight) / _currentWeight,
                      backgroundColor: Colors.orange.shade100,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'To lose: ${(_currentWeight - _targetWeight).toStringAsFixed(1)} kg',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          'Est. $_weeksToGoal weeks',
                          style: const TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // BMI Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _bmiCategory == "Healthy"
                            ? Colors.green.shade100
                            : _bmiCategory == "Overweight"
                            ? Colors.orange.shade100
                            : Colors.red.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        _bmi.toStringAsFixed(1),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: _bmiCategory == "Healthy"
                              ? Colors.green.shade700
                              : _bmiCategory == "Overweight"
                              ? Colors.orange.shade700
                              : Colors.red.shade700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'BMI',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          Text(
                            _bmiCategory,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '$_dailyCalorieTarget kcal',
                        style: TextStyle(
                          color: Colors.orange.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Scrollable form fields
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Basic Info
                      const Text('Basic Information', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                      const SizedBox(height: 12),

                      // Gender
                      const Text('Gender', style: TextStyle(fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: _buildGenderCard('male', Icons.male, 'Male'),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildGenderCard('female', Icons.female, 'Female'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Age
                      const Text('Age', style: TextStyle(fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Slider(
                              value: _userAge.toDouble(),
                              min: 15,
                              max: 80,
                              divisions: 65,
                              activeColor: Colors.orange,
                              inactiveColor: Colors.orange.shade100,
                              onChanged: (value) {
                                setState(() => _userAge = value.round());
                              },
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade50,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.orange.shade200),
                            ),
                            child: Text(
                              '$_userAge yrs',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Height
                      const Text('Height (cm)', style: TextStyle(fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Slider(
                              value: _height,
                              min: 140,
                              max: 220,
                              divisions: 80,
                              activeColor: Colors.orange,
                              inactiveColor: Colors.orange.shade100,
                              onChanged: (value) {
                                setState(() => _height = value.roundToDouble());
                              },
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade50,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.orange.shade200),
                            ),
                            child: Text(
                              '${_height.round()} cm',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Weight
                      const Text('Current Weight (kg)', style: TextStyle(fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Slider(
                              value: _currentWeight,
                              min: 40,
                              max: 150,
                              divisions: 110,
                              activeColor: Colors.orange,
                              inactiveColor: Colors.orange.shade100,
                              onChanged: (value) {
                                setState(() => _currentWeight = value.roundToDouble());
                              },
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade50,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.orange.shade200),
                            ),
                            child: Text(
                              '${_currentWeight.round()} kg',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Target Weight
                      const Text('Target Weight (kg)', style: TextStyle(fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Slider(
                              value: _targetWeight,
                              min: 40,
                              max: _currentWeight,
                              divisions: 110,
                              activeColor: Colors.orange,
                              inactiveColor: Colors.orange.shade100,
                              onChanged: (value) {
                                setState(() => _targetWeight = value.roundToDouble());
                              },
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade50,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.orange.shade200),
                            ),
                            child: Text(
                              '${_targetWeight.round()} kg',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Activity Level
                      const Text('Activity Level', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildActivityChip('sedentary', '🪑 Sedentary'),
                          _buildActivityChip('light', '🚶 Light'),
                          _buildActivityChip('moderate', '🏃 Moderate'),
                          _buildActivityChip('active', '🏋️ Active'),
                          _buildActivityChip('extreme', '⚡ Extreme'),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Timeline
                      const Text('Weight Loss Pace', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTimelineCard('slow', '🐢 Slow', '0.3 kg/week'),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildTimelineCard('moderate', '⚡ Moderate', '0.5 kg/week'),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildTimelineCard('aggressive', '🔥 Fast', '0.8 kg/week'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Diet Preference
                      const Text('Diet Preference', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        children: [
                          _buildDietChip('balanced', '⚖️ Balanced'),
                          _buildDietChip('lowcarb', '🥑 Low Carb'),
                          _buildDietChip('keto', '🥓 Keto'),
                          _buildDietChip('intermittent', '⏰ Intermittent Fasting'),
                          _buildDietChip('vegan', '🌱 Vegan'),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Problem Areas
                      const Text('Target Problem Areas', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        children: [
                          _buildAreaChip('belly', '🍔 Belly'),
                          _buildAreaChip('thighs', '🦵 Thighs'),
                          _buildAreaChip('arms', '💪 Arms'),
                          _buildAreaChip('back', '🔙 Back'),
                          _buildAreaChip('hips', '🍑 Hips'),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),

              // Save Button
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _showProfileUpdatedMessage();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Save Profile',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGenderCard(String gender, IconData icon, String label) {
    bool isSelected = _gender == gender;
    return GestureDetector(
      onTap: () {
        setState(() => _gender = gender);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange.shade50 : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? Colors.orange : Colors.grey),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? Colors.orange : Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeightColumn(String label, double value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.orange, size: 20),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        Text(
          '${value.toStringAsFixed(1)} kg',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildActivityChip(String level, String label) {
    return FilterChip(
      selected: _activityLevel == level,
      label: Text(label),
      onSelected: (selected) {
        setState(() => _activityLevel = level);
      },
      selectedColor: Colors.orange.shade100,
      checkmarkColor: Colors.orange,
      backgroundColor: Colors.grey.shade50,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
    );
  }

  Widget _buildTimelineCard(String timeline, String label, String rate) {
    bool isSelected = _timeline == timeline;
    return GestureDetector(
      onTap: () {
        setState(() => _timeline = timeline);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange.shade50 : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.orange : Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              rate,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDietChip(String diet, String label) {
    return FilterChip(
      selected: _dietPreference == diet,
      label: Text(label),
      onSelected: (selected) {
        setState(() => _dietPreference = diet);
      },
      selectedColor: Colors.orange.shade100,
      checkmarkColor: Colors.orange,
      backgroundColor: Colors.grey.shade50,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
    );
  }

  Widget _buildAreaChip(String area, String label) {
    bool isSelected = _problemAreas.contains(area);
    return FilterChip(
      selected: isSelected,
      label: Text(label),
      onSelected: (selected) {
        setState(() {
          if (selected) {
            _problemAreas.add(area);
          } else {
            _problemAreas.remove(area);
          }
        });
      },
      selectedColor: Colors.orange.shade100,
      checkmarkColor: Colors.orange,
      backgroundColor: Colors.grey.shade50,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
    );
  }

  void _showProfileUpdatedMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('🔥 Fat loss profile updated! Target: $_weeklyLossRate g/week'),
        backgroundColor: Colors.orange,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
    _addWelcomeMessage();
  }

  void _addWelcomeMessage() {
    _messages.add(
      ChatMessage(
        text: "🔥 **Welcome to Your AI Fat Loss Specialist!**\n\n"
            "I'm your dedicated fat loss expert powered by **Gemini Flash 2.5**. I'll help you:\n\n"
            "📉 **Create Sustainable Deficit** – Smart calorie reduction\n"
            "🥗 **Meal Plans for Fat Loss** – Delicious & satisfying\n"
            "🏋️ **Fat Burning Workouts** – Maximize calorie burn\n"
            "📊 **Track Progress** – Weekly targets and adjustments\n"
            "🍽️ **Meal Timing Strategies** – Optimize metabolism\n"
            "💪 **Preserve Muscle While Losing Fat** – Get lean, not skinny\n"
            "🔥 **Break Through Plateaus** – When weight loss stalls\n\n"
            "**Tap the profile icon to set your goals for personalized fat loss plans!**",
        isUser: false,
      ),
    );
  }

  Future<void> _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;

    setState(() {
      _messages.add(
        ChatMessage(
          text: _messageController.text,
          isUser: true,
        ),
      );
      _isLoading = true;
    });

    String userMessage = _messageController.text;
    _messageController.clear();
    _scrollToBottom();

    try {
      String aiResponse = await _getGeminiFatLossResponse(userMessage);

      setState(() {
        _messages.add(
          ChatMessage(
            text: aiResponse,
            isUser: false,
          ),
        );
        _isLoading = false;
      });
      _scrollToBottom();
    } catch (e) {
      setState(() {
        _messages.add(
          ChatMessage(
            text: "⚠️ **Connection Issue**\n\nPlease check your connection and try again.",
            isUser: false,
          ),
        );
        _isLoading = false;
      });
    }
  }

  Future<String> _getGeminiFatLossResponse(String message) async {
    String problemAreasText = _problemAreas.isEmpty ? 'None specified' : _problemAreas.join(', ');

    try {
      final response = await http.post(
        Uri.parse('$_apiUrl?key=$_geminiApiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'role': 'user',
              'parts': [
                {
                  'text': 'You are an expert **AI Fat Loss Specialist** with deep knowledge in nutrition, exercise science, and metabolism. '
                      'User Profile:\n'
                      '- Goal: $_userGoal\n'
                      '- Current Weight: $_currentWeight kg\n'
                      '- Target Weight: $_targetWeight kg\n'
                      '- Height: $_height cm\n'
                      '- BMI: ${_bmi.toStringAsFixed(1)} ($_bmiCategory)\n'
                      '- Gender: $_gender\n'
                      '- Age: $_userAge\n'
                      '- Activity Level: $_activityLevel\n'
                      '- Diet Preference: $_dietPreference\n'
                      '- Timeline: $_timeline\n'
                      '- Daily Calorie Target: $_dailyCalorieTarget kcal\n'
                      '- Weekly Loss Rate: $_weeklyLossRate g/week\n'
                      '- Weeks to Goal: $_weeksToGoal weeks\n'
                      '- Problem Areas: $problemAreasText\n\n'
                      'Provide science-based fat loss advice that is:\n'
                      '1. Sustainable and healthy\n'
                      '2. Preserves muscle mass\n'
                      '3. Includes specific meal examples\n'
                      '4. Suggests effective workouts\n'
                      '5. Addresses the specific problem areas if mentioned\n'
                      '6. Includes tips to boost metabolism\n'
                      '7. Helps avoid plateaus\n\n'
                      'Use markdown formatting with **bold** for emphasis.\n\n'
                      'User Query: $message'
                }
              ]
            }
          ],
          'generationConfig': {
            'temperature': 0.7,
            'maxOutputTokens': 1000,
          },
        }),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        if (data['candidates'] != null && data['candidates'].isNotEmpty) {
          return data['candidates'][0]['content']['parts'][0]['text'];
        }
      }
      return "I can help with your fat loss journey! Based on your profile, your daily calorie target is **$_dailyCalorieTarget kcal** with a weekly loss of **${_weeklyLossRate}g**. What specific aspect would you like help with?";
    } catch (e) {
      return "Based on your profile, aim for **$_dailyCalorieTarget kcal/day** to lose about **${_weeklyLossRate}g per week**. You'll reach your goal in approximately **$_weeksToGoal weeks**. How can I help you further?";
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.orange, Colors.deepOrange],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.whatshot,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Fat Loss Specialist',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${_weeklyLossRate}g/week target',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.person_outline, color: Colors.orange),
                if (_problemAreas.isNotEmpty)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: _showProfileSheet,
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.orange),
            onPressed: () {
              setState(() {
                _messages.clear();
                _addWelcomeMessage();
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Enhanced stats bar with animation
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.orange.shade50,
                      Colors.orange.shade100.withValues(alpha: 0.5 + (_animationController.value * 0.3)),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildEnhancedStat(Icons.scale, 'Current', '${_currentWeight.round()} kg', Colors.blue),
                    _buildEnhancedStat(Icons.flag, 'Target', '${_targetWeight.round()} kg', Colors.green),
                    _buildEnhancedStat(Icons.local_fire_department, 'Daily', '$_dailyCalorieTarget kcal', Colors.orange),
                    _buildEnhancedStat(Icons.timer, 'ETA', '$_weeksToGoal weeks', Colors.purple),
                  ],
                ),
              );
            },
          ),

          // Progress bar
          SizedBox(
            height: 4,
            child: LinearProgressIndicator(
              value: (_currentWeight - _targetWeight) / _currentWeight,
              backgroundColor: Colors.orange.shade100,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.orange),
            ),
          ),

          // Chat messages
          Expanded(
            child: Container(
              color: Colors.grey.shade50,
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length + (_isLoading ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == _messages.length && _isLoading) {
                    return const _TypingIndicator();
                  }
                  return _messages[index];
                },
              ),
            ),
          ),

          // Quick action chips with enhanced UI
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.white,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildEnhancedChip('Meal Plan', Icons.restaurant, 'fat loss meal plan', Colors.green),
                  const SizedBox(width: 8),
                  _buildEnhancedChip('Workout', Icons.fitness_center, 'fat burning workout', Colors.orange),
                  const SizedBox(width: 8),
                  _buildEnhancedChip('Cardio', Icons.directions_run, 'cardio for fat loss', Colors.red),
                  const SizedBox(width: 8),
                  _buildEnhancedChip('Breakfast', Icons.free_breakfast, 'fat loss breakfast', Colors.amber),
                  const SizedBox(width: 8),
                  _buildEnhancedChip('Snacks', Icons.cookie, 'healthy snacks', Colors.brown),
                  const SizedBox(width: 8),
                  _buildEnhancedChip('Plateau', Icons.trending_flat, 'break plateau', Colors.purple),
                ],
              ),
            ),
          ),

          // Input area with enhanced design
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, -4),
                  blurRadius: 10,
                  color: Colors.black12,
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.orange.shade200),
                    ),
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: 'Ask about fat loss...',
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                        prefixIcon: const Icon(Icons.whatshot, color: Colors.orange, size: 20),
                      ),
                      style: const TextStyle(color: Colors.black87),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.orange, Colors.deepOrange],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withValues(alpha: 0.3),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.send,
                      color: Colors.white,
                      size: 22,
                    ),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedStat(IconData icon, String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 9,
                  color: Colors.grey.shade600,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedChip(String label, IconData icon, String query, Color color) {
    return GestureDetector(
      onTap: () {
        _messageController.text = "Give me a $query plan for fat loss";
        _sendMessage();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              color.withValues(alpha: 0.1),
              color.withValues(alpha: 0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: color.withValues(alpha: 0.3)),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Chat Message Widget with enhanced UI
class ChatMessage extends StatelessWidget {
  final String text;
  final bool isUser;

  const ChatMessage({
    super.key,
    required this.text,
    required this.isUser,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.orange, Colors.deepOrange],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.3),
                    blurRadius: 4,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: const Icon(
                Icons.whatshot,
                color: Colors.white,
                size: 16,
              ),
            ),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isUser ? Colors.orange : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 2),
                    blurRadius: 8,
                    color: (isUser ? Colors.orange : Colors.black).withValues(alpha: 0.1),
                  ),
                ],
              ),
              child: isUser
                  ? Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              )
                  : MarkdownBody(
                data: text,
                styleSheet: MarkdownStyleSheet(
                  p: const TextStyle(
                    color: Colors.black87,
                    fontSize: 14,
                    height: 1.5,
                  ),
                  strong: const TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  listBullet: const TextStyle(color: Colors.orange),
                  h1: const TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                  h2: const TextStyle(
                    color: Colors.deepOrange,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.orange, Colors.deepOrange],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.3),
                    blurRadius: 4,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: const Icon(
                Icons.person,
                color: Colors.white,
                size: 16,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// Typing Indicator Widget with animation
class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.orange, Colors.deepOrange],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withValues(alpha: 0.3),
                  blurRadius: 4,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: const Icon(
              Icons.whatshot,
              color: Colors.white,
              size: 16,
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, 2),
                  blurRadius: 8,
                  color: Colors.black12,
                ),
              ],
            ),
            child: Row(
              children: [
                _buildAnimatedDot(0),
                const SizedBox(width: 4),
                _buildAnimatedDot(400),
                const SizedBox(width: 4),
                _buildAnimatedDot(800),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedDot(int delay) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.3, end: 1.0),
      duration: Duration(milliseconds: 800),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: Colors.orange.withValues(alpha: value),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}