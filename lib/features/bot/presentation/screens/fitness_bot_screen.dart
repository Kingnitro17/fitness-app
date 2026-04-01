import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:uuid/uuid.dart';
import '../../../profile/domain/entities/user_profile.dart';
import '../../../core/theme/app_colors.dart';

class FitnessBotScreen extends ConsumerStatefulWidget {
  const FitnessBotScreen({super.key});

  @override
  ConsumerState<FitnessBotScreen> createState() => _FitnessBotScreenState();
}

class _FitnessBotScreenState extends ConsumerState<FitnessBotScreen>
    with TickerProviderStateMixin {
  late AnimationController _typingController;
  late AnimationController _pulseController;
  final List<types.Message> _messages = [];
  final TextEditingController _textController = TextEditingController();
  bool _isTyping = false;
  
  final List<String> _quickActions = [
    'Generate Workout',
    'Diet Plan',
    'Check Progress',
    'Motivation',
    'Exercise Tips',
    'Track Calories',
  ];

  @override
  void initState() {
    super.initState();
    _typingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _pulseController.repeat();
    
    // Add welcome message
    _addBotMessage(
      'Hey! I\'m your Future Times Fitness Bot! 🏋️‍♂️ I can help you with workouts, nutrition, progress tracking, and motivation. What can I help you with today?',
    );
  }

  @override
  void dispose() {
    _typingController.dispose();
    _pulseController.dispose();
    _textController.dispose();
    super.dispose();
  }

  void _addBotMessage(String text) {
    final botMessage = types.TextMessage(
      author: types.User(id: 'bot', firstName: 'Future Bot'),
      createdAt: DateTime.now().millisecondsSinceEpoch,
      id: const Uuid().v4(),
      text: text,
    );
    
    setState(() {
      _messages.insert(0, botMessage);
    });
  }

  void _addUserMessage(String text) {
    final userMessage = types.TextMessage(
      author: types.User(id: 'user', firstName: 'You'),
      createdAt: DateTime.now().millisecondsSinceEpoch,
      id: const Uuid().v4(),
      text: text,
    );
    
    setState(() {
      _messages.insert(0, userMessage);
      _isTyping = true;
    });
    
    _typingController.forward();
    
    // Simulate bot response
    Future.delayed(const Duration(seconds: 2), () {
      _handleUserMessage(text);
      setState(() {
        _isTyping = false;
      });
      _typingController.reset();
    });
  }

  void _handleUserMessage(String message) {
    final lowerMessage = message.toLowerCase();
    
    if (lowerMessage.contains('workout') || lowerMessage.contains('exercise')) {
      _generateWorkoutResponse();
    } else if (lowerMessage.contains('diet') || lowerMessage.contains('nutrition') || lowerMessage.contains('food')) {
      _generateDietPlanResponse();
    } else if (lowerMessage.contains('progress') || lowerMessage.contains('track')) {
      _generateProgressResponse();
    } else if (lowerMessage.contains('motivat') || lowerMessage.contains('encourage')) {
      _generateMotivationResponse();
    } else if (lowerMessage.contains('bmi') || lowerMessage.contains('weight')) {
      _generateBMIResponse();
    } else if (lowerMessage.contains('tips') || lowerMessage.contains('advice')) {
      _generateTipsResponse();
    } else {
      _generateGeneralResponse();
    }
  }

  void _generateWorkoutResponse() {
    _addBotMessage(
      '🏋️‍♂️ **Today\'s Personalized Workout:**\n\n'
      '**Upper Body Strength**\n'
      '• Bench Press: 4 sets x 8-10 reps\n'
      '• Pull-ups: 3 sets x max reps\n'
      '• Shoulder Press: 3 sets x 10-12 reps\n'
      '• Bicep Curls: 3 sets x 12-15 reps\n'
      '• Tricep Dips: 3 sets x 10-12 reps\n\n'
      'Rest 60-90 seconds between sets. Remember to warm up properly! 💪\n\n'
      'Want me to adjust this based on your equipment availability?',
    );
  }

  void _generateDietPlanResponse() {
    _addBotMessage(
      '🥗 **Today\'s Nutrition Plan:**\n\n'
      '**Breakfast (7:00 AM)**\n'
      '• Greek yogurt with berries and honey\n'
      '• Whole grain toast with avocado\n'
      '• Green tea\n\n'
      '**Lunch (12:30 PM)**\n'
      '• Grilled chicken breast (150g)\n'
      '• Quinoa salad with vegetables\n'
      '• Apple and almonds\n\n'
      '**Dinner (7:00 PM)**\n'
      '• Salmon with sweet potato\n'
      '• Steamed broccoli\n'
      '• Brown rice\n\n'
      'Total: ~2,200 calories, 180g protein\n\n'
      'Need vegetarian options or different calorie targets?',
    );
  }

  void _generateProgressResponse() {
    _addBotMessage(
      '📊 **Your Progress Summary:**\n\n'
      '**This Week:**\n'
      '• Workouts completed: 4/5 ✅\n'
      '• Total calories burned: 2,450\n'
      '• Weight change: -0.5kg\n'
      '• Strength increase: +5% overall\n\n'
      '**Current Streak:** 12 days 🔥\n\n'
      '**Next Milestone:** 15 workout days\n\n'
      'You\'re crushing it! Keep this consistency and you\'ll reach your goal in 6 weeks! 🎯',
    );
  }

  void _generateMotivationResponse() {
    final motivations = [
      '💪 "The only bad workout is the one that didn\'t happen!" You\'ve got this!',
      '🔥 "Success starts with self-discipline." Every rep counts!',
      '⭐ "Your body can stand almost anything. It\'s your mind you have to convince."',
      '🏆 "The pain you feel today will be the strength you feel tomorrow."',
      '💯 "Don\'t stop when you\'re tired. Stop when you\'re done!"',
    ];
    
    final randomMotivation = (motivations..shuffle()).first;
    _addBotMessage(randomMotivation);
  }

  void _generateBMIResponse() {
    _addBotMessage(
      '📏 **Your Health Metrics:**\n\n'
      '**Current BMI:** 23.4 (Normal Range) ✅\n'
      '**Body Fat:** 18% (Athletic Range)\n'
      '**Muscle Mass:** 45kg\n'
      '**Resting Heart Rate:** 62 bpm (Excellent)\n\n'
      '**Recommendations:**\n'
      '• Maintain current protein intake (2g per kg)\n'
      '• Add 1-2 cardio sessions per week\n'
      '• Focus on compound movements\n\n'
      'Want detailed body composition analysis?',
    );
  }

  void _generateTipsResponse() {
    _addBotMessage(
      '💡 **Pro Fitness Tips:**\n\n'
      '**1. Progressive Overload**\n'
      'Increase weight, reps, or sets weekly to avoid plateaus.\n\n'
      '**2. Mind-Muscle Connection**\n'
      'Focus on the muscle you\'re working, not just moving weight.\n\n'
      '**3. Recovery is Key**\n'
      'Sleep 7-9 hours and take rest days seriously.\n\n'
      '**4. Nutrition Timing**\n'
      'Eat carbs 30-60 minutes pre-workout for energy.\n\n'
      '**5. Hydration**\n'
      'Drink water throughout the day, not just during workouts.\n\n'
      'Want tips specific to your goals?',
    );
  }

  void _generateGeneralResponse() {
    _addBotMessage(
      '🤖 I\'m here to help with all things fitness! Try asking me about:\n\n'
      '• Workout plans 🏋️‍♂️\n'
      '• Diet and nutrition 🥗\n'
      '• Progress tracking 📊\n'
      '• Exercise techniques 💪\n'
      '• Motivation and tips 🔥\n'
      '• BMI and health metrics 📏\n\n'
      'What specific area would you like help with?',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A2E),
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.fitness_center,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Future Times Bot',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {
              // Show bot settings
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Quick Actions
          Container(
            height: 80,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _quickActions.length,
              itemBuilder: (context, index) {
                final action = _quickActions[index];
                return Container(
                  margin: const EdgeInsets.only(right: 12),
                  child: ActionChip(
                    label: Text(
                      action,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                    backgroundColor: const Color(0xFF667EEA).withOpacity(0.2),
                    side: BorderSide(
                      color: const Color(0xFF667EEA).withOpacity(0.5),
                    ),
                    onPressed: () {
                      _addUserMessage(action);
                    },
                  ),
                );
              },
            ),
          ),
          
          // Chat Messages
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF0A0E27),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Chat(
                messages: _messages,
                onSendPressed: (types.PartialText message) {
                  _addUserMessage(message.text);
                },
                user: const types.User(id: 'user'),
                theme: const DefaultChatTheme(
                  backgroundColor: Color(0xFF0A0E27),
                  primaryColor: Color(0xFF667EEA),
                  secondaryColor: Color(0xFF1A1A2E),
                  messageBorderRadius: 16,
                  inputBackgroundColor: Color(0xFF1A1A2E),
                  inputTextColor: Colors.white,
                ),
                customBottomWidget: _buildCustomInput(),
                showUserAvatars: true,
                showUserNames: true,
              ),
            ),
          ),
          
          // Typing Indicator
          if (_isTyping)
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  AnimatedBuilder(
                    animation: _typingController,
                    builder: (context, child) {
                      return Row(
                        children: List.generate(3, (index) {
                          return AnimatedContainer(
                            duration: Duration(milliseconds: 300 + (index * 100)),
                            margin: const EdgeInsets.only(right: 4),
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: _typingController.value > (index * 0.3)
                                  ? const Color(0xFF667EEA)
                                  : Colors.grey,
                              shape: BoxShape.circle,
                            ),
                          );
                        }),
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Future Bot is typing...',
                    style: GoogleFonts.inter(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCustomInput() {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: const Color(0xFF667EEA).withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 16,
              ),
              decoration: InputDecoration(
                hintText: 'Ask me anything about fitness...',
                hintStyle: GoogleFonts.inter(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 16,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  _addUserMessage(value.trim());
                  _textController.clear();
                }
              },
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 8),
            child: AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                return Transform.scale(
                  scale: 1.0 + (_pulseController.value * 0.1),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.send,
                        color: Colors.white,
                        size: 20,
                      ),
                      onPressed: () {
                        if (_textController.text.trim().isNotEmpty) {
                          _addUserMessage(_textController.text.trim());
                          _textController.clear();
                        }
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
