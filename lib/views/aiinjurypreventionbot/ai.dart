import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';

class AIInjuryPreventionBot extends StatefulWidget {
  const AIInjuryPreventionBot({super.key});

  @override
  AIInjuryPreventionBotState createState() => AIInjuryPreventionBotState();
}

class AIInjuryPreventionBotState extends State<AIInjuryPreventionBot> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;

  // Gemini Flash 2.5 API Key
  final String _geminiApiKey = "";
  final String _apiUrl = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent";

  // User profile for injury prevention
  String _problemArea = "none";
  int _workoutDays = 4;
  String _warmupRoutine = "yes";
  int _sleepHours = 7;
  String _previousInjuries = "none";

  @override
  void initState() {
    super.initState();
    _addWelcomeMessage();
  }

  void _addWelcomeMessage() {
    _messages.add(
      ChatMessage(
        text: "🩺 **Welcome to Your AI Injury Prevention Bot!**\n\n"
            "I'm your dedicated injury prevention specialist. I can help you with:\n\n"
            "• **Proper form guidance** for exercises\n"
            "• **Warm-up and cool-down routines**\n"
            "• **Recovery strategies** and rest days\n"
            "• **Injury warning signs** to watch for\n"
            "• **Mobility exercises** for problem areas\n"
            "• **Return-to-training plans** after injury\n\n"
            "**What area would you like to focus on today?**",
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
      String aiResponse = await _getGeminiInjuryResponse(userMessage);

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

  Future<String> _getGeminiInjuryResponse(String message) async {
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
                  'text': 'You are an expert **AI Injury Prevention Specialist** with deep knowledge in sports medicine, physiotherapy, and exercise science. '
                      'Provide safe, evidence-based advice to prevent injuries during workouts. '
                      'Focus on proper form, warm-up techniques, recovery strategies, and warning signs. '
                      'Always emphasize safety and recommend consulting a doctor for serious injuries. '
                      'Use markdown formatting with **bold** for emphasis.\n\n'
                      'User Query: $message'
                }
              ]
            }
          ],
          'generationConfig': {
            'temperature': 0.7,
            'maxOutputTokens': 1024,
          },
        }),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        if (data['candidates'] != null && data['candidates'].isNotEmpty) {
          return data['candidates'][0]['content']['parts'][0]['text'];
        }
      }
      return "I can help prevent injuries! What specific exercise or area are you concerned about?";
    } catch (e) {
      return "I'm here to help you stay injury-free! Please ask me about warm-ups, form, or recovery strategies.";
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

  void _showInjuryProfileSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _buildInjuryProfileSheet(),
    );
  }

  Widget _buildInjuryProfileSheet() {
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
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.red.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Injury Prevention Profile',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              // Workout Days
              ListTile(
                leading: const Icon(Icons.calendar_today, color: Colors.red),
                title: const Text('Workout Days/Week'),
                trailing: Text('$_workoutDays days'),
                onTap: () {
                  Navigator.pop(context);
                  _showWorkoutDaysDialog();
                },
              ),

              // Problem Area
              ListTile(
                leading: const Icon(Icons.healing, color: Colors.red),
                title: const Text('Problem Area'),
                trailing: Text(_problemArea),
                onTap: () {
                  Navigator.pop(context);
                  _showProblemAreaDialog();
                },
              ),

              // Previous Injuries
              ListTile(
                leading: const Icon(Icons.medical_services, color: Colors.red),
                title: const Text('Previous Injuries'),
                trailing: Text(_previousInjuries),
                onTap: () {
                  Navigator.pop(context);
                  _showPreviousInjuriesDialog();
                },
              ),

              // Warm-up Routine
              ListTile(
                leading: const Icon(Icons.directions_run, color: Colors.red),
                title: const Text('Warm-up Routine'),
                trailing: Text(_warmupRoutine),
                onTap: () {
                  Navigator.pop(context);
                  _showWarmupDialog();
                },
              ),

              // Sleep Hours
              ListTile(
                leading: const Icon(Icons.bedtime, color: Colors.red),
                title: const Text('Sleep (hours)'),
                trailing: Text('$_sleepHours hrs'),
                onTap: () {
                  Navigator.pop(context);
                  _showSleepDialog();
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void _showWorkoutDaysDialog() {
    showDialog(
      context: context,
      builder: (context) {
        int tempDays = _workoutDays;
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Workout Days'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('$tempDays days/week'),
                  Slider(
                    value: tempDays.toDouble(),
                    min: 1,
                    max: 7,
                    divisions: 6,
                    activeColor: Colors.red,
                    onChanged: (value) {
                      setState(() => tempDays = value.round());
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    this.setState(() {
                      _workoutDays = tempDays;
                    });
                    Navigator.pop(context);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showProblemAreaDialog() {
    String selectedArea = _problemArea;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Select Problem Area'),
              content: SizedBox(
                width: double.maxFinite,
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    _buildCustomOption(
                      'Lower Back',
                      Icons.accessibility_new,
                      selectedArea == 'lower back',
                      Colors.red,
                          () {
                        setState(() => selectedArea = 'lower back');
                      },
                    ),
                    _buildCustomOption(
                      'Knees',
                      Icons.accessibility_new,
                      selectedArea == 'knees',
                      Colors.red,
                          () {
                        setState(() => selectedArea = 'knees');
                      },
                    ),
                    _buildCustomOption(
                      'Shoulders',
                      Icons.accessibility_new,
                      selectedArea == 'shoulders',
                      Colors.red,
                          () {
                        setState(() => selectedArea = 'shoulders');
                      },
                    ),
                    _buildCustomOption(
                      'Wrists',
                      Icons.accessibility_new,
                      selectedArea == 'wrists',
                      Colors.red,
                          () {
                        setState(() => selectedArea = 'wrists');
                      },
                    ),
                    _buildCustomOption(
                      'Ankles',
                      Icons.accessibility_new,
                      selectedArea == 'ankles',
                      Colors.red,
                          () {
                        setState(() => selectedArea = 'ankles');
                      },
                    ),
                    _buildCustomOption(
                      'Neck',
                      Icons.accessibility_new,
                      selectedArea == 'neck',
                      Colors.red,
                          () {
                        setState(() => selectedArea = 'neck');
                      },
                    ),
                    _buildCustomOption(
                      'None',
                      Icons.check_circle,
                      selectedArea == 'none',
                      Colors.green,
                          () {
                        setState(() => selectedArea = 'none');
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    this.setState(() {
                      _problemArea = selectedArea;
                    });
                    Navigator.pop(context);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showPreviousInjuriesDialog() {
    String selectedInjury = _previousInjuries;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Previous Injuries'),
              content: SizedBox(
                width: double.maxFinite,
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    _buildCustomOption(
                      'None',
                      Icons.check_circle,
                      selectedInjury == 'none',
                      Colors.green,
                          () {
                        setState(() => selectedInjury = 'none');
                      },
                    ),
                    _buildCustomOption(
                      'Sprains/Strains',
                      Icons.healing,
                      selectedInjury == 'sprains',
                      Colors.orange,
                          () {
                        setState(() => selectedInjury = 'sprains');
                      },
                    ),
                    _buildCustomOption(
                      'Tendonitis',
                      Icons.medical_services,
                      selectedInjury == 'tendonitis',
                      Colors.orange,
                          () {
                        setState(() => selectedInjury = 'tendonitis');
                      },
                    ),
                    _buildCustomOption(
                      'Fractures',
                      Icons.emergency,
                      selectedInjury == 'fractures',
                      Colors.red,
                          () {
                        setState(() => selectedInjury = 'fractures');
                      },
                    ),
                    _buildCustomOption(
                      'Dislocations',
                      Icons.healing,
                      selectedInjury == 'dislocations',
                      Colors.red,
                          () {
                        setState(() => selectedInjury = 'dislocations');
                      },
                    ),
                    _buildCustomOption(
                      'Back Problems',
                      Icons.accessibility_new,
                      selectedInjury == 'back',
                      Colors.orange,
                          () {
                        setState(() => selectedInjury = 'back');
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    this.setState(() {
                      _previousInjuries = selectedInjury;
                    });
                    Navigator.pop(context);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showWarmupDialog() {
    String selectedWarmup = _warmupRoutine;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Warm-up Routine'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildCustomOption(
                    'Yes - Always',
                    Icons.check_circle,
                    selectedWarmup == 'yes',
                    Colors.green,
                        () {
                      setState(() => selectedWarmup = 'yes');
                    },
                  ),
                  _buildCustomOption(
                    'Sometimes',
                    Icons.timelapse,
                    selectedWarmup == 'sometimes',
                    Colors.orange,
                        () {
                      setState(() => selectedWarmup = 'sometimes');
                    },
                  ),
                  _buildCustomOption(
                    'No - Never',
                    Icons.cancel,
                    selectedWarmup == 'no',
                    Colors.red,
                        () {
                      setState(() => selectedWarmup = 'no');
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    this.setState(() {
                      _warmupRoutine = selectedWarmup;
                    });
                    Navigator.pop(context);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showSleepDialog() {
    showDialog(
      context: context,
      builder: (context) {
        int tempSleep = _sleepHours;
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Sleep Hours'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('$tempSleep hours/night'),
                  Slider(
                    value: tempSleep.toDouble(),
                    min: 4,
                    max: 10,
                    divisions: 6,
                    activeColor: Colors.red,
                    onChanged: (value) {
                      setState(() => tempSleep = value.round());
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    this.setState(() {
                      _sleepHours = tempSleep;
                    });
                    Navigator.pop(context);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildCustomOption(String label, IconData icon, bool isSelected, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? color : Colors.grey,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
              )
                  : null,
            ),
            const SizedBox(width: 12),
            Icon(icon, color: isSelected ? color : Colors.grey, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? color : Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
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
                    colors: [Colors.red, Colors.orange],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.health_and_safety,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Injury Prevention',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    'Stay safe • Train smart',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.red),
            onPressed: _showInjuryProfileSheet,
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.red),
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
          // Safety tips bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.red.shade50,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildSafetyTip(Icons.warning, 'Listen to your body'),
                  const SizedBox(width: 16),
                  _buildSafetyTip(Icons.healing, 'Rest is recovery'),
                  const SizedBox(width: 16),
                  _buildSafetyTip(Icons.accessibility_new, 'Proper form first'),
                ],
              ),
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
                  _buildQuickChip('Warm-up', Icons.directions_run, 'warm up routine'),
                  const SizedBox(width: 8),
                  _buildQuickChip('Lower Back', Icons.accessibility_new, 'lower back protection'),
                  const SizedBox(width: 8),
                  _buildQuickChip('Knees', Icons.accessibility_new, 'knee safety'),
                  const SizedBox(width: 8),
                  _buildQuickChip('Shoulders', Icons.accessibility_new, 'shoulder injury prevention'),
                  const SizedBox(width: 8),
                  _buildQuickChip('Stretching', Icons.self_improvement, 'stretching routine'),
                  const SizedBox(width: 8),
                  _buildQuickChip('Recovery', Icons.bedtime, 'recovery strategies'),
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
                        hintText: 'Ask about injury prevention...',
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                        prefixIcon: const Icon(Icons.health_and_safety, color: Colors.red, size: 20),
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
                      colors: [Colors.red, Colors.orange],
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

  Widget _buildSafetyTip(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.red, size: 16),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickChip(String label, IconData icon, String query) {
    return GestureDetector(
      onTap: () {
        _messageController.text = "Tell me about $query for injury prevention";
        _sendMessage();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.red.shade200),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.red, size: 16),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: Colors.red.shade700,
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
                  colors: [Colors.red, Colors.orange],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.health_and_safety,
                color: Colors.white,
                size: 16,
              ),
            ),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isUser ? Colors.red : Colors.white,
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
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                  listBullet: const TextStyle(color: Colors.red),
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
                  colors: [Colors.red, Colors.orange],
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
                colors: [Colors.red, Colors.orange],
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.health_and_safety,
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
        color: Colors.red.withValues(alpha: 0.5),
        shape: BoxShape.circle,
      ),
    );
  }
}