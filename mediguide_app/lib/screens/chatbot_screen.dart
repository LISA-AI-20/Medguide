// chatbot_screen.dart
import 'package:flutter/material.dart';
import '../models/message.dart';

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

  @override
  void initState() {
    super.initState();
    _messages.add(Message(
      text: 'Hello! I\'m your AI health assistant. How can I help you today? You can tell me about your symptoms like fever, headache, or cough.',
      isUser: false,
    ));
    
    if (widget.initialMessage != null && widget.initialMessage!.isNotEmpty) {
      _sendMessage(widget.initialMessage!);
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
      final response = _generateResponse(messageText.toLowerCase());
      setState(() {
        _messages.add(Message(text: response, isUser: false));
      });
      _scrollToBottom();
    });
  }

  String _generateResponse(String input) {
    final responses = {
      'fever': 'A fever could indicate a viral infection. Rest, stay hydrated, and take paracetamol if needed. If fever persists over 3 days or exceeds 103°F (39.4°C), please consult a doctor.',
      'headache': 'Headaches can be caused by stress, dehydration, or migraines. Try resting in a quiet room, drinking water, and taking a mild pain reliever. Seek medical attention if severe or persistent.',
      'cough': 'A cough may indicate a cold, flu, or allergies. Stay hydrated, use honey for soothing (if not allergic), and rest. If cough lasts more than 2 weeks or includes blood, see a doctor.',
      'cold': 'For a common cold, rest, drink plenty of fluids, and use saline nasal spray. Over-the-counter decongestants may help. Consult a doctor if symptoms worsen or persist beyond 10 days.',
      'flu': 'Flu symptoms include fever, body aches, and fatigue. Rest, stay hydrated, and take antipyretics. Antiviral medications work best within 48 hours of symptom onset.',
      'stomach': 'Stomach issues can be due to indigestion, infection, or food poisoning. Stay hydrated, eat bland foods (BRAT diet), and avoid dairy. See a doctor if severe pain or dehydration occurs.',
      'pain': 'For general pain, identify the location and cause. Rest the affected area, apply ice/heat as appropriate, and consider pain relievers. Persistent pain requires medical evaluation.',
      'allergy': 'Allergy symptoms include sneezing, itching, and watery eyes. Avoid triggers, use antihistamines, and keep windows closed during high pollen times.',
      'diabetes': 'For diabetes management, monitor blood sugar regularly, maintain a balanced diet, exercise, and take medications as prescribed. Regular check-ups with your endocrinologist are essential.',
      'blood pressure': 'Monitor blood pressure regularly. Maintain a low-sodium diet, exercise, manage stress, and take prescribed medications. Consult your doctor if readings are consistently high.',
    };

    for (final entry in responses.entries) {
      if (input.contains(entry.key)) {
        return entry.value;
      }
    }
    return 'I understand you\'re experiencing symptoms. For accurate diagnosis and treatment, please consult with a healthcare professional. Would you like me to help you find nearby doctors or hospitals?';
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
                      color: Colors.white.withOpacity(0.2),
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
                                  color: Colors.black.withOpacity(0.05),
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
                          hintText: 'Type your symptoms...',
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