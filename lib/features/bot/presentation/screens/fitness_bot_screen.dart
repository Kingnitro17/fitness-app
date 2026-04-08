import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/theme/ft_colors.dart';
import '../../../../presentation/providers/onboarding_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Data Models
// ─────────────────────────────────────────────────────────────────────────────

enum BotMode { general, workout, diet, coach, motivation }

extension BotModeX on BotMode {
  String get label {
    switch (this) {
      case BotMode.general:    return 'General';
      case BotMode.workout:    return 'Workout';
      case BotMode.diet:       return 'Diet';
      case BotMode.coach:      return 'Coach';
      case BotMode.motivation: return 'Motivate';
    }
  }

  IconData get icon {
    switch (this) {
      case BotMode.general:    return Icons.chat_bubble_outline_rounded;
      case BotMode.workout:    return Icons.fitness_center_rounded;
      case BotMode.diet:       return Icons.restaurant_menu_rounded;
      case BotMode.coach:      return Icons.sports_rounded;
      case BotMode.motivation: return Icons.local_fire_department_rounded;
    }
  }

  Color get color {
    switch (this) {
      case BotMode.general:    return FTColors.blue;
      case BotMode.workout:    return const Color(0xFF22C55E);
      case BotMode.diet:       return const Color(0xFFF59E0B);
      case BotMode.coach:      return const Color(0xFF8B5CF6);
      case BotMode.motivation: return const Color(0xFFEF4444);
    }
  }
}

class ChatMessage {
  final String id;
  final String text;
  final bool isUser;
  final DateTime createdAt;
  ChatMessage({
    required this.id,
    required this.text,
    required this.isUser,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'text': text,
        'isUser': isUser,
        'createdAt': createdAt.millisecondsSinceEpoch,
      };

  factory ChatMessage.fromJson(Map<String, dynamic> j) => ChatMessage(
        id: j['id'],
        text: j['text'],
        isUser: j['isUser'],
        createdAt: DateTime.fromMillisecondsSinceEpoch(j['createdAt']),
      );
}

class Conversation {
  final String id;
  String title;
  List<ChatMessage> messages;
  final DateTime createdAt;
  BotMode mode;

  Conversation({
    required this.id,
    required this.title,
    required this.messages,
    required this.createdAt,
    this.mode = BotMode.general,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'messages': messages.map((m) => m.toJson()).toList(),
        'createdAt': createdAt.millisecondsSinceEpoch,
        'mode': mode.index,
      };

  factory Conversation.fromJson(Map<String, dynamic> j) => Conversation(
        id: j['id'],
        title: j['title'],
        messages: (j['messages'] as List)
            .map((m) => ChatMessage.fromJson(m))
            .toList(),
        createdAt: DateTime.fromMillisecondsSinceEpoch(j['createdAt']),
        mode: BotMode.values[j['mode'] ?? 0],
      );
}

// ─────────────────────────────────────────────────────────────────────────────
// Persistence Service
// ─────────────────────────────────────────────────────────────────────────────

class ChatStorageService {
  static const _key = 'ft_conversations';

  static Future<List<Conversation>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    try {
      final list = jsonDecode(raw) as List;
      return list.map((e) => Conversation.fromJson(e)).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (_) {
      return [];
    }
  }

  static Future<void> save(List<Conversation> convs) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(convs.map((c) => c.toJson()).toList()));
  }

  static Future<void> delete(String id, List<Conversation> convs) async {
    convs.removeWhere((c) => c.id == id);
    await save(convs);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// AI Response Engine (Smart Local)
// ─────────────────────────────────────────────────────────────────────────────

class AIEngine {
  static final _rand = math.Random();

  static Future<String> respond(
    String input, 
    BotMode mode, 
    List<ChatMessage> history,
    String userProfile,
  ) async {
    // Simulate network latency for realism
    await Future.delayed(Duration(milliseconds: 800 + _rand.nextInt(1200)));
    
    final lower = input.toLowerCase();
    final context = ([
      if (userProfile.isNotEmpty) 'PROFILE:\n$userProfile\n',
      history.take(6).map((m) => '${m.isUser ? "User" : "Bot"}: ${m.text}').join('\n'),
    ]).join('\n');

    // Mode-aware responses
    switch (mode) {
      case BotMode.workout: return _workoutResponse(lower, context);
      case BotMode.diet:    return _dietResponse(lower, context);
      case BotMode.coach:   return _coachResponse(lower, context);
      case BotMode.motivation: return _motivationResponse();
      case BotMode.general: return _generalResponse(lower, context);
    }
  }

  static String _workoutResponse(String input, String ctx) {
    if (input.contains('chest')) {
      return '''💪 **Chest Day Blueprint**

**Compound Movements** (Build the base)
• Barbell Bench Press — 4 × 6–8 reps @ 75% 1RM
• Incline Dumbbell Press — 3 × 8–10 reps
• Weighted Dips — 3 × 8–12 reps

**Isolation** (Shape & definition)
• Cable Flyes (low-to-high) — 3 × 12–15
• Pec Deck Machine — 3 × 15 reps
• Push-up Burnout — 2 × max reps

**Rest:** 90s for compounds, 60s for isolation
**Tip:** Squeeze at the top of every rep for maximum fibre recruitment. 🔥

Want me to add a warm-up protocol or modify for home gym?''';
    }

    if (input.contains('back') || input.contains('pull')) {
      return '''🏋️ **Back Day — V-Taper Protocol**

**Width Builders**
• Wide-Grip Pull-ups — 4 × max reps
• Lat Pulldown — 3 × 10–12

**Thickness**
• Barbell Row — 4 × 8 (control the negative!)
• Seated Cable Row — 3 × 10–12
• Single-arm DB Row — 3 × 12/side

**Finish**
• Face Pulls — 3 × 20 (rear delt health)
• Straight-arm Pulldown — 2 × 15

**Key:** Drive your elbows DOWN and BACK, not just backward. 💡''';
    }

    if (input.contains('leg') || input.contains('squat')) {
      return '''🦵 **Leg Day — Total Domination**

**Quads & Glutes**
• Back Squat — 5 × 5 (progressive overload king 👑)
• Bulgarian Split Squat — 3 × 10/leg
• Leg Press — 3 × 12

**Hamstrings & Posterior Chain**
• Romanian Deadlift — 4 × 8
• Leg Curl — 3 × 12–15

**Finishing**
• Walking Lunges — 3 × 20 steps
• Calf Raises — 4 × 20 (slow negatives!)

**Pro tip:** Eat 40g carbs pre-session. Legs are your biggest muscle group — feed them! 🍌''';
    }

    if (input.contains('hiit') || input.contains('cardio') || input.contains('fat')) {
      return '''🔥 **HIIT Fat Burner Protocol — 25 min**

**Warm-up** (3 min)
• 30s jumping jacks → 30s hip circles → repeat

**Intervals** (20 min) — 40s ON / 20s REST
1. Burpees
2. Mountain climbers  
3. Jump squats
4. High knees
5. Plyo push-ups
6. Box jumps (or step-ups)
7. Lateral shuffles
8. Bicycle crunches

**Repeat 3 rounds.**

**Cool-down** (2 min) — deep breathing + stretching

**Calories burned:** ~280–380 kcal depending on intensity
**Post-workout:** 20–30g protein shake within 30 min!''';
    }

    if (input.contains('beginner') || input.contains('start') || input.contains('new')) {
      return '''🌟 **Beginner's 3-Day Programme (Full Body)**

**Day A** (Mon/Thu)
• Goblet Squat 3×10
• Push-up 3×max
• DB Row 3×10/arm
• Plank 3×30s

**Day B** (Wed)
• Deadlift 3×8
• Dumbbell Press 3×10
• Lat Pulldown 3×10
• Glute Bridge 3×12

**Progression:** Add 2.5–5kg weekly on main lifts.

**Golden rules for beginners:**
1. Form before weight — always 🎯
2. 3 sessions/week minimum
3. Protein: 1.6g per kg of bodyweight
4. Sleep 8 hours — you grow outside the gym

Want a detailed warm-up guide?''';
    }

    final plans = [
      '''💪 **Today's Full Body Power Session**

**Warm-up (10 min)**
• 5 min light cardio
• Dynamic stretches: leg swings, arm circles, hip rotations

**Main Workout**
• Deadlift — 4 × 5 (your main event) 🏆
• Bench Press — 3 × 8
• Pull-ups — 3 × max
• Dumbbell Lunges — 3 × 10/leg
• Core Circuit — 3 rounds (plank, hollow hold, dead bug)

**Cool Down (5 min)**
• Static stretches, foam rolling

Great session plan! How heavy are you lifting right now? I can adjust the weights.''',

      '''⚡ **Upper/Lower Split Preview**

**Monday — Upper (Push)**
Bench, OHP, Triceps

**Tuesday — Lower (Quad)**  
Squat, Leg Press, Calves

**Thursday — Upper (Pull)**
Pull-ups, Rows, Biceps

**Friday — Lower (Hinge)**
Deadlift, RDL, Hamstrings

This split maximises frequency (each muscle 2×/week) while allowing 48h recovery. Want the full detailed version?''',
    ];
    return plans[_rand.nextInt(plans.length)];
  }

  static String _dietResponse(String input, String ctx) {
    // Zimbabwe + African-friendly defaults (high-protein, local foods).
    if (input.contains('zimbabwe') || input.contains('zim') || input.contains('sadza') || input.contains('afrika') || input.contains('africa')) {
      return '''🥗 **Zimbabwe‑Friendly Meal Ideas (High Protein)**

Here are options using common foods (budget‑aware, gym‑friendly):

**Breakfast**
• Peanut butter porridge (maputi / oats) + banana  
• Eggs (2–3) + avocado + tomato/onion

**Lunch**
• Sadza + chicken stew + covo/rape (greens)  
• Rice + kapenta + mixed veg

**Dinner**
• Sweet potatoes + beans/nyimo + spinach  
• Beef stew + vegetables (go easy on oil)

**Snacks**
• Roasted groundnuts  
• Maheu (watch sugar) + boiled eggs  
• Plain yogurt + fruit

Tell me your goal (gain muscle / lose fat), your training days per week, and your budget level — I’ll build a full weekly meal plan.''';
    }
    if (input.contains('protein') || input.contains('macro')) {
      return '''🥩 **Macro Blueprint for Muscle & Fat Loss**

**Your targets** (based on 75kg, moderate activity):

| Macro | Amount | Calories |
|-------|--------|----------|
| Protein | 150–180g | 600–720 |
| Carbs | 200–250g | 800–1000 |
| Fat | 55–70g | 495–630 |
| **TOTAL** | — | **~2000–2300 kcal** |

**Best protein sources:**
• Chicken breast (31g/100g) 🍗
• Tuna in water (25g/100g) 🐟
• Greek yogurt (10g/100g) 🥛
• Eggs (6g each) 🥚
• Whey protein isolate (25g/scoop) 💪

**Timing matters:**
• Pre-workout: Carbs + moderate protein
• Post-workout: Fast protein (whey) + carbs
• Before bed: Casein or cottage cheese (slow release)

Want a custom meal plan built around your calorie target?''';
    }

    if (input.contains('lose') || input.contains('cut') || input.contains('deficit')) {
      return '''📉 **Fat Loss Nutrition Plan**

**Golden Rule:** 300–500kcal deficit = 0.5kg fat loss/week

**Sample Day (~1,800 kcal)**

☀️ **Breakfast** (400 kcal)
• 4 egg whites + 1 whole egg scramble
• ½ cup oats with blueberries + cinnamon
• Black coffee

🍌 **Pre-workout snack** (150 kcal)
• 1 banana + 10 almonds

🍽️ **Lunch** (500 kcal)
• 150g grilled chicken breast
• 100g brown rice cooked
• Mixed veg salad + olive oil dressing

🍎 **Snack** (200 kcal)  
• 200g Greek yogurt (0% fat) + berries

🌙 **Dinner** (500 kcal)
• 180g baked salmon
• Roasted sweet potato (medium)
• Steamed broccoli + asparagus

**Daily totals:** 1,800 kcal | 165g P | 185g C | 48g F

**Top tip:** Eat slowly, drink 3L water, and track with MyFitnessPal. Consistency > perfection!''';
    }

    if (input.contains('bulk') || input.contains('gain') || input.contains('muscle')) {
      return '''📈 **Clean Bulk Nutrition Strategy**

**Goal:** +250–300kcal surplus = lean muscle without excess fat

**Sample Day (~2,800 kcal)**

☀️ **Breakfast** (700 kcal)
• 3 whole eggs + 2 egg whites
• 1 cup oats + banana + peanut butter
• 1 glass whole milk

🍳 **Mid-morning** (350 kcal)
• Protein shake + 1 cup berries
• Handful of mixed nuts

🍽️ **Lunch** (800 kcal)
• 200g lean beef or chicken
• 150g cooked rice or pasta
• Vegetables + olive oil

🍎 **Pre-workout** (250 kcal)
• Banana + rice cakes + honey

🌙 **Dinner** (600 kcal)
• 200g salmon or steak
• Large sweet potato
• Avocado

🥛 **Before bed** (100 kcal)
• Cottage cheese or casein shake

**Key:** Track weight weekly. Gain > 0.5kg/week = too fast (too much fat). Adjust accordingly!''';
    }

    return '''🥗 **Today's Nutrition Blueprint**

**Breakfast** ☀️
• 3 egg whites + 1 whole egg
• Oatmeal with banana and honey
• Green tea

**Lunch** 🍽️
• Grilled chicken (150g) + brown rice (1 cup)
• Steamed broccoli + carrots

**Snack** 🍎
• Greek yogurt + mixed berries

**Dinner** 🌙
• Baked salmon (180g) + sweet potato
• Mixed salad with olive oil

**Totals:** ~2,100 kcal | 170g protein | 210g carbs | 62g fat

What's your main goal — fat loss, muscle gain, or maintenance? I can tailor this exactly.''';
  }

  static String _coachResponse(String input, String ctx) {
    if (input.contains('plateau') || input.contains('stuck')) {
      return '''🧠 **Breaking Through Your Plateau — Coach's Playbook**

Plateaus happen to EVERYONE. Here's exactly how to smash through:

**Why you plateau:**
1. Your body adapted to the same stimulus
2. Recovery deficit (sleeping < 7h, high stress)
3. Caloric drift (eating more/less without realising)
4. Training monotony (no progressive overload)

**The Fixes:**

🔄 **Change the stimulus**
• Try a different rep range (if doing 3×10, go 5×5 or 2×20)
• Swap exercise variations (BB squat → front squat or hack squat)
• Introduce tempo training (3–1–3 count)

⬆️ **Progressive overload restart**
• Deload for 1 week (60% of usual weight)
• Come back fresh and progress weekly (+2.5kg minimum)

😴 **Recovery audit**
• Sleep 8h+ for 2 weeks
• Reduce caffeine reliance
• Consider creatine 5g/day if not already

📊 **Track honestly**
• Weigh food for 2 weeks
• Photo log progress (not just scale)

Which area do you think is holding you back?''';
    }

    if (input.contains('sleep') || input.contains('recovery') || input.contains('rest')) {
      return '''😴 **Recovery Masterclass**

Sleep is your most powerful anabolic tool. Here's how to optimise it:

**The science:**
• 90% of growth hormone is released during deep sleep
• Poor sleep → elevated cortisol → muscle breakdown
• < 6h sleep = 20% strength reduction next session

**Sleep optimisation protocol:**

🌙 **Evening routine (1–2h before bed)**
• Dim screens or use night mode
• Room temperature: 18–19°C (ideal for sleep)
• No caffeine after 2pm (half-life = 5–6h)
• Magnesium glycinate (300mg) — powerful muscle relaxant

🛌 **In bed**
• Same sleep/wake time every day (even weekends)
• Dark room + white noise if needed
• Phone outside bedroom

🌅 **Morning**
• Sunlight within 30 min of waking (cortisol reset)
• Cold water splash → boosts alertness

**Active recovery between sessions:**
• 10 min foam rolling
• 20 min light walk
• Contrast showers (hot/cold alternating)

How many hours of sleep are you averaging right now?''';
    }

    return '''🏆 **Coaching Session**

Based on what I know, here's my assessment:

**Your biggest wins to focus on:**

1️⃣ **Consistency over intensity**
Training 4× avg per week beats training 7× for 2 weeks then burning out.

2️⃣ **Protein first, every meal**
Anchor each meal with 30–40g protein. Everything else is secondary.

3️⃣ **Progressive overload is non-negotiable**
If you didn't beat last week's performance, your body has no reason to adapt.

4️⃣ **Stress management**
High cortisol = poor results, no matter how perfect your training is.

**Your homework this week:**
• Log every workout (sets, reps, weight)
• Eat protein at every meal
• Sleep 7.5–8h

What specific area of your training do you want me to analyse?''';
  }

  static String _motivationResponse() {
    final quotes = [
      '''🔥 **No Excuses. Just Results.**

"The body achieves what the mind believes."

You didn't come this far to only come this far. Every rep you do when you don't want to is a vote for the person you're becoming.

**Today's challenge:**
Do one more rep than you planned. Just ONE. That's who champions are made of.

Let's go. 💪''',

      '''⚡ **Remember WHY You Started**

The pain of discipline weighs grams.
The pain of regret weighs tonnes.

Every elite athlete, every ripped physique, every top performer — they all have the same 24 hours you do.

The difference? **They show up even when they don't feel like it.**

You've got this. Now go train. 🚀''',

      '''🏆 **Dwayne Johnson's Rule**

"Success isn't always about greatness. It's about consistency. Consistent hard work leads to success."

You know what the secret is? There is no secret.
Wake up. Train. Eat right. Sleep. Repeat. Day after day.

That's it. That's the whole game.

**Now go be consistent.** The version of you 6 months from now will thank you!''',

      '''💥 **The 1% Rule**

Get 1% better every single day.

1% better daily = 37× better after 1 year.

You don't need motivation. You need DISCIPLINE.
Motivation gets you started. Discipline keeps you going.

**Today is day 1 of your best chapter. Make it count!** 🔥''',
    ];
    return quotes[_rand.nextInt(quotes.length)];
  }

  static String _generalResponse(String input, String ctx) {
    if (input.contains('hello') || input.contains('hi') || input.contains('hey')) {
      return '''👋 **Hey there, Athlete!**

Great to see you back at Future Times! I'm your AI fitness companion ready to help you crush every goal.

Here's what I can do for you today:

🏋️ **Workout Mode** — Custom training programmes
🥗 **Diet Mode** — Personalised meal plans & macros
🏆 **Coach Mode** — Science-backed training advice
🔥 **Motivation** — When you need that push

Or just ask me anything about fitness, health, or wellness!

What are we working on today?''';
    }

    if (input.contains('bmi') || input.contains('weight') || input.contains('fat')) {
      return '''📏 **Body Composition Guide**

**BMI Categories:**
• < 18.5 → Underweight
• 18.5–24.9 → Normal ✅
• 25–29.9 → Overweight
• > 30 → Obese

**But BMI has limits!** It doesn't account for muscle mass. A bodybuilder might show as "obese" on BMI.

**Better metrics to track:**
• Body fat % (ideal: 10–20% men, 18–28% women)
• Waist-to-hip ratio
• Progress photos
• How your clothes fit
• Performance (strength, endurance)

**To estimate body fat:**
Tell me your: Height, Weight, Age, and Gender — I'll calculate your estimated body fat % and give you a personalised plan.''';
    }

    if (input.contains('thank') || input.contains('thanks') || input.contains('great')) {
      return '''🙌 You're absolutely welcome!

Remember: I'm here 24/7 whenever you need:
• A workout push 💪
• Nutrition advice 🥗
• Motivation 🔥
• Honest coaching 🏆

Keep showing up — that's the secret. See you tomorrow! 👊''';
    }

    final fallbacks = [
      '''🤖 Got it! Here's what I can help you with:

**Just ask me:**
• "Build me a chest workout" 💪
• "Create a 1,800 cal diet plan" 🥗
• "Help me break through my plateau" 🏆
• "Motivate me to train today" 🔥
• "Calculate my macros for fat loss" 📊
• "Tips for better sleep and recovery" 😴

What would you like to dive into?''',

      '''💬 I'm your 24/7 AI fitness coach at Future Times.

I can build personalised:
✅ Workout programmes (beginner to advanced)
✅ Diet plans (cutting, bulking, maintenance)
✅ Recovery protocols
✅ Progressive overload plans
✅ Macro calculations

**Pro tip:** Switch to a specific Mode using the tabs above for more targeted answers!

What's on your mind?''',
    ];
    return fallbacks[_rand.nextInt(fallbacks.length)];
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Main Bot Screen
// ─────────────────────────────────────────────────────────────────────────────

class FitnessBotScreen extends ConsumerStatefulWidget {
  const FitnessBotScreen({super.key});

  @override
  ConsumerState<FitnessBotScreen> createState() => _FitnessBotScreenState();
}

class _FitnessBotScreenState extends ConsumerState<FitnessBotScreen>
    with TickerProviderStateMixin {
  final _uuid = const Uuid();
  final _inputCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  final _inputFocus = FocusNode();

  List<Conversation> _conversations = [];
  Conversation? _current;
  BotMode _mode = BotMode.general;
  bool _isTyping = false;
  bool _showSidebar = false;
  bool _isLoaded = false;

  late AnimationController _sidebarCtrl;
  late AnimationController _typingCtrl;

  @override
  void initState() {
    super.initState();
    _sidebarCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _typingCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat();
    _load();
  }

  @override
  void dispose() {
    _sidebarCtrl.dispose();
    _typingCtrl.dispose();
    _inputCtrl.dispose();
    _scrollCtrl.dispose();
    _inputFocus.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final convs = await ChatStorageService.load();
    setState(() {
      _conversations = convs;
      _isLoaded = true;
      if (convs.isNotEmpty) {
        _current = convs.first;
        _mode = _current!.mode;
      } else {
        _newConversation();
      }
    });
  }

  void _newConversation() {
    final conv = Conversation(
      id: _uuid.v4(),
      title: 'New Chat',
      messages: [],
      createdAt: DateTime.now(),
      mode: _mode,
    );
    _conversations.insert(0, conv);
    _current = conv;
    _addWelcomeMessage(conv);
    ChatStorageService.save(_conversations);
    if (mounted) setState(() {});
  }

  void _addWelcomeMessage(Conversation conv) {
    final welcomes = {
      BotMode.general:    '👋 Hey! I\'m your AI fitness companion. Ask me anything about training, nutrition, recovery, or wellness. I\'m ready to help you crush your goals! 💪',
      BotMode.workout:    '🏋️ Workout mode activated! Tell me your target muscle group, experience level, or what equipment you have — I\'ll build you a killer programme.',
      BotMode.diet:       '🥗 Diet mode activated! Share your goal (fat loss, muscle gain, maintenance), your calories, and any food preferences — I\'ll create your perfect nutrition plan.',
      BotMode.coach:      '🏆 Coach mode on! Think of me as your personal trainer. Ask about form, programming, progress issues, recovery, or anything holding you back.',
      BotMode.motivation: '🔥 Let\'s light that fire! Whether you need a push to get to the gym or motivation to stay consistent — I\'ve got you. What\'s your challenge today?',
    };
    final msg = ChatMessage(
      id: _uuid.v4(),
      text: welcomes[conv.mode]!,
      isUser: false,
      createdAt: DateTime.now(),
    );
    conv.messages.add(msg);
  }

  Future<void> _sendMessage(String text) async {
    if (text.trim().isEmpty || _isTyping) return;
    _inputCtrl.clear();

    final userMsg = ChatMessage(
      id: _uuid.v4(),
      text: text.trim(),
      isUser: true,
      createdAt: DateTime.now(),
    );

    setState(() {
      _current!.messages.add(userMsg);
      _isTyping = true;
      // Auto-title the conversation from first user message
      if (_current!.title == 'New Chat') {
        _current!.title = text.length > 40
            ? '${text.substring(0, 40)}...'
            : text;
      }
    });
    _scrollToBottom();
    await ChatStorageService.save(_conversations);

    final profile = _userProfileString();
    final response = await AIEngine.respond(text, _mode, _current!.messages, profile);

    if (!mounted) return;

    // Typewriter effect — stream the response
    final botMsg = ChatMessage(
      id: _uuid.v4(),
      text: response,
      isUser: false,
      createdAt: DateTime.now(),
    );

    setState(() {
      _isTyping = false;
      _current!.messages.add(botMsg);
    });
    _scrollToBottom();
    await ChatStorageService.save(_conversations);
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _switchConversation(Conversation conv) {
    setState(() {
      _current = conv;
      _mode = conv.mode;
      _showSidebar = false;
    });
    _sidebarCtrl.reverse();
    _scrollToBottom();
  }

  void _deleteConversation(String id) async {
    await ChatStorageService.delete(id, _conversations);
    setState(() {
      if (_current?.id == id) {
        if (_conversations.isNotEmpty) {
          _current = _conversations.first;
        } else {
          _newConversation();
        }
      }
    });
  }

  void _changeMode(BotMode mode) {
    setState(() {
      _mode = mode;
      _current?.mode = mode;
    });
    ChatStorageService.save(_conversations);
  }

  void _toggleSidebar() {
    setState(() => _showSidebar = !_showSidebar);
    if (_showSidebar) {
      _sidebarCtrl.forward();
    } else {
      _sidebarCtrl.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isLoaded) {
      return Scaffold(
        backgroundColor: FTColors.navy,
        body: Center(
          child: CircularProgressIndicator(color: FTColors.blue),
        ),
      );
    }

    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: FTColors.navy,
      body: Stack(
        children: [
          // ── Animated gradient background ──────────────────────────────────
          _buildBackground(),

          // ── Main layout ───────────────────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                _buildTopBar(),
                _buildModeBar(),
                Expanded(child: _buildMessages()),
                if (_isTyping) _buildTypingIndicator(),
                _buildInputBar(),
              ],
            ),
          ),

          // ── Sidebar overlay ───────────────────────────────────────────────
          if (_showSidebar) ...[
            GestureDetector(
              onTap: _toggleSidebar,
              child: AnimatedOpacity(
                opacity: _showSidebar ? 1 : 0,
                duration: const Duration(milliseconds: 200),
                child: Container(color: Colors.black45),
              ),
            ),
            AnimatedBuilder(
              animation: _sidebarCtrl,
              builder: (context, _) {
                final anim = CurvedAnimation(
                  parent: _sidebarCtrl,
                  curve: Curves.easeOutCubic,
                );
                return Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  width: size.width * 0.78,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(-1, 0),
                      end: Offset.zero,
                    ).animate(anim),
                    child: _buildSidebar(),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  // ─── Background ─────────────────────────────────────────────────────────────
  Widget _buildBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0B1120), Color(0xFF0F1929), Color(0xFF0B1120)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -80,
            right: -60,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    FTColors.blue.withOpacity(0.15),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 100,
            left: -80,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    FTColors.yellow.withOpacity(0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Top Bar ─────────────────────────────────────────────────────────────────
  Widget _buildTopBar() {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: FTColors.navy.withOpacity(0.75),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(28),
              bottomRight: Radius.circular(28),
            ),
            border: Border(
              bottom: BorderSide(
                color: FTColors.blue.withOpacity(0.2),
                width: 1,
              ),
            ),
          ),
          child: Row(
            children: [
              // Sidebar toggle
              _iconBtn(Icons.menu_rounded, _toggleSidebar),
              const SizedBox(width: 12),

              // Avatar + status
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [FTColors.blue, FTColors.blueLight],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: FTColors.blue.withOpacity(0.4),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.smart_toy_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Future Bot',
                      style: GoogleFonts.poppins(
                        color: FTColors.textPrimary,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: FTColors.success,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          _isTyping ? 'Thinking...' : 'Online • AI Powered',
                          style: GoogleFonts.inter(
                            color: _isTyping
                                ? FTColors.yellow
                                : FTColors.textSecondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // New chat
              _iconBtn(Icons.add_comment_rounded, _newConversation),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Mode Selector ───────────────────────────────────────────────────────────
  Widget _buildModeBar() {
    return SizedBox(
      height: 52,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        children: BotMode.values.map((m) {
          final selected = m == _mode;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => _changeMode(m),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: selected
                      ? m.color.withOpacity(0.2)
                      : FTColors.navyCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: selected ? m.color : FTColors.navyBorder,
                    width: 1.5,
                  ),
                  boxShadow: selected
                      ? [
                          BoxShadow(
                            color: m.color.withOpacity(0.25),
                            blurRadius: 8,
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(m.icon,
                        color: selected ? m.color : FTColors.textMuted,
                        size: 14),
                    const SizedBox(width: 6),
                    Text(
                      m.label,
                      style: GoogleFonts.inter(
                        color: selected ? m.color : FTColors.textSecondary,
                        fontSize: 12,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ─── Messages ────────────────────────────────────────────────────────────────
  Widget _buildMessages() {
    final messages = _current?.messages ?? [];
    if (messages.isEmpty) {
      return _buildEmptyState();
    }
    return ListView.builder(
      controller: _scrollCtrl,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: messages.length,
      itemBuilder: (context, i) => _buildBubble(messages[i]),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: FTColors.blueGradient,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: FTColors.blue.withOpacity(0.4),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: const Icon(
              Icons.smart_toy_rounded,
              color: Colors.white,
              size: 40,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Future Bot',
            style: GoogleFonts.poppins(
              color: FTColors.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your AI fitness companion.\nAsk me anything.',
            style: GoogleFonts.inter(
              color: FTColors.textSecondary,
              fontSize: 15,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBubble(ChatMessage msg) {
    final isUser = msg.isUser;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                gradient: FTColors.blueGradient,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: FTColors.blue.withOpacity(0.3),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: const Icon(Icons.smart_toy_rounded,
                  color: Colors.white, size: 16),
            ),
          ],
          Flexible(
            child: GestureDetector(
              onLongPress: () => _copyMessage(msg.text),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 12),
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width * 0.75,
                ),
                decoration: BoxDecoration(
                  color: isUser
                      ? FTColors.blue
                      : FTColors.navyCard,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(20),
                    topRight: const Radius.circular(20),
                    bottomLeft: Radius.circular(isUser ? 20 : 4),
                    bottomRight: Radius.circular(isUser ? 4 : 20),
                  ),
                  border: Border.all(
                    color: isUser
                        ? FTColors.blue
                        : FTColors.navyBorder,
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isUser
                          ? FTColors.blue.withOpacity(0.3)
                          : Colors.black26,
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _renderText(msg.text, isUser),
                    const SizedBox(height: 4),
                    Text(
                      _formatTime(msg.createdAt),
                      style: GoogleFonts.inter(
                        color: isUser
                            ? Colors.white60
                            : FTColors.textMuted,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (isUser) ...[
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(left: 8),
              decoration: BoxDecoration(
                color: FTColors.yellow.withOpacity(0.2),
                shape: BoxShape.circle,
                border: Border.all(
                  color: FTColors.yellow.withOpacity(0.5),
                  width: 1.5,
                ),
              ),
              child: const Icon(Icons.person_rounded,
                  color: FTColors.yellow, size: 16),
            ),
          ],
        ],
      ),
    );
  }

  Widget _renderText(String text, bool isUser) {
    // Simple bold rendering for **text**
    final spans = <TextSpan>[];
    final parts = text.split('**');
    for (int i = 0; i < parts.length; i++) {
      spans.add(TextSpan(
        text: parts[i],
        style: GoogleFonts.inter(
          color: isUser ? Colors.white : FTColors.textPrimary,
          fontSize: 14.5,
          height: 1.55,
          fontWeight: i.isOdd ? FontWeight.w700 : FontWeight.w400,
        ),
      ));
    }
    return RichText(text: TextSpan(children: spans));
  }

  void _copyMessage(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied!',
            style: GoogleFonts.inter(color: FTColors.textPrimary)),
        backgroundColor: FTColors.navyCard,
        behavior: SnackBarBehavior.floating,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  // ─── Typing Indicator ────────────────────────────────────────────────────────
  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.only(left: 20, bottom: 8),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [FTColors.blue, FTColors.blueLight],
              ),
              shape: BoxShape.circle,
            ),
            child:
                const Icon(Icons.smart_toy_rounded, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 10),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: FTColors.navyCard,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: FTColors.navyBorder),
            ),
            child: AnimatedBuilder(
              animation: _typingCtrl,
              builder: (context, _) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(3, (i) {
                    final phase = (_typingCtrl.value + i * 0.33) % 1.0;
                    final scale = 0.6 + 0.4 * math.sin(phase * math.pi);
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Transform.scale(
                        scale: scale,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: FTColors.blue.withOpacity(0.6 + 0.4 * scale),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    );
                  }),
                );
              },
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'Thinking...',
            style: GoogleFonts.inter(
              color: FTColors.textMuted,
              fontSize: 12,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Input Bar ───────────────────────────────────────────────────────────────
  Widget _buildInputBar() {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
          decoration: BoxDecoration(
            color: FTColors.navy.withOpacity(0.85),
            border: Border(
              top: BorderSide(
                color: FTColors.navyBorder,
                width: 1,
              ),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: FTColors.navyCard,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: FTColors.navyBorder,
                      width: 1.5,
                    ),
                  ),
                  child: TextField(
                    controller: _inputCtrl,
                    focusNode: _inputFocus,
                    style: GoogleFonts.inter(
                      color: FTColors.textPrimary,
                      fontSize: 15,
                    ),
                    maxLines: 4,
                    minLines: 1,
                    textInputAction: TextInputAction.newline,
                    decoration: InputDecoration(
                      hintText: 'Ask me anything...',
                      hintStyle: GoogleFonts.inter(
                        color: FTColors.textMuted,
                        fontSize: 15,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 14),
                    ),
                    onSubmitted: (v) => _sendMessage(v),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () => _sendMessage(_inputCtrl.text),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: _isTyping
                        ? LinearGradient(
                            colors: [
                              FTColors.navyBorder,
                              FTColors.navyBorder,
                            ],
                          )
                        : FTColors.blueGradient,
                    shape: BoxShape.circle,
                    boxShadow: [
                      if (!_isTyping)
                        BoxShadow(
                          color: FTColors.blue.withOpacity(0.4),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                    ],
                  ),
                  child: Icon(
                    _isTyping ? Icons.hourglass_empty : Icons.send_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Sidebar (Conversation History) ──────────────────────────────────────────
  Widget _buildSidebar() {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
        child: Container(
          decoration: BoxDecoration(
            color: FTColors.navyCard.withOpacity(0.95),
            border: Border(
              right: BorderSide(
                color: FTColors.navyBorder,
                width: 1,
              ),
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [FTColors.blue, FTColors.blueLight],
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.smart_toy_rounded,
                            color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Chats',
                        style: GoogleFonts.poppins(
                          color: FTColors.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          _newConversation();
                          _toggleSidebar();
                        },
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: FTColors.blue.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: FTColors.blue.withOpacity(0.3),
                            ),
                          ),
                          child: const Icon(Icons.add,
                              color: FTColors.blue, size: 18),
                        ),
                      ),
                    ],
                  ),
                ),

                // Conversations
                Expanded(
                  child: _conversations.isEmpty
                      ? Center(
                          child: Text(
                            'No conversations yet',
                            style: GoogleFonts.inter(
                              color: FTColors.textMuted,
                              fontSize: 14,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          itemCount: _conversations.length,
                          itemBuilder: (context, i) {
                            final conv = _conversations[i];
                            final isSelected = conv.id == _current?.id;
                            return Dismissible(
                              key: Key(conv.id),
                              direction: DismissDirection.endToStart,
                              onDismissed: (_) =>
                                  _deleteConversation(conv.id),
                              background: Container(
                                alignment: Alignment.centerRight,
                                padding:
                                    const EdgeInsets.only(right: 16),
                                margin:
                                    const EdgeInsets.only(bottom: 8),
                                decoration: BoxDecoration(
                                  color: FTColors.error.withOpacity(0.2),
                                  borderRadius:
                                      BorderRadius.circular(14),
                                ),
                                child: const Icon(Icons.delete_rounded,
                                    color: FTColors.error),
                              ),
                              child: GestureDetector(
                                onTap: () =>
                                    _switchConversation(conv),
                                child: AnimatedContainer(
                                  duration:
                                      const Duration(milliseconds: 200),
                                  margin:
                                      const EdgeInsets.only(bottom: 6),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 12),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? FTColors.blue.withOpacity(0.15)
                                        : Colors.transparent,
                                    borderRadius:
                                        BorderRadius.circular(14),
                                    border: Border.all(
                                      color: isSelected
                                          ? FTColors.blue.withOpacity(0.4)
                                          : Colors.transparent,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        conv.mode.icon,
                                        color: isSelected
                                            ? conv.mode.color
                                            : FTColors.textMuted,
                                        size: 16,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              conv.title,
                                              style: GoogleFonts.inter(
                                                color: isSelected
                                                    ? FTColors.textPrimary
                                                    : FTColors
                                                        .textSecondary,
                                                fontSize: 13,
                                                fontWeight:
                                                    FontWeight.w600,
                                              ),
                                              maxLines: 1,
                                              overflow:
                                                  TextOverflow.ellipsis,
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              '${conv.messages.length} messages',
                                              style: GoogleFonts.inter(
                                                color: FTColors.textMuted,
                                                fontSize: 11,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),

                // Footer
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Swipe left to delete a chat',
                    style: GoogleFonts.inter(
                      color: FTColors.textMuted,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── Helpers ─────────────────────────────────────────────────────────────────
  Widget _iconBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: FTColors.glassBlue(0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: FTColors.navyBorder,
            width: 1,
          ),
        ),
        child: Icon(icon, color: FTColors.textSecondary, size: 20),
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  String _userProfileString() {
    final s = ref.read(onboardingProvider);
    final name = s.name.trim();
    final gender = s.gender.trim();
    final goal = s.goal.trim();
    final level = s.fitnessLevel.trim();
    final days = s.trainingDays;
    final foods = s.foodTypes;

    final lines = <String>[
      if (name.isNotEmpty) 'Name: $name',
      if (gender.isNotEmpty) 'Gender: $gender',
      if (goal.isNotEmpty) 'Goal: $goal',
      if (level.isNotEmpty) 'Fitness level: $level',
      if (days.isNotEmpty) 'Training days: ${days.join(', ')}',
      if (foods.isNotEmpty) 'Food style: ${foods.join(', ')}',
    ];
    return lines.join('\n');
  }
}
