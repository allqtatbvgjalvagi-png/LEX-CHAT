import 'package:flutter/material.dart';

void main() => runApp(const LexChatApp());

const lexGreen = Color(0xFF075E54);
const lexDark = Color(0xFF063F3A);

class LexChatApp extends StatelessWidget {
  const LexChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LEX CHAT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: lexGreen),
        scaffoldBackgroundColor: const Color(0xFFF6F8F7),
        appBarTheme: const AppBarTheme(
          backgroundColor: lexGreen,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
      ),
      home: const PhoneEntryScreen(),
    );
  }
}

class PhoneEntryScreen extends StatefulWidget {
  const PhoneEntryScreen({super.key});
  @override
  State<PhoneEntryScreen> createState() => _PhoneEntryScreenState();
}

class _PhoneEntryScreenState extends State<PhoneEntryScreen> {
  final phone = TextEditingController();
  String countryCode = '+967';

  @override
  void dispose() {
    phone.dispose();
    super.dispose();
  }

  void continueToDemo() {
    if (phone.text.trim().length < 7) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أدخل رقم هاتف صحيحاً للمتابعة')),
      );
      return;
    }
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => OtpDemoScreen(number: '$countryCode ${phone.text.trim()}'),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  children: [
                    const SizedBox(height: 38),
                    Container(
                      width: 92, height: 92,
                      decoration: BoxDecoration(
                        color: lexGreen, borderRadius: BorderRadius.circular(28),
                      ),
                      child: const Icon(Icons.forum_rounded, color: Colors.white, size: 48),
                    ),
                    const SizedBox(height: 22),
                    const Text('LEX CHAT', style: TextStyle(
                      fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: 1.2,
                    )),
                    const SizedBox(height: 8),
                    const Text('تواصل بلا حدود', style: TextStyle(color: Colors.black54, fontSize: 16)),
                    const SizedBox(height: 48),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: Text('أدخل رقم هاتفك', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        SizedBox(
                          width: 100,
                          child: DropdownButtonFormField<String>(
                            value: countryCode,
                            decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'الرمز'),
                            items: const [
                              DropdownMenuItem(value: '+967', child: Text('+967')),
                              DropdownMenuItem(value: '+966', child: Text('+966')),
                              DropdownMenuItem(value: '+20', child: Text('+20')),
                              DropdownMenuItem(value: '+971', child: Text('+971')),
                              DropdownMenuItem(value: '+1', child: Text('+1')),
                            ],
                            onChanged: (v) => setState(() => countryCode = v ?? '+967'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: phone,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: 'رقم الهاتف',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity, height: 52,
                      child: FilledButton(
                        style: FilledButton.styleFrom(backgroundColor: lexGreen),
                        onPressed: continueToDemo,
                        child: const Text('متابعة', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'بالمتابعة، أنت توافق على شروط الاستخدام وسياسة الخصوصية.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black45, fontSize: 12),
                    ),
                    const SizedBox(height: 36),
                    const Text('نسخة أولية تجريبية — لا ترسل رمز SMS حقيقياً بعد',
                      style: TextStyle(color: Colors.deepOrange, fontSize: 12)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class OtpDemoScreen extends StatelessWidget {
  final String number;
  const OtpDemoScreen({super.key, required this.number});

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: const Text('التحقق من الرقم')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 32),
            const Icon(Icons.sms_outlined, size: 64, color: lexGreen),
            const SizedBox(height: 20),
            const Text('أدخل رمز التحقق', textAlign: TextAlign.center,
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('سيتم إرسال رمز إلى $number بعد ربط خدمة التحقق.',
              textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 28),
            const TextField(
              keyboardType: TextInputType.number,
              maxLength: 6,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: '••••••',
                border: OutlineInputBorder(),
                counterText: '',
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: lexGreen),
              onPressed: () => Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (_) => const ChatHomeScreen())),
              child: const Text('عرض الواجهة التجريبية'),
            ),
            const SizedBox(height: 12),
            const Text('تنبيه: هذا انتقال تجريبي فقط، وليس تحققاً أمنياً فعلياً.',
              textAlign: TextAlign.center, style: TextStyle(color: Colors.deepOrange, fontSize: 12)),
          ],
        ),
      ),
    ),
  );
}

class ChatHomeScreen extends StatelessWidget {
  const ChatHomeScreen({super.key});

  static const chats = [
    ('أحمد محمد', 'مرحباً، كيف حالك؟', '10:30', '2'),
    ('فريق العمل', 'تم استلام الملف', '09:45', '4'),
    ('سارة', 'شكراً لك', 'أمس', ''),
    ('خدمة LEX', 'مرحباً بك في LEX CHAT', 'أمس', ''),
  ];

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('LEX CHAT', style: TextStyle(fontWeight: FontWeight.w800)),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
          ],
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(text: 'المحادثات'),
              Tab(text: 'الحالة'),
              Tab(text: 'المكالمات'),
            ],
          ),
        ),
        body: TabBarView(children: [
          ListView.separated(
            itemCount: chats.length,
            separatorBuilder: (_, __) => const Divider(height: 1, indent: 82),
            itemBuilder: (context, i) {
              final c = chats[i];
              return ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                leading: CircleAvatar(
                  radius: 26, backgroundColor: const Color(0xFFD9ECE7),
                  child: Text(c.$1.characters.first, style: const TextStyle(color: lexDark, fontWeight: FontWeight.bold)),
                ),
                title: Text(c.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(c.$2, maxLines: 1, overflow: TextOverflow.ellipsis),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(c.$3, style: const TextStyle(fontSize: 11, color: Colors.black45)),
                    if (c.$4.isNotEmpty) ...[
                      const SizedBox(height: 5),
                      CircleAvatar(radius: 10, backgroundColor: lexGreen,
                        child: Text(c.$4, style: const TextStyle(color: Colors.white, fontSize: 10))),
                    ],
                  ],
                ),
                onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => ConversationScreen(name: c.$1))),
              );
            },
          ),
          const Center(child: Text('الحالات ستضاف في الإصدار التالي')),
          const Center(child: Text('المكالمات ستضاف بعد إعداد خدمة الاتصال')),
        ]),
        floatingActionButton: FloatingActionButton(
          backgroundColor: lexGreen,
          foregroundColor: Colors.white,
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('سيتم ربط جهات الاتصال في المرحلة التالية')),
          ),
          child: const Icon(Icons.message),
        ),
        bottomNavigationBar: const NavigationBar(
          selectedIndex: 0,
          destinations: [
            NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'الدردشات'),
            NavigationDestination(icon: Icon(Icons.people_outline), label: 'العملاء'),
            NavigationDestination(icon: Icon(Icons.lock_outline), label: 'الخزينة'),
            NavigationDestination(icon: Icon(Icons.admin_panel_settings_outlined), label: 'الإدارة'),
          ],
        ),
      ),
    ),
  );
}

class ConversationScreen extends StatefulWidget {
  final String name;
  const ConversationScreen({super.key, required this.name});
  @override
  State<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends State<ConversationScreen> {
  final controller = TextEditingController();
  final messages = <String>['أهلاً بك في LEX CHAT', 'هذه محادثة تجريبية.'];

  @override
  void dispose() { controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: Text(widget.name), actions: const [
        Icon(Icons.videocam_outlined), SizedBox(width: 18),
        Icon(Icons.call_outlined), SizedBox(width: 16),
      ]),
      body: Column(children: [
        Expanded(child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: messages.length,
          itemBuilder: (_, i) => Align(
            alignment: Alignment.centerRight,
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFFDDF3E9), borderRadius: BorderRadius.circular(14)),
              child: Text(messages[i]),
            ),
          ),
        )),
        SafeArea(child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(children: [
            Expanded(child: TextField(controller: controller,
              decoration: InputDecoration(hintText: 'اكتب رسالة', filled: true,
                fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(24))))),
            const SizedBox(width: 8),
            IconButton.filled(
              style: IconButton.styleFrom(backgroundColor: lexGreen),
              onPressed: () {
                if (controller.text.trim().isEmpty) return;
                setState(() { messages.add(controller.text.trim()); controller.clear(); });
              },
              icon: const Icon(Icons.send, color: Colors.white),
            ),
          ]),
        )),
      ]),
    ),
  );
}
