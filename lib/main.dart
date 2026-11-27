
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const OpeningAcademyApp());
}

class AcademyTheme {
  static const background = Color(0xFF0D1117);
  static const surface = Color(0xFF161B22);
  static const surface2 = Color(0xFF21262D);
  static const border = Color(0xFF30363D);
  static const gold = Color(0xFFD6AD60);
  static const blue = Color(0xFF58A6FF);
  static const green = Color(0xFF3FB950);
  static const text = Color(0xFFE6EDF3);
  static const muted = Color(0xFF8B949E);

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    colorScheme: const ColorScheme.dark(
      primary: gold,
      secondary: blue,
      surface: surface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      foregroundColor: text,
      centerTitle: true,
    ),
  );
}

class Opening {
  final String id;
  final String nameAr;
  final String nameEn;
  final String categoryAr;
  final String categoryEn;
  final String moves;
  final String descriptionAr;
  final String descriptionEn;
  final String levelAr;
  final String levelEn;

  const Opening({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.categoryAr,
    required this.categoryEn,
    required this.moves,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.levelAr,
    required this.levelEn,
  });
}

const openings = [
  Opening(
    id: 'italian',
    nameAr: 'الافتتاح الإيطالي',
    nameEn: 'Italian Game',
    categoryAr: 'افتتاح مفتوح',
    categoryEn: 'Open Game',
    moves: '1.e4 e5 2.Nf3 Nc6 3.Bc4',
    descriptionAr:
        'افتتاح كلاسيكي يهدف إلى تطوير القطع بسرعة والسيطرة على المركز والضغط على مربع f7.',
    descriptionEn:
        'A classical opening focused on rapid development, central control and pressure on f7.',
    levelAr: 'مبتدئ إلى متقدم',
    levelEn: 'Beginner to Advanced',
  ),
  Opening(
    id: 'sicilian',
    nameAr: 'الدفاع الصقلي',
    nameEn: 'Sicilian Defense',
    categoryAr: 'دفاع غير متناظر',
    categoryEn: 'Asymmetrical Defense',
    moves: '1.e4 c5',
    descriptionAr:
        'دفاع نشيط للأسود، ينافس مركز الأبيض ويخلق فرصاً للعب المضاد.',
    descriptionEn:
        'An active defense that challenges White’s center and creates counterplay.',
    levelAr: 'متوسط إلى متقدم',
    levelEn: 'Intermediate to Advanced',
  ),
  Opening(
    id: 'caro',
    nameAr: 'دفاع كاروكان',
    nameEn: 'Caro-Kann Defense',
    categoryAr: 'دفاع صلب',
    categoryEn: 'Solid Defense',
    moves: '1.e4 c6',
    descriptionAr:
        'دفاع متين يسمح للأسود بدعم نقلة d5 مع بناء هيكل بيادق متماسك.',
    descriptionEn:
        'A solid defense supporting ...d5 with a sound pawn structure.',
    levelAr: 'مبتدئ إلى متقدم',
    levelEn: 'Beginner to Advanced',
  ),
  Opening(
    id: 'queens_gambit',
    nameAr: 'جامبيت الوزير',
    nameEn: 'Queen’s Gambit',
    categoryAr: 'افتتاح مغلق',
    categoryEn: 'Closed Game',
    moves: '1.d4 d5 2.c4',
    descriptionAr:
        'افتتاح يضغط على مركز الأسود ويعرض بيدق c4 مقابل السيطرة المركزية.',
    descriptionEn:
        'An opening that challenges Black’s center with the c-pawn offer.',
    levelAr: 'متوسط',
    levelEn: 'Intermediate',
  ),
  Opening(
    id: 'french',
    nameAr: 'الدفاع الفرنسي',
    nameEn: 'French Defense',
    categoryAr: 'دفاع مركزي',
    categoryEn: 'Central Defense',
    moves: '1.e4 e6',
    descriptionAr:
        'يعتمد على بناء مركز قوي، ثم مهاجمة سلسلة بيادق الأبيض.',
    descriptionEn:
        'Builds a solid central structure before challenging White’s pawn chain.',
    levelAr: 'متوسط',
    levelEn: 'Intermediate',
  ),
  Opening(
    id: 'ruy',
    nameAr: 'الافتتاح الإسباني',
    nameEn: 'Ruy Lopez',
    categoryAr: 'افتتاح مفتوح',
    categoryEn: 'Open Game',
    moves: '1.e4 e5 2.Nf3 Nc6 3.Bb5',
    descriptionAr:
        'افتتاح استراتيجي عميق يضغط على دفاع الأسود ويؤثر في السيطرة على المركز.',
    descriptionEn:
        'A deeply strategic opening that pressures Black’s defense and central control.',
    levelAr: 'متوسط إلى متقدم',
    levelEn: 'Intermediate to Advanced',
  ),
];

class OpeningAcademyApp extends StatefulWidget {
  const OpeningAcademyApp({super.key});

  @override
  State<OpeningAcademyApp> createState() =>
      _OpeningAcademyAppState();
}

class _OpeningAcademyAppState extends State<OpeningAcademyApp> {
  bool isArabic = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AcademyTheme.theme,
      home: Directionality(
        textDirection:
            isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: AcademyHome(
          isArabic: isArabic,
          onLanguageChanged: () {
            setState(() => isArabic = !isArabic);
          },
        ),
      ),
    );
  }
}

class AcademyHome extends StatefulWidget {
  final bool isArabic;
  final VoidCallback onLanguageChanged;

  const AcademyHome({
    super.key,
    required this.isArabic,
    required this.onLanguageChanged,
  });

  @override
  State<AcademyHome> createState() => _AcademyHomeState();
}

class _AcademyHomeState extends State<AcademyHome> {
  int selectedTab = 0;
  String search = '';

  String get t => widget.isArabic ? 'الرئيسية' : 'Home';

  @override
  Widget build(BuildContext context) {
    final ar = widget.isArabic;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.chess, color: AcademyTheme.gold),
            const SizedBox(width: 9),
            const Text(
              'Opening Academy',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: widget.onLanguageChanged,
            child: Text(
              ar ? 'EN' : 'عربي',
              style: const TextStyle(
                color: AcademyTheme.gold,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: selectedTab,
        children: [
          _homePage(ar),
          _openingsPage(ar),
          _progressPage(ar),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AcademyTheme.surface,
        indicatorColor: AcademyTheme.gold.withOpacity(0.18),
        selectedIndex: selectedTab,
        onDestinationSelected: (index) {
          setState(() => selectedTab = index);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: ar ? 'الرئيسية' : 'Home',
          ),
          NavigationDestination(
            icon: const Icon(Icons.library_books_outlined),
            selectedIcon: const Icon(Icons.library_books),
            label: ar ? 'الافتتاحيات' : 'Openings',
          ),
          NavigationDestination(
            icon: const Icon(Icons.insights_outlined),
            selectedIcon: const Icon(Icons.insights),
            label: ar ? 'تقدمي' : 'Progress',
          ),
        ],
      ),
    );
  }

  Widget _homePage(bool ar) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [
                Color(0xFF243B55),
                Color(0xFF141E30),
              ],
            ),
            border: Border.all(color: AcademyTheme.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ar ? 'أكاديمية الافتتاحيات' :
                    'Chess Opening Academy',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AcademyTheme.text,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                ar
                    ? 'تعلم لماذا تلعب النقلة، وليس فقط ما هي النقلة.'
                    : 'Learn why you play a move, not just what to play.',
                style: const TextStyle(
                  color: AcademyTheme.muted,
                  fontSize: 14,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () {
                  setState(() => selectedTab = 1);
                },
                icon: const Icon(Icons.menu_book),
                label: Text(ar ? 'استكشف الافتتاحيات' :
                    'Explore Openings'),
                style: FilledButton.styleFrom(
                  backgroundColor: AcademyTheme.gold,
                  foregroundColor: Colors.black,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _sectionTitle(
          ar ? 'مسار التعلم' : 'Learning Path',
          ar ? 'من البداية إلى الاحتراف' :
              'From Beginner to Advanced',
        ),
        const SizedBox(height: 12),
        _learningCard(
          Icons.school_outlined,
          ar ? 'المستوى المبتدئ' : 'Beginner',
          ar ? 'المبادئ الأساسية والتطوير' :
              'Basic principles and development',
          '01',
        ),
        _learningCard(
          Icons.psychology_outlined,
          ar ? 'المستوى المتوسط' : 'Intermediate',
          ar ? 'الخطط الاستراتيجية والتكتيك' :
              'Strategic plans and tactics',
          '02',
        ),
        _learningCard(
          Icons.workspace_premium_outlined,
          ar ? 'المستوى المتقدم' : 'Advanced',
          ar ? 'التفرعات والنظريات العميقة' :
              'Variations and advanced theory',
          '03',
        ),
        const SizedBox(height: 24),
        _sectionTitle(
          ar ? 'افتتاحيات مقترحة' : 'Featured Openings',
          ar ? 'ابدأ بهذه الافتتاحيات' :
              'Start with these openings',
        ),
        const SizedBox(height: 12),
        ...openings.take(3).map(
          (opening) => _openingCard(opening, ar),
        ),
      ],
    );
  }

  Widget _openingsPage(bool ar) {
    final filtered = openings.where((opening) {
      final name = ar ? opening.nameAr : opening.nameEn;
      return name.toLowerCase().contains(search.toLowerCase());
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            onChanged: (value) {
              setState(() => search = value);
            },
            decoration: InputDecoration(
              hintText: ar ? 'ابحث عن افتتاحية...' :
                  'Search openings...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: AcademyTheme.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: Text(ar ? 'لا توجد نتائج' : 'No results'),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) =>
                      _openingCard(filtered[index], ar),
                ),
        ),
      ],
    );
  }

  Widget _progressPage(bool ar) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Icon(
          Icons.emoji_events_outlined,
          size: 70,
          color: AcademyTheme.gold,
        ),
        const SizedBox(height: 16),
        Center(
          child: Text(
            ar ? 'رحلتك التعليمية' : 'Your Learning Journey',
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Center(
          child: Text(
            ar
                ? 'ستظهر هنا نتائجك بعد بدء الدروس.'
                : 'Your results will appear here after lessons.',
            style: const TextStyle(color: AcademyTheme.muted),
          ),
        ),
        const SizedBox(height: 25),
        _statRow(ar ? 'الدروس المكتملة' : 'Completed lessons', '0'),
        _statRow(ar ? 'الافتتاحيات المتعلمة' : 'Learned openings', '0'),
        _statRow(ar ? 'الاختبارات' : 'Tests completed', '0'),
      ],
    );
  }

  Widget _sectionTitle(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12,
            color: AcademyTheme.muted,
          ),
        ),
      ],
    );
  }

  Widget _learningCard(
    IconData icon,
    String title,
    String subtitle,
    String number,
  ) {
    return Card(
      color: AcademyTheme.surface,
      margin: const EdgeInsets.only(bottom: 9),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AcademyTheme.gold.withOpacity(0.15),
          child: Icon(icon, color: AcademyTheme.gold),
        ),
        title: Text(title),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: AcademyTheme.muted),
        ),
        trailing: Text(
          number,
          style: const TextStyle(
            color: AcademyTheme.gold,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _openingCard(Opening opening, bool ar) {
    return Card(
      color: AcademyTheme.surface,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: const BorderSide(color: AcademyTheme.border),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AcademyTheme.gold.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.chess,
            color: AcademyTheme.gold,
            size: 29,
          ),
        ),
        title: Text(
          ar ? opening.nameAr : opening.nameEn,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            '${opening.moves}\n${ar ? opening.categoryAr : opening.categoryEn}',
            style: const TextStyle(
              color: AcademyTheme.muted,
              height: 1.6,
              fontSize: 12,
            ),
          ),
        ),
        isThreeLine: true,
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: AcademyTheme.gold,
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => Directionality(
                textDirection:
                    ar ? TextDirection.rtl : TextDirection.ltr,
                child: OpeningDetailPage(
                  opening: opening,
                  isArabic: ar,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _statRow(String title, String value) {
    return Card(
      color: AcademyTheme.surface,
      child: ListTile(
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(
            color: AcademyTheme.gold,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class OpeningDetailPage extends StatelessWidget {
  final Opening opening;
  final bool isArabic;

  const OpeningDetailPage({
    super.key,
    required this.opening,
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    final ar = isArabic;

    return Scaffold(
      appBar: AppBar(
        title: Text(ar ? opening.nameAr : opening.nameEn),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AcademyTheme.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AcademyTheme.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.auto_stories,
                  color: AcademyTheme.gold,
                  size: 35,
                ),
                const SizedBox(height: 14),
                Text(
                  ar ? opening.nameAr : opening.nameEn,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  ar ? opening.descriptionAr :
                      opening.descriptionEn,
                  style: const TextStyle(
                    color: AcademyTheme.muted,
                    height: 1.8,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            ar ? 'تسلسل النقلات' : 'Move Sequence',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AcademyTheme.surface2,
              borderRadius: BorderRadius.circular(14),
            ),
            child: SelectableText(
              opening.moves,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AcademyTheme.gold,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 20),
          _infoRow(
            ar ? 'المستوى' : 'Level',
            ar ? opening.levelAr : opening.levelEn,
          ),
          _infoRow(
            ar ? 'التصنيف' : 'Category',
            ar ? opening.categoryAr : opening.categoryEn,
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    ar
                        ? 'سيتم تفعيل الدرس التفاعلي في المرحلة التالية.'
                        : 'Interactive lessons will be added in the next phase.',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.play_arrow),
            label: Text(
              ar ? 'ابدأ الدرس التفاعلي' :
                  'Start Interactive Lesson',
            ),
            style: FilledButton.styleFrom(
              backgroundColor: AcademyTheme.gold,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.all(15),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Card(
      color: AcademyTheme.surface,
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(color: AcademyTheme.muted),
        ),
        trailing: Text(
          value,
          style: const TextStyle(
            color: AcademyTheme.gold,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}