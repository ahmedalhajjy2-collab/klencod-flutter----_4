import 'package:flutter/material.dart';

void main() {
  runApp(const KheitFekraApp());
}

const olive = Color(0xFF68745A);
const cream = Color(0xFFF8F5EE);
const ink = Color(0xFF342F29);
const muted = Color(0xFF8A8175);

class KheitFekraApp extends StatelessWidget {
  const KheitFekraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'خيط وفكرة',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: olive,
          surface: cream,
        ),
        fontFamily: 'Roboto',
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final pages = const [
    HomePage(),
    SimplePage(title: 'استكشف', icon: Icons.explore_outlined),
    SimplePage(title: 'مشاريعي', icon: Icons.work_outline),
    SimplePage(title: 'المفضلة', icon: Icons.favorite_border),
    SimplePage(title: 'حسابي', icon: Icons.person_outline),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(child: pages[selectedIndex]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) {
            setState(() => selectedIndex = index);
          },
          backgroundColor: Colors.white,
          indicatorColor: olive.withValues(alpha: 0.14),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: olive),
              label: 'الرئيسية',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              label: 'استكشف',
            ),
            NavigationDestination(
              icon: Icon(Icons.work_outline),
              label: 'مشاريعي',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_border),
              label: 'المفضلة',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              label: 'حسابي',
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFE9E6DA),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.spa_outlined, color: olive, size: 27),
              ),
              const SizedBox(width: 11),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'خيط وفكرة',
                      style: TextStyle(
                        color: ink,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'مساحة صغيرة لأفكار جميلة',
                      style: TextStyle(color: muted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none, color: ink),
              ),
            ],
          ),
          const SizedBox(height: 25),
          const Text(
            'أهلًا بك 👋',
            style: TextStyle(
              color: ink,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'ماذا سنصنع اليوم؟',
            style: TextStyle(color: muted, fontSize: 15),
          ),
          const SizedBox(height: 18),
          TextField(
            decoration: InputDecoration(
              hintText: 'ابحث عن غرزة أو مشروع...',
              hintStyle: const TextStyle(color: muted, fontSize: 14),
              prefixIcon: const Icon(Icons.search, color: olive),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 15),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(17),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 24),
          const SectionTitle(title: 'تصفّح حسب النوع'),
          const SizedBox(height: 13),
          SizedBox(
            height: 94,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                CategoryCard(title: 'غرز', icon: Icons.grid_view_rounded),
                CategoryCard(title: 'ملابس', icon: Icons.checkroom_outlined),
                CategoryCard(title: 'إكسسوارات', icon: Icons.shopping_bag_outlined),
                CategoryCard(title: 'للمنزل', icon: Icons.chair_outlined),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [Color(0xFF78836A), Color(0xFF59664D)],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.auto_awesome, color: Color(0xFFF2E5C8)),
                const SizedBox(height: 12),
                const Text(
                  'مشروعك الأول يبدأ هنا',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'تعلّم صنع قطعة جميلة خطوة بخطوة.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFF4EBDD),
                    foregroundColor: ink,
                  ),
                  child: const Text('ابدأ التعلّم'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const SectionTitle(title: 'دروس مناسبة للبداية'),
          const SizedBox(height: 12),
          const LessonCard(
            icon: Icons.looks_one_outlined,
            title: 'سلسلة البداية',
            subtitle: 'تعرّف على الأدوات وأساسيات الكروشيه',
            level: 'مبتدئ',
          ),
          const SizedBox(height: 11),
          const LessonCard(
            icon: Icons.circle_outlined,
            title: 'غرزة السلسلة',
            subtitle: 'أول خطوة في معظم مشاريع الكروشيه',
            level: '5 دقائق',
          ),
          const SizedBox(height: 25),
          const SectionTitle(title: 'أدوات سريعة'),
          const SizedBox(height: 12),
          Row(
            children: const [
              ToolCard(title: 'عداد الصفوف', icon: Icons.add_circle_outline),
              SizedBox(width: 12),
              ToolCard(title: 'حاسبة الخيط', icon: Icons.calculate_outlined),
            ],
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: ink,
        fontSize: 17,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;
  const CategoryCard({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 82,
      margin: const EdgeInsetsDirectional.only(end: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: olive, size: 27),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: ink, fontSize: 12)),
        ],
      ),
    );
  }
}

class LessonCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String level;

  const LessonCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF0EEE5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: olive),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: ink, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: const TextStyle(color: muted, fontSize: 11)),
              ],
            ),
          ),
          Text(level, style: const TextStyle(color: olive, fontSize: 11)),
        ],
      ),
    );
  }
}

class ToolCard extends StatelessWidget {
  final String title;
  final IconData icon;
  const ToolCard({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: olive, size: 27),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(color: ink, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class SimplePage extends StatelessWidget {
  final String title;
  final IconData icon;

  const SimplePage({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: olive, size: 52),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: ink,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'سنضيف محتوى هذه الصفحة في الخطوة التالية.',
            style: TextStyle(color: muted),
          ),
        ],
      ),
    );
  }
}