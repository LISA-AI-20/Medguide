import 'package:flutter/material.dart';
import 'package:mediguide/screens/doctors_screen.dart';
import 'package:mediguide/screens/hospitals_screen.dart';
import 'package:mediguide/screens/pharmacy_screen.dart';
import '../models/message.dart';

class _BotReply {
  final String text;
  final bool showContactDoctor;
  final bool showCareOptions;

  const _BotReply({
    required this.text,
    this.showContactDoctor = false,
    this.showCareOptions = false,
  });
}

class ChatbotScreen extends StatefulWidget {
  final String? initialMessage;

  const ChatbotScreen({super.key, this.initialMessage});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final List<Message> _messages = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _showContactDoctor = false;
  bool _showCareOptions = false;
  String? _pendingFollowUp;
  final Map<String, String> _context = {};

  final Map<String, String> _symptomFollowUps = const {
    'fever': 'How long have you had the fever and what is the highest temperature?',
    'headache': 'How long has the headache lasted and where is it located?',
    'cough': 'How long have you been coughing, and is it dry or with phlegm?',
    'cold': 'When did the symptoms start and are you having nasal congestion?',
    'flu': 'When did symptoms start and do you have body aches or fatigue?',
    'stomach': 'Is the pain constant or cramping, and have you vomited?',
    'pain': 'Where is the pain and how severe is it on a scale of 1 to 10?',
    'allergy': 'Do you know the trigger and are you experiencing breathing issues?',
  };

  final List<String> _urgentKeywords = const [
    'chest pain',
    'shortness of breath',
    'fainting',
    'severe bleeding',
    'unconscious',
    'stroke',
  ];

  final List<String> _painKeywords = const [
    'pain',
    'hurt',
    'hurting',
    'sore',
    'ache',
    'aching',
    'injury',
    'injured',
    'strain',
    'sprain',
  ];

  final List<String> _exerciseKeywords = const [
    'gym',
    'workout',
    'exercise',
    'dumbbell',
    'weight',
    'lifting',
    'lift',
  ];

  @override
  void initState() {
    super.initState();
    _messages.add(
      Message(
        text:
            'Hello, I am your medical triage assistant. Tell me your symptoms and I will ask a few quick questions to guide next steps.',
        isUser: false,
      ),
    );

    if (widget.initialMessage != null && widget.initialMessage!.trim().isNotEmpty) {
      _sendMessage(widget.initialMessage!.trim());
    }
  }

  void _sendMessage([String? text]) {
    final messageText = text ?? _controller.text.trim();
    if (messageText.isEmpty) return;

    setState(() {
      _messages.add(Message(text: messageText, isUser: true));
      _controller.clear();
    });

    _scrollToBottom();

    Future.delayed(const Duration(milliseconds: 500), () {
      final input = messageText.toLowerCase();
      final reply = _generateReply(input);
      setState(() {
        _showContactDoctor = _showContactDoctor || reply.showContactDoctor;
        _showCareOptions = _showCareOptions || reply.showCareOptions;
        _messages.add(Message(text: reply.text, isUser: false));
      });
      _scrollToBottom();
    });
  }

  bool _isUrgent(String input) {
    return _urgentKeywords.any(input.contains);
  }

  int? _extractSeverity(String input) {
    final match = RegExp(r'\b(10|[1-9])\b').firstMatch(input);
    if (match == null) return null;
    return int.tryParse(match.group(0)!);
  }

  int? _extractDays(String input) {
    final match = RegExp(r'\b(\d{1,3})\s*(day|days|d)\b').firstMatch(input);
    if (match == null) return null;
    return int.tryParse(match.group(1)!);
  }

  _BotReply _handleFollowUp(String input) {
    final pending = _pendingFollowUp;
    if (pending == null) {
      return const _BotReply(text: 'I can help with triage questions. What are your main symptoms and when did they start?');
    }

    if (pending == 'cough') {
      final hasDry = input.contains('dry');
      final hasPhlegm =
          input.contains('phlegm') || input.contains('mucus') || input.contains('wet') || input.contains('productive');

      if (!hasDry && !hasPhlegm) {
        return const _BotReply(text: 'Is your cough dry, or are you bringing up phlegm/mucus?');
      }

      _context['cough_type'] = hasDry ? 'dry' : 'phlegm';
      _pendingFollowUp = 'cough_duration';

      return const _BotReply(text: 'Got it. How many days have you been coughing? Any fever, chest pain, or shortness of breath?');
    }

    if (pending == 'cough_duration') {
      final days = _extractDays(input);
      if (days != null) _context['cough_days'] = '$days';

      _pendingFollowUp = null;
      final needsDoctor = (days != null && days >= 14);
      if (needsDoctor) {
        return const _BotReply(
          text: 'Thanks. A cough lasting 2+ weeks can need a clinician review. If you have shortness of breath, high fever, chest pain, or worsening symptoms, please see a doctor. You can use the buttons below to find care.',
          showCareOptions: true,
        );
      }

      return const _BotReply(
        text: 'Thanks. For mild cough, try warm fluids, rest, and honey (not for children under 1 year). If you develop shortness of breath, high fever, chest pain, or the cough lasts more than 2–3 weeks, please see a doctor.',
      );
    }

    if (pending == 'pain') {
      final severity = _extractSeverity(input);
      if (severity == null) {
        return const _BotReply(text: 'On a scale of 1 to 10, how severe is the pain?');
      }

      _context['pain_severity'] = '$severity';
      _pendingFollowUp = 'pain_onset';
      return const _BotReply(
        text: 'When did it start and what triggered it (injury, exercise, sudden)? Any swelling, numbness, weakness, or limited movement?',
      );
    }

    if (pending == 'pain_onset') {
      final severity = int.tryParse(_context['pain_severity'] ?? '');
      _pendingFollowUp = null;
      final needsDoctor = severity != null && severity >= 8;
      if (needsDoctor) {
        return const _BotReply(
          text: 'Thanks. Severe pain after activity can need a clinician review—especially if you have swelling, numbness, weakness, deformity, or limited movement. You can use the buttons below to find nearby care.',
          showCareOptions: true,
        );
      }

      return const _BotReply(
        text: 'Thanks. For recent muscle/joint pain after activity, try rest, gentle stretching, and ice for 10–15 minutes. If pain is worsening, lasts >48–72 hours, or you have swelling/numbness/weakness, please see a doctor.',
      );
    }

    if (pending == 'fever') {
      _pendingFollowUp = null;
      return const _BotReply(
        text: 'Thanks. For mild fever, rest and fluids can help. You may consider an OTC fever reducer only if it’s safe for you—follow the label and avoid mixing medicines with the same ingredient. Any breathing trouble, stiff neck, rash, dehydration, or fever lasting more than 3 days? If yes, please see a doctor.',
        showCareOptions: true,
      );
    }

    _pendingFollowUp = null;
    return const _BotReply(text: 'Thanks. What are your main symptoms and when did they start?');
  }

  _BotReply _generateReply(String input) {
    if (_isUrgent(input)) {
      return const _BotReply(
        text: 'This may need urgent medical attention. If symptoms are severe or worsening, contact a doctor or emergency services now.',
        showContactDoctor: true,
        showCareOptions: true,
      );
    }

    if (_pendingFollowUp != null) {
      for (final entry in _symptomFollowUps.entries) {
        if (entry.key != _pendingFollowUp && input.contains(entry.key)) {
          _pendingFollowUp = entry.key;
          return _BotReply(text: entry.value);
        }
      }

      return _handleFollowUp(input);
    }

    final looksLikePain = _painKeywords.any(input.contains) || (_exerciseKeywords.any(input.contains) && input.contains('after'));
    if (looksLikePain) {
      _pendingFollowUp = 'pain';
      return _BotReply(text: _symptomFollowUps['pain']!);
    }

    for (final entry in _symptomFollowUps.entries) {
      if (input.contains(entry.key)) {
        _pendingFollowUp = entry.key;
        return _BotReply(text: entry.value);
      }
    }

    return const _BotReply(
      text: 'Tell me your main symptom (e.g., cough, fever, pain, headache) and when it started. I will ask one question at a time.',
    );
  }

  void _openHospitals() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const HospitalsScreen()));
  }

  void _openDoctors() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const DoctorsScreen()));
  }

  void _openPharmacies() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const PharmacyScreen()));
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _contactDoctor() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('A doctor will be contacted shortly.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8fafc),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2563eb), Color(0xFF1d4ed8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(51),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Text(
                    'AI Health Chatbot',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(15),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return Align(
                    alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.85,
                      ),
                      decoration: BoxDecoration(
                        gradient: message.isUser
                            ? const LinearGradient(
                                colors: [Color(0xFF2563eb), Color(0xFF1d4ed8)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              )
                            : null,
                        color: message.isUser ? null : Colors.white,
                        borderRadius: BorderRadius.circular(20).copyWith(
                          bottomLeft: message.isUser ? const Radius.circular(20) : const Radius.circular(5),
                          bottomRight: message.isUser ? const Radius.circular(5) : const Radius.circular(20),
                        ),
                        border: message.isUser ? null : Border.all(color: const Color(0xFFe2e8f0)),
                        boxShadow: message.isUser
                            ? null
                            : [
                                BoxShadow(
                                  color: Colors.black.withAlpha(13),
                                  blurRadius: 2,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                      ),
                      child: Text(
                        message.text,
                        style: TextStyle(
                          color: message.isUser ? Colors.white : const Color(0xFF1e293b),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (_showContactDoctor)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _contactDoctor,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFdc2626),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    child: const Text(
                      'Contact Doctor',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ),
            if (_showCareOptions)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    OutlinedButton.icon(
                      onPressed: _openHospitals,
                      icon: const Icon(Icons.local_hospital_outlined),
                      label: const Text('Hospitals'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _openDoctors,
                      icon: const Icon(Icons.medical_services_outlined),
                      label: const Text('Doctors'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _openPharmacies,
                      icon: const Icon(Icons.local_pharmacy_outlined),
                      label: const Text('Pharmacies'),
                    ),
                  ],
                ),
              ),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: Colors.grey.shade200),
                ),
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        onSubmitted: (_) => _sendMessage(),
                        decoration: InputDecoration(
                          hintText: 'Describe your symptoms...',
                          hintStyle: TextStyle(color: Colors.grey.shade400),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide(color: Colors.grey.shade200),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide(color: Colors.grey.shade200),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: const BorderSide(color: Color(0xFF2563eb)),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => _sendMessage(),
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF2563eb), Color(0xFF1d4ed8)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.send,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
