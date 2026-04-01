import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';

class AIDietCoach extends StatefulWidget {
  const AIDietCoach({super.key});

  @override
  AIDietCoachState createState() => AIDietCoachState();
}

class AIDietCoachState extends State<AIDietCoach> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;

  // Gemini Flash 2.5 API Key
  final String _geminiApiKey = "";
  final String _apiUrl = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent";

  // User profile for personalized recommendations
  String _userGoal = "weight loss";
  String _dietType = "balanced";
  int _userAge = 30;
  double _userWeight = 70.0;
  double _userHeight = 170.0;
  String _activityLevel = "moderate";

  // Show profile bottom sheet
  void _showProfileSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _buildProfileSheet(),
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
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Your Profile',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),

              // Goal Selection
              const Text('Fitness Goal', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildGoalChip('weight loss', Icons.trending_down),
                  _buildGoalChip('muscle gain', Icons.trending_up),
                  _buildGoalChip('maintain', Icons.balance),
                ],
              ),
              const SizedBox(height: 16),

              // Diet Type
              const Text('Diet Preference', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildDietChip('balanced', Icons.restaurant),
                  _buildDietChip('keto', Icons.local_pizza),
                  _buildDietChip('vegan', Icons.eco),
                  _buildDietChip('vegetarian', Icons.agriculture),
                ],
              ),
              const SizedBox(height: 16),

              // Age
              const Text('Age', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Slider(
                      value: _userAge.toDouble(),
                      min: 15,
                      max: 80,
                      divisions: 65,
                      activeColor: Colors.green,
                      inactiveColor: Colors.green.shade100,
                      onChanged: (value) {
                        setState(() => _userAge = value.round());
                      },
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: Text(
                      '$_userAge yrs',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Weight & Height
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Weight (kg)', style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Slider(
                                value: _userWeight,
                                min: 40,
                                max: 150,
                                divisions: 110,
                                activeColor: Colors.green,
                                inactiveColor: Colors.green.shade100,
                                onChanged: (value) {
                                  setState(() => _userWeight = value.roundToDouble());
                                },
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.green.shade50,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: Colors.green.shade200),
                              ),
                              child: Text(
                                '${_userWeight.round()} kg',
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Height (cm)', style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Slider(
                                value: _userHeight,
                                min: 140,
                                max: 220,
                                divisions: 80,
                                activeColor: Colors.green,
                                inactiveColor: Colors.green.shade100,
                                onChanged: (value) {
                                  setState(() => _userHeight = value.roundToDouble());
                                },
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.green.shade50,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: Colors.green.shade200),
                              ),
                              child: Text(
                                '${_userHeight.round()} cm',
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Activity Level
              const Text('Activity Level', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildActivityChip('sedentary', 'Little exercise'),
                  _buildActivityChip('light', '1-3 days/week'),
                  _buildActivityChip('moderate', '3-5 days/week'),
                  _buildActivityChip('active', '6-7 days/week'),
                  _buildActivityChip('extreme', 'Athlete'),
                ],
              ),
              const SizedBox(height: 20),

              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _showProfileUpdatedMessage();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Save Profile',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGoalChip(String goal, IconData icon) {
    return FilterChip(
      selected: _userGoal == goal,
      label: Text(goal.toUpperCase()),
      avatar: Icon(icon, size: 18),
      onSelected: (selected) {
        setState(() => _userGoal = goal);
      },
      selectedColor: Colors.green.shade100,
      checkmarkColor: Colors.green,
      backgroundColor: Colors.grey.shade50,
    );
  }

  Widget _buildDietChip(String diet, IconData icon) {
    return FilterChip(
      selected: _dietType == diet,
      label: Text(diet.toUpperCase()),
      avatar: Icon(icon, size: 18),
      onSelected: (selected) {
        setState(() => _dietType = diet);
      },
      selectedColor: Colors.green.shade100,
      checkmarkColor: Colors.green,
      backgroundColor: Colors.grey.shade50,
    );
  }

  Widget _buildActivityChip(String level, String label) {
    return FilterChip(
      selected: _activityLevel == level,
      label: Text(label),
      onSelected: (selected) {
        setState(() => _activityLevel = level);
      },
      selectedColor: Colors.green.shade100,
      checkmarkColor: Colors.green,
      backgroundColor: Colors.grey.shade50,
    );
  }

  void _showProfileUpdatedMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Profile updated for $_userGoal goal!'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _addWelcomeMessage();
  }

  void _addWelcomeMessage() {
    _messages.add(
      ChatMessage(
        text: "🥗 **Welcome to Your AI Diet Coach!**\n\n"
            "I'm your personalized nutrition assistant powered by **Gemini Flash 2.5**. I can help you with:\n\n"
            "📊 **Personalized Meal Plans** – Based on your goals\n"
            "🔢 **Calorie & Macro Suggestions** – Exact numbers for your body\n"
            "⚖️ **Weight Loss Diets** – Sustainable fat loss plans\n"
            "💪 **Muscle Gain Diets** – Optimal nutrition for growth\n"
            "🥑 **Meal Ideas** – Delicious and healthy recipes\n"
            "📝 **Grocery Lists** – What to buy for your goals\n\n"
            "**Tap the profile icon to set up your details for personalized recommendations!**",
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
      String aiResponse = await _getGeminiDietResponse(userMessage);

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

  Future<String> _getGeminiDietResponse(String message) async {
    // Calculate BMR and daily calories
    double bmr;
    if (_userGoal == "weight loss") {
      bmr = (10 * _userWeight) + (6.25 * _userHeight) - (5 * _userAge) + 5;
    } else {
      bmr = (10 * _userWeight) + (6.25 * _userHeight) - (5 * _userAge) - 161;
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

    int dailyCalories = (bmr * activityMultiplier).round();

    // Adjust for goals
    if (_userGoal == "weight loss") {
      dailyCalories = (dailyCalories * 0.8).round(); // 20% deficit
    } else if (_userGoal == "muscle gain") {
      dailyCalories = (dailyCalories * 1.1).round(); // 10% surplus
    }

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
                  'text': 'You are an expert **AI Diet Coach** specializing in nutrition. '
                      'User Profile:\n'
                      '- Goal: $_userGoal\n'
                      '- Diet Preference: $_dietType\n'
                      '- Age: $_userAge\n'
                      '- Weight: $_userWeight kg\n'
                      '- Height: $_userHeight cm\n'
                      '- Activity: $_activityLevel\n'
                      '- Recommended Calories: ~$dailyCalories kcal/day\n\n'
                      'Provide personalized nutrition advice based on this profile. '
                      'Include specific numbers, meal examples, and practical tips. '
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
      return "I can help with your nutrition question! Based on your profile, you need about **$dailyCalories calories/day** for $_userGoal. Could you be more specific about what you'd like to know?";
    } catch (e) {
      return "Based on your profile, you should aim for **$dailyCalories calories/day** for $_userGoal. What specific meal plan or nutrition advice do you need?";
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
                    colors: [Colors.green, Colors.lightGreen],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.restaurant_menu,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'AI Diet Coach',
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
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Personalized for $_userGoal',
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
            icon: const Icon(Icons.person_outline, color: Colors.green),
            onPressed: _showProfileSheet,
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.green),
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
          // Quick stats bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.green.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(Icons.local_fire_department, 'Goal', _userGoal),
                _buildStatItem(Icons.restaurant, 'Diet', _dietType),
                _buildStatItem(Icons.calculate, 'Calories', '~${_calculateCalories()}'),
              ],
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

          // Quick action chips
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.white,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildQuickChip('Meal Plan', Icons.menu_book, 'meal plan'),
                  const SizedBox(width: 8),
                  _buildQuickChip('Calorie Guide', Icons.calculate, 'calorie guide'),
                  const SizedBox(width: 8),
                  _buildQuickChip('High Protein', Icons.fitness_center, 'high protein meal'),
                  const SizedBox(width: 8),
                  _buildQuickChip('Low Carb', Icons.energy_savings_leaf, 'low carb meal'),
                  const SizedBox(width: 8),
                  _buildQuickChip('Recipes', Icons.kitchen, 'healthy recipe'),
                ],
              ),
            ),
          ),

          // Input area
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, -2),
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
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: 'Ask about meal plans, calories...',
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                      ),
                      style: const TextStyle(color: Colors.black87),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.green, Colors.lightGreen],
                    ),
                    shape: BoxShape.circle,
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

  Widget _buildStatItem(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.green, size: 16),
        const SizedBox(width: 4),
        Column(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey.shade600,
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _calculateCalories() {
    double bmr = (10 * _userWeight) + (6.25 * _userHeight) - (5 * _userAge) + 5;
    double multiplier = _activityLevel == 'sedentary' ? 1.2 :
    _activityLevel == 'light' ? 1.375 :
    _activityLevel == 'moderate' ? 1.55 :
    _activityLevel == 'active' ? 1.725 : 1.9;

    int calories = (bmr * multiplier).round();
    if (_userGoal == "weight loss") calories = (calories * 0.8).round();
    if (_userGoal == "muscle gain") calories = (calories * 1.1).round();

    return '$calories';
  }

  // FIXED: Added the missing query parameter to use in the onTap
  Widget _buildQuickChip(String label, IconData icon, String query) {
    return GestureDetector(
      onTap: () {
        _messageController.text = "Give me a $query for $_userGoal";
        _sendMessage();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.green.shade200),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.green, size: 16),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: Colors.green.shade700,
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Chat Message Widget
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
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green, Colors.lightGreen],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.restaurant_menu,
                color: Colors.white,
                size: 16,
              ),
            ),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isUser ? Colors.green : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 2),
                    blurRadius: 5,
                    color: Colors.black12,
                  ),
                ],
              ),
              child: isUser
                  ? Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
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
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                  listBullet: const TextStyle(color: Colors.green),
                ),
              ),
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green, Colors.lightGreen],
                ),
                shape: BoxShape.circle,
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

// Typing Indicator Widget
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
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green, Colors.lightGreen],
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.restaurant_menu,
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
                  blurRadius: 5,
                  color: Colors.black12,
                ),
              ],
            ),
            child: Row(
              children: [
                _buildDot(0),
                const SizedBox(width: 4),
                _buildDot(400),
                const SizedBox(width: 4),
                _buildDot(800),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(int delay) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.5),
        shape: BoxShape.circle,
      ),
    );
  }
}