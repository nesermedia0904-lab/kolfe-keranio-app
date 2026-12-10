import 'package:flutter/material.dart';

const green = Color(0xFF087A35);
const darkGreen = Color(0xFF075B2A);
const paleGreen = Color(0xFFEAF8EF);
Widget safeImage(String path, double width, double height) {
  return Image.asset(
    path,
    width: width,
    height: height,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
      return Container(
        width: width,
        height: height,
        color: paleGreen,
        alignment: Alignment.center,
        child: const Icon(Icons.mosque, color: green, size: 40),
      );
    },
  );
}

void main() => runApp(const KolfeCouncilApp());

class KolfeCouncilApp extends StatelessWidget {
  const KolfeCouncilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ኮልፌ ቀራኒዮ ምክር ቤት',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: green),
        scaffoldBackgroundColor: const Color(0xFFF7FFF9),
        useMaterial3: true,
        fontFamily: null,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String language = 'አማርኛ';

  final labels = const {
    'አማርኛ': ['ዜናና ማስታወቂያ', 'የመስጂዶች መረጃና ታሪክ', 'የምክር ቤቱ አመራር', 'ጥያቄ ይጠይቁን', 'ቁርአንና እስላማዊ ትምህርት', 'የድምፅና ቪዲዮ ትምህርቶች', 'የሰላት ሰዓት', 'ያግኙን'],
    'العربية': ['الأخبار والإعلانات', 'معلومات المساجد وتاريخها', 'إدارة المجلس', 'اسألنا', 'القرآن والتعليم الإسلامي', 'الدروس الصوتية والمرئية', 'مواقيت الصلاة', 'اتصل بنا'],
    'English': ['News & Announcements', 'Mosque Information & History', 'Council Leadership', 'Ask Us a Question', 'Quran & Islamic Education', 'Audio & Video Lessons', 'Prayer Times', 'Contact Us'],
  };

  final icons = const [
    Icons.newspaper_rounded,
    Icons.account_balance_rounded,
    Icons.groups_rounded,
    Icons.question_answer_rounded,
    Icons.menu_book_rounded,
    Icons.play_circle_fill_rounded,
    Icons.access_time_rounded,
    Icons.call_rounded,
  ];

  void openSection(int index) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => SectionScreen(
        title: labels[language]![index],
        index: index,
      ),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    final menuLabels = labels[language]!;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: darkGreen,
        elevation: 0,
        titleSpacing: 8,
        title: Row(children: [
          ClipOval(child: Image.asset('assets/images/council_logo.webp', width: 46, height: 46, fit: BoxFit.cover)),
          const SizedBox(width: 10),
          const Expanded(child: Text('ኮልፌ ቀራኒዮ\nምክር ቤት', style: TextStyle(fontWeight: FontWeight.w900, height: 1.15, fontSize: 17, color: darkGreen))),
        ]),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language_rounded),
            onSelected: (v) => setState(() => language = v),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'አማርኛ', child: Text('አማርኛ')),
              PopupMenuItem(value: 'العربية', child: Text('العربية')),
              PopupMenuItem(value: 'English', child: Text('English')),
            ],
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.menu_rounded),
            onSelected: (v) { if (v == 'admin') Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminLoginScreen())); },
            itemBuilder: (_) => const [PopupMenuItem(value: 'admin', child: Text('የአስተዳዳሪ መግቢያ'))],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: AspectRatio(
              aspectRatio: 1.72,
              child: Image.asset('assets/images/rayan_mosque.webp', fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            decoration: BoxDecoration(color: darkGreen, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFD7C36B), width: 2)),
            child: const Text('ኮልፌ ቀራኒዮ ክፍለ ከተማ\nእስልምና ጉዳዮች ምክር ቤት', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 19, height: 1.45)),
          ),
          const SizedBox(height: 7),
          const Text('በነስር ሚዲያ የተዘጋጀ', textAlign: TextAlign.center, style: TextStyle(color: darkGreen, fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: menuLabels.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 1.55),
            itemBuilder: (context, i) => InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => openSection(i),
              child: Ink(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFB8E5C8)), boxShadow: const [BoxShadow(color: Color(0x16005A27), blurRadius: 7, offset: Offset(0, 3))]),
                child: Padding(padding: const EdgeInsets.all(8), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(icons[i], color: green, size: 34),
                  const SizedBox(height: 7),
                  Text(menuLabels[i], textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: Color(0xFF17251C))),
                ])),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFB8E5C8))),
            child: Row(children: [
              ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset('assets/images/rayan_mosque.webp', width: 74, height: 74, fit: BoxFit.cover)),
              const SizedBox(width: 12),
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('ረያን መስጂድ', style: TextStyle(fontSize: 17, color: darkGreen, fontWeight: FontWeight.w900)),
                SizedBox(height: 3),
                Text('የመስጂዱን ታሪክና መረጃ ይመልከቱ።', style: TextStyle(fontSize: 12)),
              ])),
            ]),
          ),
          const SizedBox(height: 18),
          const Text('© ኮልፌ ቀራኒዮ ምክር ቤት', textAlign: TextAlign.center, style: TextStyle(color: darkGreen, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class SectionScreen extends StatelessWidget {
  final String title;
  final int index;
  const SectionScreen({super.key, required this.title, required this.index});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title), backgroundColor: Colors.white, foregroundColor: darkGreen),
    body: Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon([Icons.newspaper, Icons.account_balance, Icons.groups, Icons.question_answer, Icons.menu_book, Icons.play_circle, Icons.access_time, Icons.call][index], size: 54, color: green),
      const SizedBox(height: 14),
      Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: darkGreen)),
      const SizedBox(height: 10),
      const Text('ይህ ክፍል ከዳታቤዙ ጋር በሚቀጥለው የግንባታ ደረጃ ይገናኛል።', textAlign: TextAlign.center),
    ]))),
  );
}

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});
  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final username = TextEditingController();
  final password = TextEditingController();
  @override
  void dispose() { username.dispose(); password.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('የአስተዳዳሪ መግቢያ'), backgroundColor: Colors.white, foregroundColor: darkGreen),
    body: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 420), child: Column(children: [
      ClipOval(child: Image.asset('assets/images/council_logo.webp', width: 112, height: 112, fit: BoxFit.cover)),
      const SizedBox(height: 16),
      const Text('የአስተዳደር መግቢያ', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: darkGreen)),
      const SizedBox(height: 22),
      TextField(controller: username, decoration: const InputDecoration(labelText: 'የተጠቃሚ ስም', border: OutlineInputBorder(), prefixIcon: Icon(Icons.person))),
      const SizedBox(height: 14),
      TextField(controller: password, obscureText: true, decoration: const InputDecoration(labelText: 'የይለፍ ቃል', border: OutlineInputBorder(), prefixIcon: Icon(Icons.lock))),
      const SizedBox(height: 18),
      FilledButton(onPressed: () => showDialog(context: context, builder: (_) => AlertDialog(title: const Text('የሙከራ ማሳሰቢያ'), content: const Text('የAdmin መግቢያው የማሳያ ቅርጽ ብቻ ነው። እውነተኛ መግቢያ ከደህንነቱ የተጠበቀ ዳታቤዝ ጋር ሲገናኝ ይሰራል።'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('እሺ'))])), child: const SizedBox(width: double.infinity, child: Center(child: Text('ግባ')))),
      const SizedBox(height: 12),
      const Text('ይህ ገጽ እስካሁን ከእውነተኛ የመግቢያ አገልግሎት ጋር አልተገናኘም።', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.black54)),
    ])))),
  );
}
