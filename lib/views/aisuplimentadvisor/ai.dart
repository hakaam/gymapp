import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';

class AISupplementAdvisor extends StatefulWidget {
  const AISupplementAdvisor({super.key});

  @override
  AISupplementAdvisorState createState() => AISupplementAdvisorState();
}

class AISupplementAdvisorState extends State<AISupplementAdvisor> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;

  // Gemini Flash 2.5 API Key
  final String _geminiApiKey = "";
  final String _apiUrl = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent";

  // User profile for supplement recommendations
  String _userGoal = "muscle building";
  int _userAge = 30;
  String _gender = "male";
  String _experienceLevel = "intermediate";
  List<String> _allergies = [];
  String _budget = "moderate";

  // Supplement categories
  final Map<String, List<Map<String, String>>> _supplementDatabase = {
    'Protein': [
      {'name': 'Whey Protein', 'benefit': 'Fast-absorbing, post-workout', 'price': '💲💲'},
      {'name': 'Casein Protein', 'benefit': 'Slow-absorbing, before bed', 'price': '💲💲'},
      {'name': 'Plant Protein', 'benefit': 'Vegan-friendly, digestible', 'price': '💲💲💲'},
      {'name': 'Egg Protein', 'benefit': 'Dairy-free, complete protein', 'price': '💲💲'},
    ],
    'Pre-Workout': [
      {'name': 'Caffeine', 'benefit': 'Energy, focus', 'price': '💲'},
      {'name': 'Beta-Alanine', 'benefit': 'Endurance, reduce fatigue', 'price': '💲'},
      {'name': 'Citrulline Malate', 'benefit': 'Pump, blood flow', 'price': '💲💲'},
      {'name': 'Creatine', 'benefit': 'Strength, power', 'price': '💲'},
    ],
    'Recovery': [
      {'name': 'BCAAs', 'benefit': 'Muscle recovery, reduce soreness', 'price': '💲💲'},
      {'name': 'Glutamine', 'benefit': 'Immune support, recovery', 'price': '💲'},
      {'name': 'ZMA', 'benefit': 'Sleep, testosterone', 'price': '💲💲'},
      {'name': 'Magnesium', 'benefit': 'Muscle relaxation, sleep', 'price': '💲'},
    ],
    'Vitamins': [
      {'name': 'Vitamin D3', 'benefit': 'Bone health, immune', 'price': '💲'},
      {'name': 'Omega-3 Fish Oil', 'benefit': 'Joint health, inflammation', 'price': '💲💲'},
      {'name': 'Multivitamin', 'benefit': 'Overall health baseline', 'price': '💲'},
      {'name': 'Vitamin B12', 'benefit': 'Energy, metabolism', 'price': '💲'},
    ],
    'Fat Loss': [
      {'name': 'L-Carnitine', 'benefit': 'Fat metabolism', 'price': '💲💲'},
      {'name': 'Green Tea Extract', 'benefit': 'Antioxidant, metabolism', 'price': '💲'},
      {'name': 'CLA', 'benefit': 'Body composition', 'price': '💲💲'},
      {'name': 'Garcinia Cambogia', 'benefit': 'Appetite control', 'price': '💲'},
    ],
    'Joint Health': [
      {'name': 'Glucosamine', 'benefit': 'Joint repair, cartilage', 'price': '💲💲'},
      {'name': 'Chondroitin', 'benefit': 'Joint cushioning', 'price': '💲💲'},
      {'name': 'Collagen', 'benefit': 'Skin, joints, bones', 'price': '💲💲'},
      {'name': 'MSM', 'benefit': 'Inflammation, recovery', 'price': '💲'},
    ],
  };

  // Show supplement advisor profile sheet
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
                'Supplement Profile',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),

              // Goal Selection
              const Text('Primary Goal', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildGoalChip('muscle building', Icons.fitness_center),
                  _buildGoalChip('strength', Icons.bolt),
                  _buildGoalChip('endurance', Icons.directions_run),
                  _buildGoalChip('fat loss', Icons.whatshot),
                  _buildGoalChip('general health', Icons.healing),
                ],
              ),
              const SizedBox(height: 16),

              // Gender
              const Text('Gender', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildGenderChip('male', Icons.male),
                  _buildGenderChip('female', Icons.female),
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
                      activeColor: Colors.purple,
                      inactiveColor: Colors.purple.shade100,
                      onChanged: (value) {
                        setState(() => _userAge = value.round());
                      },
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.purple.shade50,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.purple.shade200),
                    ),
                    child: Text(
                      '$_userAge yrs',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Experience Level
              const Text('Training Experience', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildExperienceChip('beginner', '0-1 years'),
                  _buildExperienceChip('intermediate', '1-3 years'),
                  _buildExperienceChip('advanced', '3+ years'),
                ],
              ),
              const SizedBox(height: 16),

              // Budget
              const Text('Budget', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildBudgetChip('low', '💲 Basic'),
                  _buildBudgetChip('moderate', '💲💲 Standard'),
                  _buildBudgetChip('premium', '💲💲💲 Premium'),
                ],
              ),
              const SizedBox(height: 16),

              // Allergies (simplified)
              const Text('Allergies/Sensitivities', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildAllergyChip('none', 'No allergies'),
                  _buildAllergyChip('dairy', 'Dairy'),
                  _buildAllergyChip('gluten', 'Gluten'),
                  _buildAllergyChip('soy', 'Soy'),
                  _buildAllergyChip('shellfish', 'Shellfish'),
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
                    backgroundColor: Colors.purple,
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
      selectedColor: Colors.purple.shade100,
      checkmarkColor: Colors.purple,
      backgroundColor: Colors.grey.shade50,
    );
  }

  Widget _buildGenderChip(String gender, IconData icon) {
    return FilterChip(
      selected: _gender == gender,
      label: Text(gender.toUpperCase()),
      avatar: Icon(icon, size: 18),
      onSelected: (selected) {
        setState(() => _gender = gender);
      },
      selectedColor: Colors.purple.shade100,
      checkmarkColor: Colors.purple,
      backgroundColor: Colors.grey.shade50,
    );
  }

  Widget _buildExperienceChip(String level, String label) {
    return FilterChip(
      selected: _experienceLevel == level,
      label: Text(label),
      onSelected: (selected) {
        setState(() => _experienceLevel = level);
      },
      selectedColor: Colors.purple.shade100,
      checkmarkColor: Colors.purple,
      backgroundColor: Colors.grey.shade50,
    );
  }

  Widget _buildBudgetChip(String budget, String label) {
    return FilterChip(
      selected: _budget == budget,
      label: Text(label),
      onSelected: (selected) {
        setState(() => _budget = budget);
      },
      selectedColor: Colors.purple.shade100,
      checkmarkColor: Colors.purple,
      backgroundColor: Colors.grey.shade50,
    );
  }

  Widget _buildAllergyChip(String allergy, String label) {
    bool isSelected = _allergies.contains(allergy);
    return FilterChip(
      selected: isSelected,
      label: Text(label),
      onSelected: (selected) {
        setState(() {
          if (allergy == 'none') {
            _allergies = ['none'];
          } else {
            _allergies.remove('none');
            if (selected) {
              _allergies.add(allergy);
            } else {
              _allergies.remove(allergy);
            }
          }
        });
      },
      selectedColor: Colors.purple.shade100,
      checkmarkColor: Colors.purple,
      backgroundColor: Colors.grey.shade50,
    );
  }

  void _showProfileUpdatedMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Supplement profile updated for $_userGoal!'),
        backgroundColor: Colors.purple,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  // Show supplement database
  void _showSupplementDatabase() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _buildSupplementDatabase(),
    );
  }

  Widget _buildSupplementDatabase() {
    return Container(
      padding: const EdgeInsets.all(20),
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
            'Supplement Guide',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tap any supplement to learn more',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),

          Expanded(
            child: ListView(
              children: _supplementDatabase.entries.map((entry) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        entry.key,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                    ),
                    ...entry.value.map((supplement) {
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.purple.shade50,
                            child: Text(
                              supplement['name']![0],
                              style: const TextStyle(
                                color: Colors.purple,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(
                            supplement['name']!,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(supplement['benefit']!),
                          trailing: Text(
                            supplement['price']!,
                            style: const TextStyle(fontSize: 16),
                          ),
                          onTap: () {
                            Navigator.pop(context);
                            _messageController.text = "Tell me about ${supplement['name']}";
                            _sendMessage();
                          },
                        ),
                      );
                    }),
                    const SizedBox(height: 8),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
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
        text: "💊 **Welcome to Your AI Supplement Advisor!**\n\n"
            "I'm your personal supplement expert powered by **Gemini Flash 2.5**. I can help you with:\n\n"
            "🔬 **Personalized Supplement Stacks** – Based on your goals\n"
            "📊 **Dosage Recommendations** – Safe and effective amounts\n"
            "⏰ **Timing Guide** – When to take each supplement\n"
            "🔄 **Stack Combinations** – What works well together\n"
            "⚠️ **Safety Warnings** – Contraindications and side effects\n"
            "💰 **Budget Options** – Recommendations for any budget\n\n"
            "**Tap the profile icon to set up your details for personalized supplement advice!**",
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
      String aiResponse = await _getGeminiSupplementResponse(userMessage);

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

  Future<String> _getGeminiSupplementResponse(String message) async {
    String allergiesText = _allergies.contains('none') ? 'No allergies' : _allergies.join(', ');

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
                  'text': 'You are an expert **AI Supplement Advisor** with deep knowledge of fitness supplements, nutrition, and sports science. '
                      'User Profile:\n'
                      '- Goal: $_userGoal\n'
                      '- Gender: $_gender\n'
                      '- Age: $_userAge\n'
                      '- Experience: $_experienceLevel\n'
                      '- Budget: $_budget\n'
                      '- Allergies/Sensitivities: $allergiesText\n\n'
                      'Provide safe, evidence-based supplement advice. Include:\n'
                      '1. Specific supplement names\n'
                      '2. Recommended dosages\n'
                      '3. Best timing to take them\n'
                      '4. Potential benefits\n'
                      '5. Safety precautions\n'
                      '6. Budget-friendly alternatives if applicable\n\n'
                      'Always prioritize safety and mention when to consult a doctor. '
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
      return "I can help with supplement recommendations! Based on your profile for $_userGoal, I can suggest options. Could you tell me more about what specific supplements or goals you're interested in?";
    } catch (e) {
      return "Based on your profile, I can recommend supplements for $_userGoal. What specific aspect of supplementation would you like to know about?";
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
                    colors: [Colors.purple, Colors.deepPurple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.medical_services,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'AI Supplement Advisor',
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
                          color: Colors.purple,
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
            icon: const Icon(Icons.menu_book, color: Colors.purple),
            onPressed: _showSupplementDatabase,
          ),
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.purple),
            onPressed: _showProfileSheet,
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.purple),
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
            color: Colors.purple.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(Icons.flag, 'Goal', _userGoal),
                _buildStatItem(Icons.accessibility, 'Level', _experienceLevel),
                _buildStatItem(Icons.attach_money, 'Budget', _budget),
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
                  _buildQuickChip('Protein', Icons.egg, 'protein supplement'),
                  const SizedBox(width: 8),
                  _buildQuickChip('Pre-Workout', Icons.bolt, 'pre-workout'),
                  const SizedBox(width: 8),
                  _buildQuickChip('Creatine', Icons.fitness_center, 'creatine'),
                  const SizedBox(width: 8),
                  _buildQuickChip('BCAAs', Icons.healing, 'BCAAs'),
                  const SizedBox(width: 8),
                  _buildQuickChip('Vitamins', Icons.health_and_safety, 'vitamins'),
                  const SizedBox(width: 8),
                  _buildQuickChip('Stack', Icons.category, 'supplement stack'),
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
                        hintText: 'Ask about supplements...',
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
                      colors: [Colors.purple, Colors.deepPurple],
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
        Icon(icon, color: Colors.purple, size: 16),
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

  Widget _buildQuickChip(String label, IconData icon, String query) {
    return GestureDetector(
      onTap: () {
        _messageController.text = "Tell me about $query for $_userGoal";
        _sendMessage();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.purple.shade50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.purple.shade200),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.purple, size: 16),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: Colors.purple.shade700,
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
                  colors: [Colors.purple, Colors.deepPurple],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.medical_services,
                color: Colors.white,
                size: 16,
              ),
            ),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isUser ? Colors.purple : Colors.white,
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
                    color: Colors.purple,
                    fontWeight: FontWeight.bold,
                  ),
                  listBullet: const TextStyle(color: Colors.purple),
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
                  colors: [Colors.purple, Colors.deepPurple],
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
                colors: [Colors.purple, Colors.deepPurple],
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.medical_services,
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
        color: Colors.purple.withValues(alpha: 0.5),
        shape: BoxShape.circle,
      ),
    );
  }
}