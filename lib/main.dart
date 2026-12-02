import 'package:flutter/material.dart';

const Color bg = Color(0xFF090A0C);
const Color card = Color(0xFF15171B);
const Color accent = Color(0xFFF4F4F5);
const Color muted = Color(0xFF9B9DA3);
const Color ink = Color(0xFF090A0C);
const String checkedDate = '2026.11.25';

class HoopPreferences {
  static final ValueNotifier<bool> english = ValueNotifier(false);
  static final ValueNotifier<Color> themeSeed = ValueNotifier(
    const Color(0xFF1677D2),
  );
  static int xp = 0;
  static final Set<int> selectedPicks = {};
  static final Set<int> scoredPicks = {};
}

const Map<String, String> teamLogos = {
  'Эс Жи Эйпс': 'assets/teams/sg_apes.png',
  'Омни Эрдэнэт Майнерс': 'assets/teams/omni_miners.png',
  'Дархан Юнайтед': 'assets/teams/darkhan_united.png',
  'Өмнөговийн Хүлэгүүд': 'assets/teams/south_gobi.png',
  'Соно Бродерс': 'assets/teams/sono_brothers.png',
  'Сэлэнгэ Бодонс': 'assets/teams/selenge_bodons.png',
  'Хаан Шонхорууд': 'assets/teams/khan_falcons.png',
  'Би Си Эйч НАЙТС': 'assets/teams/bch_knights.png',
  'СҮА ТЛЖ Түшиг Багана': 'assets/teams/sua_tlg.png',
  'Барууны Дайчид': 'assets/teams/western_warriors.png',
  'ПиЖей Академи': 'assets/teams/pj_academy.png',
  'Улаанбаатар Гарди': 'assets/teams/ub_gardi.png',
  'Старс': 'assets/teams/stars.png',
  'Улаанбаатар Харцага': 'assets/teams/ub_khartsaga.png',
  'Баянгол Амазонс': 'assets/teams/bayangol_amazons.png',
  'Хөвсгөл Капитан': 'assets/teams/khuvsgul_captain.png',
  'ISJ Хангарьд': 'assets/teams/isj_khangarid.png',
  'Налайх Бизон': 'assets/teams/nalaikh_bison.png',
  'Ундарга Найтс': 'assets/teams/undarga_knights.png',
  'Хөвсгөл нэг үе': 'assets/teams/khuvsgul_one.png',
  'Гурван Бухат': 'assets/teams/gurvan_bukhat.png',
  'Мейжик Рок': 'assets/teams/magic_rock.png',
  'М ВИНКС': 'assets/teams/m_winxs.png',
  'Пайретс': 'assets/teams/pirates.png',
  'Эрхэт тэгри': 'assets/teams/erkhet_tegri.png',
  'Эрхэт Тэгри': 'assets/teams/erkhet_tegri.png',
  'Point Guard Academy': 'assets/teams/pj_academy.png',
  'Sukhbaatar One Dream': 'assets/teams/sukhbaatar_one_dream.png',
  'Human Warriors': 'assets/teams/human_warriors.png',
  'ON-TWINS Ondilt': 'assets/teams/on_twins_ondilt.png',
  'Bishrelt Metal': 'assets/teams/bishrelt_metal.png',
  'Baganuur Tulnuud': 'assets/teams/baganuur_tulnuud.png',
};

String? teamLogoFor(String team) => teamLogos[team];

void main() {
  runApp(const HoopApp());
}

class HoopApp extends StatelessWidget {
  const HoopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        HoopPreferences.themeSeed,
        HoopPreferences.english,
      ]),
      builder: (context, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'HOOP.MN',
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: bg,
          colorScheme: ColorScheme.fromSeed(
            seedColor: HoopPreferences.themeSeed.value,
            brightness: Brightness.dark,
          ),
          fontFamily: 'Roboto',
          useMaterial3: true,
        ),
        home: const EntryGate(),
      ),
    );
  }
}

// Demo authentication stays entirely on-device. The entered value is never
// validated, persisted, or sent to a service.
class EntryGate extends StatefulWidget {
  const EntryGate({super.key});

  @override
  State<EntryGate> createState() => _EntryGateState();
}

class _EntryGateState extends State<EntryGate> {
  bool onboarding = false;
  bool signedIn = false;
  bool phoneMode = false;
  bool signUp = false;
  Set<String> selectedTeams = {'Эс Жи Эйпс'};
  Set<String> selectedPlayers = {'Wesley Byron'};
  Set<String> selectedLeagues = {'Үндэсний дээд лиг', '3x3'};
  final contact = TextEditingController();

  @override
  void dispose() {
    contact.dispose();
    super.dispose();
  }

  void continueDemo() => setState(() => onboarding = true);

  @override
  Widget build(BuildContext context) {
    if (signedIn) {
      return MainScreen(
        favoriteTeams: selectedTeams.toList(),
        favoritePlayers: selectedPlayers.toList(),
        favoriteLeagues: selectedLeagues.toList(),
      );
    }
    if (onboarding) {
      return DemoOnboarding(
        onDone: (teams, players, leagues) => setState(() {
          selectedTeams = teams;
          selectedPlayers = players;
          selectedLeagues = leagues;
          signedIn = true;
        }),
      );
    }

    return Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          Positioned(
            top: -72,
            right: -85,
            child: Icon(
              Icons.sports_basketball_rounded,
              size: 285,
              color: Colors.white.withValues(alpha: 0.035),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 22, 22, 28),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 430),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: const Icon(
                              Icons.sports_basketball_rounded,
                              color: bg,
                              size: 25,
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'HOOP.MN',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.1,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 27),
                      Container(
                        height: 148,
                        decoration: BoxDecoration(
                          color: const Color(0xFF111316),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.white12),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CustomPaint(painter: _CourtPainter()),
                            Positioned(
                              left: 20,
                              bottom: 18,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'MONGOLIAN BASKETBALL',
                                    style: TextStyle(
                                      color: Colors.white.withValues(
                                        alpha: 0.65,
                                      ),
                                      fontSize: 9,
                                      letterSpacing: 2.1,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'Тоглолт бүрт ойр.',
                                    style: TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              top: 15,
                              right: 16,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: const Text(
                                  'HOOP · MN',
                                  style: TextStyle(
                                    color: bg,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 27),
                      Text(
                        signUp ? 'Фанатуудтай нэгдээрэй' : 'Тавтай морил',
                        style: const TextStyle(
                          fontSize: 29,
                          height: 1.05,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.8,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Дуртай баг, тоглогч, тэмцээнээ нэг дороос дага.',
                        style: TextStyle(color: muted, fontSize: 13),
                      ),
                      const SizedBox(height: 21),
                      Container(
                        padding: const EdgeInsets.all(17),
                        decoration: BoxDecoration(
                          color: card,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SegmentedButton<bool>(
                              showSelectedIcon: false,
                              segments: const [
                                ButtonSegment(
                                  value: false,
                                  label: Text('И-мэйл'),
                                ),
                                ButtonSegment(value: true, label: Text('Утас')),
                              ],
                              selected: {phoneMode},
                              onSelectionChanged: (value) =>
                                  setState(() => phoneMode = value.first),
                              style: ButtonStyle(
                                foregroundColor:
                                    WidgetStateProperty.resolveWith(
                                      (states) =>
                                          states.contains(WidgetState.selected)
                                          ? bg
                                          : muted,
                                    ),
                                backgroundColor:
                                    WidgetStateProperty.resolveWith(
                                      (states) =>
                                          states.contains(WidgetState.selected)
                                          ? Colors.white
                                          : Colors.transparent,
                                    ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            TextField(
                              controller: contact,
                              keyboardType: phoneMode
                                  ? TextInputType.phone
                                  : TextInputType.emailAddress,
                              style: const TextStyle(fontSize: 14),
                              decoration: InputDecoration(
                                labelText: phoneMode
                                    ? 'Утасны дугаар'
                                    : 'И-мэйл хаяг',
                                hintText: phoneMode
                                    ? '+976 0000 0000'
                                    : 'demo@example.com',
                                prefixIcon: Icon(
                                  phoneMode
                                      ? Icons.phone_outlined
                                      : Icons.mail_outline,
                                  color: muted,
                                  size: 19,
                                ),
                                filled: true,
                                fillColor: const Color(0xFF0D0F12),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 15,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(13),
                                  borderSide: BorderSide.none,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(13),
                                  borderSide: const BorderSide(
                                    color: Colors.white10,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(13),
                                  borderSide: const BorderSide(
                                    color: Colors.white54,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 11),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.lock_outline,
                                  size: 14,
                                  color: muted,
                                ),
                                const SizedBox(width: 7),
                                Expanded(
                                  child: Text(
                                    'Демо хувилбар. Мэдээллийг шалгахгүй, хадгалахгүй, илгээхгүй.',
                                    style: TextStyle(
                                      color: muted.withValues(alpha: 0.9),
                                      fontSize: 10,
                                      height: 1.35,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 49,
                              child: FilledButton(
                                onPressed: continueDemo,
                                style: FilledButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: bg,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      signUp
                                          ? 'ДЕМО БҮРТГЭЛ ҮҮСГЭХ'
                                          : 'ҮРГЭЛЖЛҮҮЛЭХ',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    const Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 17,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 9),
                            OutlinedButton(
                              onPressed: continueDemo,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: const BorderSide(color: Colors.white24),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(13),
                                ),
                              ),
                              child: const Text('Зочин горимоор үзэх'),
                            ),
                            Center(
                              child: TextButton(
                                onPressed: () =>
                                    setState(() => signUp = !signUp),
                                child: Text(
                                  signUp
                                      ? 'Бүртгэлтэй юу? Нэвтрэх'
                                      : 'Шинэ хэрэглэгч үү? Бүртгүүлэх',
                                  style: const TextStyle(
                                    color: muted,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'HOOP.MN · Монголын сагсан бөмбөгийн булан',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF686B72),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CourtPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.10)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final center = Offset(size.width * 0.70, size.height * 0.46);
    canvas.drawCircle(center, 29, paint);
    canvas.drawLine(
      Offset(size.width * 0.70, 0),
      Offset(size.width * 0.70, size.height),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.79,
        size.height * 0.18,
        size.width * 0.19,
        size.height * 0.64,
      ),
      paint,
    );
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(size.width * 0.84, size.height * 0.5),
        width: size.height * 0.78,
        height: size.height * 0.78,
      ),
      -1.35,
      2.7,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class DemoOnboarding extends StatefulWidget {
  final void Function(Set<String>, Set<String>, Set<String>) onDone;
  const DemoOnboarding({super.key, required this.onDone});

  @override
  State<DemoOnboarding> createState() => _DemoOnboardingState();
}

class _DemoOnboardingState extends State<DemoOnboarding> {
  final teams = <String>{'Эс Жи Эйпс'};
  final players = <String>{'Wesley Byron'};
  final leagues = <String>{'Үндэсний дээд лиг', '3x3'};
  static const teamOptions = [
    'Эс Жи Эйпс',
    'Омни Эрдэнэт Майнерс',
    'Дархан Юнайтед',
    'Өмнөговийн Хүлэгүүд',
    'Соно Бродерс',
    'Сэлэнгэ Бодонс',
    'Хаан Шонхорууд',
    'Би Си Эйч НАЙТС',
    'СҮА ТЛЖ Түшиг Багана',
    'Барууны Дайчид',
  ];
  static const playerOptions = [
    'Wesley Byron',
    'Rice Rayvonte',
    'Khalil Ahmad',
  ];
  static const leagueOptions = [
    'Үндэсний дээд лиг',
    'Эмэгтэй дээд лиг',
    'M Хөгжлийн лиг',
    '3x3',
    'FIBA Asia Cup 2029',
    'МСБХ-ны Холбооны цом',
    'Улаанбаатар Кап · өсвөр үе',
    'Сургуулийн лиг',
  ];

  Widget choiceGroup(String title, List<String> values, Set<String> selected) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(title),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: values
                .map(
                  (value) => FilterChip(
                    label: Text(value),
                    avatar: teamLogoFor(value) == null
                        ? null
                        : TeamLogo(team: value, size: 19),
                    selected: selected.contains(value),
                    selectedColor: accent,
                    checkmarkColor: bg,
                    labelStyle: TextStyle(
                      color: selected.contains(value) ? bg : Colors.white,
                      fontWeight: selected.contains(value)
                          ? FontWeight.w800
                          : FontWeight.w500,
                    ),
                    side: BorderSide(
                      color: selected.contains(value)
                          ? Colors.white
                          : Colors.white24,
                    ),
                    onSelected: (checked) => setState(
                      () => checked
                          ? selected.add(value)
                          : selected.remove(value),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: bg,
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'HOOP.MN',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: const LinearProgressIndicator(
              value: 0.7,
              color: accent,
              backgroundColor: card,
              minHeight: 5,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Таны сагсны feed',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          const Text(
            'Дуртай баг, тоглогч, лигээ сонгоод хувийн нүүрээ бүрдүүлээрэй.',
            style: TextStyle(color: muted),
          ),
          choiceGroup('ДУРТАЙ БАГУУД', teamOptions, teams),
          choiceGroup('ДУРТАЙ ТОГЛОГЧИД', playerOptions, players),
          choiceGroup('ДАХИХ ЛИГҮҮД', leagueOptions, leagues),
          const SizedBox(height: 18),
          SizedBox(
            height: 50,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: bg,
              ),
              onPressed: () => widget.onDone(teams, players, leagues),
              child: const Text(
                'МИНИЙ FEED-ИЙГ ҮЗЭХ',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Сонголтууд зөвхөн демо ажиллаж байх хугацаанд хадгалагдана.',
            textAlign: TextAlign.center,
            style: TextStyle(color: muted, fontSize: 10),
          ),
        ],
      ),
    ),
  );
}

class MainScreen extends StatefulWidget {
  final List<String> favoriteTeams;
  final List<String> favoritePlayers;
  final List<String> favoriteLeagues;

  const MainScreen({
    super.key,
    required this.favoriteTeams,
    required this.favoritePlayers,
    required this.favoriteLeagues,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  List<Widget> get pages => [
    HomePage(
      favoriteTeams: widget.favoriteTeams,
      favoritePlayers: widget.favoritePlayers,
      favoriteLeagues: widget.favoriteLeagues,
    ),
    GamesPage(),
    MediaPage(),
    StatsPage(),
    const PickEmPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: selectedIndex, children: pages),
      ),
      floatingActionButton: selectedIndex == 0
          ? FloatingActionButton(
              heroTag: 'hoop-chat-fab',
              tooltip: 'Сагсны туслах нээх',
              backgroundColor: HoopPreferences.themeSeed.value,
              foregroundColor: Colors.white,
              elevation: 7,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HoopChatPage()),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(Icons.chat_bubble_outline_rounded, size: 25),
                  Positioned(
                    top: -3,
                    right: -4,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF8A24),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF1677D2),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF101114),
        indicatorColor: Theme.of(context).colorScheme.primary
            .withValues(alpha: 0.18),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: Icon(
              Icons.home,
              color: Theme.of(context).colorScheme.primary,
            ),
            label: HoopPreferences.english.value ? 'Home' : 'Нүүр',
          ),
          NavigationDestination(
            icon: const Icon(Icons.sports_basketball_outlined),
            selectedIcon: Icon(
              Icons.sports_basketball,
              color: Theme.of(context).colorScheme.primary,
            ),
            label: HoopPreferences.english.value ? 'Games' : 'Тоглолт',
          ),
          NavigationDestination(
            icon: const Icon(Icons.play_circle_outline),
            selectedIcon: Icon(
              Icons.play_circle,
              color: Theme.of(context).colorScheme.primary,
            ),
            label: HoopPreferences.english.value ? 'Media' : 'Медиа',
          ),
          NavigationDestination(
            icon: const Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(
              Icons.bar_chart,
              color: Theme.of(context).colorScheme.primary,
            ),
            label: HoopPreferences.english.value ? 'Stats' : 'Статистик',
          ),
          NavigationDestination(
            icon: const Icon(Icons.emoji_events_outlined),
            selectedIcon: Icon(
              Icons.emoji_events,
              color: Theme.of(context).colorScheme.primary,
            ),
            label: 'Pick’Em',
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: Icon(
              Icons.person,
              color: Theme.of(context).colorScheme.primary,
            ),
            label: HoopPreferences.english.value ? 'Profile' : 'Профайл',
          ),
        ],
      ),
    );
  }
}

// ================= COMMON WIDGETS =================

class SectionTitle extends StatelessWidget {
  final String title;
  final String? action;

  const SectionTitle(this.title, {super.key, this.action});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11, top: 22),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.5,
            ),
          ),
          if (action != null)
            Text(action!, style: const TextStyle(color: accent, fontSize: 12)),
        ],
      ),
    );
  }
}

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
      ),
      child: child,
    );
  }
}

class TeamLogo extends StatelessWidget {
  final String team;
  final double size;

  const TeamLogo({super.key, required this.team, this.size = 38});

  @override
  Widget build(BuildContext context) {
    final path = teamLogoFor(team);
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: path == null
          ? _TeamMonogram(team: team, size: size)
          : Image.asset(
              path,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => _TeamMonogram(team: team, size: size),
            ),
    );
  }
}

class _TeamMonogram extends StatelessWidget {
  final String team;
  final double size;
  const _TeamMonogram({required this.team, required this.size});

  @override
  Widget build(BuildContext context) {
    final parts = team.trim().split(RegExp(r'\s+'));
    final mark = parts
        .take(2)
        .map((part) => part.characters.first)
        .join()
        .toUpperCase();
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFF17191D),
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF42454B), width: 1.4),
      ),
      child: Text(
        mark,
        maxLines: 1,
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.27,
          fontWeight: FontWeight.w900,
          letterSpacing: -0.3,
        ),
      ),
    );
  }
}

class LeagueMark extends StatelessWidget {
  final String image;
  final String label;
  final Color accent;
  const LeagueMark({
    super.key,
    required this.image,
    required this.label,
    this.accent = const Color(0xFFF4F4F5),
  });

  @override
  Widget build(BuildContext context) => Container(
    width: 50,
    height: 50,
    padding: const EdgeInsets.all(6),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Image.asset(
      image,
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) => Center(
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: accent,
            fontWeight: FontWeight.w900,
            fontSize: 11,
          ),
        ),
      ),
    ),
  );
}

class CompetitionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? image;
  final String mark;
  final Color accent;
  final VoidCallback onTap;

  const CompetitionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.mark,
    required this.onTap,
    this.image,
    this.accent = const Color(0xFFF4F4F5),
  });

  @override
  Widget build(BuildContext context) => Material(
    color: card,
    borderRadius: BorderRadius.circular(16),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 205,
        height: 104,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
        ),
        child: Row(
          children: [
            if (image != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: Container(
                  width: 52,
                  height: 52,
                  color: Colors.white,
                  padding: const EdgeInsets.all(5),
                  child: Image.asset(
                    image!,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => Center(
                      child: Text(
                        mark,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF17191D),
                          fontSize: 10,
                          height: 1.0,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            else
              Container(
                width: 52,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  gradient: LinearGradient(
                    colors: [accent, accent.withValues(alpha: 0.55)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Text(
                  mark,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.15,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: muted, fontSize: 9),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class CourtArtwork extends StatelessWidget {
  const CourtArtwork({super.key});

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      const DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF24272C), Color(0xFF101114), Color(0xFF090A0C)],
          ),
        ),
      ),
      CustomPaint(painter: _CourtPainter()),
      Align(
        alignment: const Alignment(0.53, -0.15),
        child: Icon(
          Icons.sports_basketball_rounded,
          size: 68,
          color: Colors.white.withValues(alpha: 0.23),
        ),
      ),
      const Positioned(
        top: 14,
        left: 15,
        child: Text(
          'HOOP  /  MONGOLIA',
          style: TextStyle(
            color: Color(0xFFB8BBC1),
            fontSize: 9,
            letterSpacing: 2,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    ],
  );
}

class PhotoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;
  final double height;

  const PhotoCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    this.height = 185,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(color: card),
            Image.asset(
              image,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const CourtArtwork(),
            ),
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xDD000000)],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subtitle.toUpperCase(),
                    style: const TextStyle(
                      color: accent,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void openFeature(
  BuildContext context,
  String title,
  String description,
  List<String> items,
) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) =>
          FeaturePage(title: title, description: description, items: items),
    ),
  );
}

// ================= HOME =================

class HomePage extends StatelessWidget {
  final List<String> favoriteTeams;
  final List<String> favoritePlayers;
  final List<String> favoriteLeagues;

  const HomePage({
    super.key,
    required this.favoriteTeams,
    required this.favoritePlayers,
    required this.favoriteLeagues,
  });

  @override
  Widget build(BuildContext context) {
    final teams = favoriteTeams.isEmpty ? ['Эс Жи Эйпс'] : favoriteTeams;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 96),
      children: [
        Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFF111316),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white24),
              ),
              padding: const EdgeInsets.all(5),
              child: Image.asset(
                'assets/leagues/mba_logo.png',
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const Icon(
                  Icons.sports_basketball_rounded,
                  color: bg,
                  size: 25,
                ),
              ),
            ),
            const SizedBox(width: 9),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'HOOP.MN',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.2,
                  ),
                ),
                Text(
                  'МОНГОЛЫН САГС',
                  style: TextStyle(
                    color: muted,
                    fontSize: 8,
                    letterSpacing: 1.4,
                  ),
                ),
              ],
            ),
            const Spacer(),
            IconButton(
              tooltip: 'Хайх',
              onPressed: () => openFeature(
                context,
                'Хайлт',
                'Баг, тоглогч, лиг хайх',
                ['Багууд', 'Тоглогчид', 'Тэмцээнүүд'],
              ),
              icon: const Icon(Icons.search_rounded),
            ),
          ],
        ),
        const SizedBox(height: 15),
        const DemoDataBanner(),
        const SectionTitle('ОНЦЛОХ · 3X3'),
        const PhotoCard(
          title: 'Монголын 3x3 · Зайсан Дэлхийн Их Дуулга',
          subtitle: 'МСБХ · highlight · 2026.11.18',
          height: 210,
          image: 'assets/events/fiba_3x3_zaisan.jpg',
        ),
        const SectionTitle('ТАНЫ БАГУУД'),
        SizedBox(
          height: 92,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: teams.take(8).length,
            separatorBuilder: (_, _) => const SizedBox(width: 9),
            itemBuilder: (context, index) {
              final team = teams[index];
              return Container(
                width: 84,
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 7),
                decoration: BoxDecoration(
                  color: card,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TeamLogo(team: team, size: 42),
                    const SizedBox(height: 6),
                    Text(
                      team,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SectionTitle('ДАРААГИЙН ТОГЛОЛТ', action: 'Бүгд'),
        const Text(
          'МСБХ · 2026.11.26 · хуваарийн snapshot',
          style: TextStyle(color: muted, fontSize: 10),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 172,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              FixtureCard(
                home: 'ПиЖей Академи',
                away: 'Улаанбаатар Гарди',
                time: '08:00',
              ),
              FixtureCard(
                home: 'Старс',
                away: 'Улаанбаатар Харцага',
                time: '09:40',
              ),
              FixtureCard(
                home: 'Хомэн Дивас',
                away: 'Баянгол Амазонс',
                time: '11:20',
              ),
              FixtureCard(
                home: 'Хөвсгөл Капитан',
                away: 'ISJ Хангарьд',
                time: '13:00',
              ),
            ],
          ),
        ),
        const SectionTitle('ҮНДЭСНИЙ ДЭЭД ЛИГ', action: 'БҮХ ХҮСНЭГТ'),
        const CompactStandings(),
        const SectionTitle('ОНООНЫ ЛИДЕРҮҮД'),
        SizedBox(
          height: 218,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              PlayerSpotlightCard(
                name: 'Wesley Byron',
                team: 'Хаан Шонхорууд',
                ppg: '29.9',
                portrait: 'assets/players/wesley_byron.jpg',
              ),
              PlayerSpotlightCard(
                name: 'Rice Rayvonte',
                team: 'Дархан Юнайтед',
                ppg: '24.5',
                portrait: 'assets/players/rice_rayvonte.jpg',
              ),
              PlayerSpotlightCard(
                name: 'Khalil Ahmad',
                team: 'Омни Эрдэнэт Майнерс',
                ppg: '23.8',
                portrait: 'assets/players/khalil_ahmad.jpg',
              ),
            ],
          ),
        ),
        const SectionTitle('ШИЛДЭГ ТОЙМУУД'),
        SizedBox(
          height: 160,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              SizedBox(
                width: 260,
                child: PhotoCard(
                  title: 'Аравт 61 — 89 Yuna Goldenstars',
                  subtitle: 'ТОГЛОЛТЫН ТОЙМ · 2026.11.06',
                  height: 160,
                  image: 'assets/events/league_highlight_aravt.jpg',
                ),
              ),
              SizedBox(
                width: 260,
                child: PhotoCard(
                  title: 'Erdenet Pirates 75 — 71 Panthers',
                  subtitle: 'ТОГЛОЛТЫН ТОЙМ · 2026.11.06',
                  height: 160,
                  image: 'assets/events/league_highlight_pirates.jpg',
                ),
              ),
              SizedBox(
                width: 260,
                child: PhotoCard(
                  title: 'Western Warriors 83 — 92 SG Apes',
                  subtitle: 'ТОГЛОЛТЫН ТОЙМ · 2026.11.06',
                  height: 160,
                  image: 'assets/events/league_highlight_warriors.jpg',
                ),
              ),
            ],
          ),
        ),
        const SectionTitle('САГСНЫ БУЛАН'),
        FeatureTile(
          icon: Icons.compare_arrows_rounded,
          title: 'Тоглогч харьцуулах',
          subtitle: 'Оноо · самбар · дамжуулалт',
          onTap: () => openFeature(
            context,
            'Тоглогч харьцуулах',
            'Монгол тоглогчдын үзүүлэлтийн демо',
            [
              'Wesley Byron vs Rice Rayvonte',
              'Оноо · самбар · дамжуулалт',
              'Шидэлтийн хувь',
            ],
          ),
        ),
        const SectionTitle('ЗАЛУУЧУУДЫН ТЭМЦЭЭН'),
        const YouthTournamentPreview(),
        SourceNote(
          text:
              'Багийн лого, тоглогчийн зураг, хүснэгт, highlight: МСБХ-ны албан сайт · шалгасан $checkedDate.',
        ),
        const SizedBox(height: 14),
      ],
    );
  }
}

class CompactStandings extends StatelessWidget {
  const CompactStandings({super.key});

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.fromLTRB(13, 7, 13, 7),
    child: Column(
      children: [
        for (final row in StandingsCard.rows.take(5))
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                SizedBox(
                  width: 22,
                  child: Text(
                    row[0],
                    style: const TextStyle(
                      color: muted,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                TeamLogo(team: row[1], size: 30),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    row[1],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  '${row[3]} Х · ${row[4]} ХД',
                  style: const TextStyle(
                    fontSize: 10,
                    color: muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}

class FeedChip extends StatelessWidget {
  final String label;
  final bool active;

  const FeedChip(this.label, this.active, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: active ? accent : card,
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: active ? Colors.white : muted,
        ),
      ),
    );
  }
}

// ================= LIVE GAME =================

class LiveGameCard extends StatelessWidget {
  const LiveGameCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          const Row(
            children: [
              Icon(Icons.circle, color: accent, size: 9),
              SizedBox(width: 7),
              Text(
                'DEMO',
                style: TextStyle(
                  color: accent,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
              Spacer(),
              Text(
                'Q3  •  ЖИШЭЭ',
                style: TextStyle(color: muted, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const TeamScore(name: 'Хаан Шонхорууд', score: '68'),
              const Text('-', style: TextStyle(color: muted, fontSize: 22)),
              const TeamScore(name: 'Дархан Юнайтед', score: '64'),
            ],
          ),
          const Divider(height: 30, color: Colors.white12),
          const PossessionIndicator(),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'АЛДАА 3',
                style: TextStyle(color: muted, fontSize: 9),
              ),
              const Text(
                'АЛДАА 4',
                style: TextStyle(color: muted, fontSize: 9),
              ),
            ],
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => openFeature(
                context,
                'Тоглолтын төв · жишээ',
                'Демо оноо, тоглолтын явц · live холболтгүй',
                [
                  'Жишээ онооны самбар',
                  'Үеийн статистик',
                  'Тоглогчдын үзүүлэлт',
                  'Тоглолтын явц',
                ],
              ),
              child: const Text('ТОГЛОЛТЫН ДЭЛГЭРЭНГҮЙ'),
            ),
          ),
        ],
      ),
    );
  }
}

class TeamScore extends StatelessWidget {
  final String name;
  final String score;

  const TeamScore({super.key, required this.name, required this.score});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TeamLogo(team: name, size: 46),
        const SizedBox(height: 7),
        Text(name, style: const TextStyle(color: muted, fontSize: 11)),
        const SizedBox(height: 5),
        Text(
          score,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
        ),
      ],
    );
  }
}

// ================= GAMES =================

class GamesPage extends StatelessWidget {
  const GamesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 26),
      children: [
        const PageHeading('Тоглолтууд', 'Хуваарь · үр дүн · тэмцээн'),
        const DemoDataBanner(),
        const SectionTitle('ТОГЛОЛТЫН ТӨВ · ЖИШЭЭ'),
        const LiveGameCard(),
        const SectionTitle('СҮҮЛИЙН ҮР ДҮН · 11/22'),
        const ResultCard(
          home: 'Sukhbaatar One Dream',
          away: 'Human Warriors',
          homeScore: '82',
          awayScore: '79',
        ),
        const ResultCard(
          home: 'Erkhet Tegri',
          away: 'ISJ Khangarid',
          homeScore: '59',
          awayScore: '57',
        ),
        const ResultCard(
          home: 'ON-TWINS Ondilt',
          away: 'Bishrelt Metal',
          homeScore: '74',
          awayScore: '82',
        ),
        const ResultCard(
          home: 'Baganuur Tulnuud',
          away: 'Darkhan United',
          homeScore: '45',
          awayScore: '66',
        ),
        const SectionTitle('ДАРААГИЙН ТОГЛОЛТ · 11/26'),
        SizedBox(
          height: 172,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              FixtureCard(
                home: 'ПиЖей Академи',
                away: 'Улаанбаатар Гарди',
                time: '08:00',
              ),
              FixtureCard(
                home: 'Старс',
                away: 'Улаанбаатар Харцага',
                time: '09:40',
              ),
              FixtureCard(
                home: 'Хомэн Дивас',
                away: 'Баянгол Амазонс',
                time: '11:20',
              ),
              FixtureCard(
                home: 'Хөвсгөл Капитан',
                away: 'ISJ Хангарьд',
                time: '13:00',
              ),
              FixtureCard(
                home: 'Налайх Бизон',
                away: 'Ундарга Найтс',
                time: '14:40',
              ),
            ],
          ),
        ),
        const SourceNote(
          text:
              'Үр дүн, хуваарь: МСБХ · шалгасан $checkedDate · шинэ мэдээллийг албан эх сурвалжаас нягтал.',
        ),
        const SectionTitle('ТЭМЦЭЭНҮҮД'),
        FeatureTile(
          icon: Icons.sports_basketball_rounded,
          title: 'Үндэсний дээд лиг',
          subtitle: '2026–27 · хүснэгт · багууд',
          onTap: () => openFeature(
            context,
            'Үндэсний дээд лиг',
            'МСБХ-ны 2026–27 улирлын snapshot',
            ['Хүснэгт', 'Тоглолтын хуваарь', 'Багууд', 'Тоглогчдын статистик'],
          ),
        ),
        FeatureTile(
          icon: Icons.public_rounded,
          title: 'FIBA Asia Cup 2029',
          subtitle: 'Монголын шигшээ · урьдчилсан шат',
          onTap: () => openFeature(
            context,
            'FIBA Asia Cup 2029',
            'Монголын шигшээ багийн тэмцээний булан',
            ['Хуваарь', 'Бүрэлдэхүүн', 'Шигшээ багийн мэдээ'],
          ),
        ),
        FeatureTile(
          icon: Icons.flash_on_rounded,
          title: 'Монголын 3x3',
          subtitle: 'FIBA 3x3 · олон улсын тэмцээн',
          onTap: () => openFeature(
            context,
            '3x3 тэмцээн',
            'Монголын 3x3 шигшээ багийн тэмцээнүүд',
            ['FIBA 3x3 World Tour', 'Asia Cup 2027', 'Шигшээ баг'],
          ),
        ),
        FeatureTile(
          icon: Icons.school_outlined,
          title: 'Өсвөр үе · сургуулийн сагс',
          subtitle: 'Улаанбаатар Кап 2026–27 · хуваарь, хүснэгт',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const YouthTournamentsPage()),
          ),
        ),
      ],
    );
  }
}

class ResultCard extends StatelessWidget {
  final String home;
  final String away;
  final String homeScore;
  final String awayScore;

  const ResultCard({
    super.key,
    required this.home,
    required this.away,
    required this.homeScore,
    required this.awayScore,
  });

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: card,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
    ),
    child: Column(
      children: [
        const Row(
          children: [
            Icon(Icons.check_circle, color: muted, size: 13),
            SizedBox(width: 6),
            Text(
              'ДУУССАН · 11/22',
              style: TextStyle(
                color: muted,
                fontSize: 9,
                fontWeight: FontWeight.w800,
              ),
            ),
            Spacer(),
            Text('МСБХ', style: TextStyle(color: muted, fontSize: 9)),
          ],
        ),
        const SizedBox(height: 11),
        _line(home, homeScore),
        const SizedBox(height: 9),
        _line(away, awayScore),
      ],
    ),
  );

  Widget _line(String team, String score) => Row(
    children: [
      TeamLogo(team: team, size: 30),
      const SizedBox(width: 9),
      Expanded(
        child: Text(
          team,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
        ),
      ),
      Text(
        score,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w900,
          fontFeatures: [FontFeature.tabularFigures()],
        ),
      ),
    ],
  );
}

class MatchRow extends StatelessWidget {
  final String league;
  final String first;
  final String second;
  final String time;

  const MatchRow(this.league, this.first, this.second, this.time, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(league, style: const TextStyle(color: accent, fontSize: 10)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  first,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const Text('VS', style: TextStyle(color: accent)),
              Expanded(
                child: Text(
                  second,
                  textAlign: TextAlign.end,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(time, style: const TextStyle(color: muted, fontSize: 11)),
        ],
      ),
    );
  }
}

class FixtureCard extends StatelessWidget {
  final String home;
  final String away;
  final String time;

  const FixtureCard({
    super.key,
    required this.home,
    required this.away,
    required this.time,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: 244,
    margin: const EdgeInsets.only(right: 12),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: card,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: accent.withValues(alpha: 0.25)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'ТОВЛОСОН · МСБХ',
              style: TextStyle(
                color: accent,
                fontWeight: FontWeight.w800,
                fontSize: 9,
              ),
            ),
            Text('11/26 · Пүрэв', style: TextStyle(color: muted, fontSize: 10)),
          ],
        ),
        const Spacer(),
        _fixtureTeam(home),
        const SizedBox(height: 8),
        _fixtureTeam(away),
        const Spacer(),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFF202226),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                time,
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'MCU · МСБХ',
              style: TextStyle(color: muted, fontSize: 9),
            ),
          ],
        ),
      ],
    ),
  );

  Widget _fixtureTeam(String name) => Row(
    children: [
      TeamLogo(team: name, size: 30),
      const SizedBox(width: 9),
      Expanded(
        child: Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
        ),
      ),
    ],
  );
}

class StandingsCard extends StatelessWidget {
  const StandingsCard({super.key});

  static const rows = [
    ['1', 'Эс Жи Эйпс', '16', '13', '3', '.813'],
    ['2', 'Омни Эрдэнэт Майнерс', '17', '13', '4', '.765'],
    ['3', 'Дархан Юнайтед', '16', '12', '4', '.750'],
    ['4', 'Өмнөговийн Хүлэгүүд', '16', '9', '7', '.563'],
    ['5', 'Соно Бродерс', '16', '7', '9', '.438'],
    ['6', 'Сэлэнгэ Бодонс', '17', '7', '10', '.412'],
    ['7', 'Хаан Шонхорууд', '17', '6', '11', '.353'],
    ['8', 'Би Си Эйч НАЙТС', '17', '6', '11', '.353'],
    ['9', 'СҮА ТЛЖ Түшиг Багана', '17', '5', '12', '.294'],
    ['10', 'Барууны Дайчид', '17', '5', '12', '.294'],
  ];

  @override
  Widget build(BuildContext context) => AppCard(
    padding: EdgeInsets.zero,
    child: Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(13, 13, 13, 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'БАГ',
                  style: TextStyle(
                    color: muted,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              SizedBox(
                width: 32,
                child: Text(
                  'Т',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: muted, fontSize: 9),
                ),
              ),
              SizedBox(
                width: 32,
                child: Text(
                  'Х',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: muted, fontSize: 9),
                ),
              ),
              SizedBox(
                width: 32,
                child: Text(
                  'ХГ',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: muted, fontSize: 9),
                ),
              ),
              SizedBox(
                width: 32,
                child: Text(
                  'О',
                  textAlign: TextAlign.right,
                  style: TextStyle(color: muted, fontSize: 9),
                ),
              ),
            ],
          ),
        ),
        for (final row in rows)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0xFF3A3D43))),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 20,
                  child: Text(
                    row[0],
                    style: const TextStyle(
                      color: accent,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                TeamLogo(team: row[1], size: 25),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    row[1],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                for (final value in row.skip(2))
                  SizedBox(
                    width: 32,
                    child: Text(
                      value,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 10, color: muted),
                    ),
                  ),
              ],
            ),
          ),
      ],
    ),
  );
}

class PlayerStatRow extends StatelessWidget {
  final String name;
  final String team;
  final String ppg;
  final String rpg;
  final String apg;
  final String? portrait;

  const PlayerStatRow({
    super.key,
    required this.name,
    required this.team,
    required this.ppg,
    required this.rpg,
    required this.apg,
    this.portrait,
  });

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
    child: Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(11),
            child: Container(
            width: 48,
            height: 58,
            color: const Color(0xFF202226),
            child: portrait == null
                ? const Icon(Icons.person, color: accent, size: 25)
                : Image.asset(
                    portrait!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        const Icon(Icons.person, color: accent, size: 25),
                  ),
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
              Text(team, style: const TextStyle(color: muted, fontSize: 9)),
            ],
          ),
        ),
        _miniStat('PPG', ppg),
      ],
    ),
  );

  Widget _miniStat(String label, String value) => Padding(
    padding: const EdgeInsets.only(left: 10),
    child: Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
        ),
        Text(label, style: const TextStyle(color: muted, fontSize: 7)),
      ],
    ),
  );
}

class PlayerPortraitFallback extends StatelessWidget {
  final String name;
  final String team;
  const PlayerPortraitFallback({
    super.key,
    required this.name,
    required this.team,
  });

  @override
  Widget build(BuildContext context) {
    final initials = name
        .trim()
        .split(RegExp(r'\s+'))
        .take(2)
        .map((part) => part.characters.first)
        .join()
        .toUpperCase();
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF303238), Color(0xFF15171B), Color(0xFF0C0D0F)],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            right: -22,
            top: -24,
            child: Icon(
              Icons.sports_basketball,
              size: 115,
              color: Colors.white.withValues(alpha: 0.07),
            ),
          ),
          Align(
            alignment: const Alignment(0, -0.1),
            child: Container(
              width: 76,
              height: 76,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
                border: Border.all(color: Colors.white24, width: 1.5),
              ),
              child: Text(
                initials,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          Positioned(
            left: 8,
            bottom: 8,
            child: Text(
              team.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 7,
                letterSpacing: 0.6,
                color: Color(0xFFD0D1D4),
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PlayerSpotlightCard extends StatelessWidget {
  final String name;
  final String team;
  final String ppg;
  final String portrait;

  const PlayerSpotlightCard({
    super.key,
    required this.name,
    required this.team,
    required this.ppg,
    required this.portrait,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: 145,
    margin: const EdgeInsets.only(right: 11),
    decoration: BoxDecoration(
      color: card,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 132,
            width: double.infinity,
            child: Image.asset(
              portrait,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) =>
                  PlayerPortraitFallback(name: name, team: team),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 9),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    TeamLogo(team: team, size: 19),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        team,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: muted, fontSize: 8),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                Text(
                  '$ppg PPG',
                  style: const TextStyle(
                    color: accent,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

// ================= MEDIA =================

class MediaPage extends StatelessWidget {
  const MediaPage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
    children: [
      const PageHeading('Медиа', 'Монголын сагсны зураг · тоглолтын тойм'),
      const DemoDataBanner(),
      const SectionTitle('3X3 · ОЛОН УЛСЫН ТЭМЦЭЭН'),
      const PhotoCard(
        title: 'FIBA 3x3 Зайсан Дэлхийн Их Дуулга',
        subtitle: 'МСБХ · 2026.11.18',
        height: 220,
        image: 'assets/events/fiba_3x3_zaisan.jpg',
      ),
      const SectionTitle('ҮНДЭСНИЙ ЛИГ · ТОГЛОЛТЫН ТОЙМ'),
      const PhotoCard(
        title: 'Аравт 61 — 89 Yuna Goldenstars',
        subtitle: 'ТОГЛОЛТЫН ТОЙМ · 2026.11.06',
        height: 180,
        image: 'assets/events/league_highlight_aravt.jpg',
      ),
      const SizedBox(height: 12),
      const PhotoCard(
        title: 'Erdenet Pirates 75 — 71 Panthers',
        subtitle: 'ТОГЛОЛТЫН ТОЙМ · 2026.11.06',
        height: 180,
        image: 'assets/events/league_highlight_pirates.jpg',
      ),
      const SizedBox(height: 12),
      const PhotoCard(
        title: 'Western Warriors 83 — 92 SG Apes',
        subtitle: 'ТОГЛОЛТЫН ТОЙМ · 2026.11.06',
        height: 180,
        image: 'assets/events/league_highlight_warriors.jpg',
      ),
      const SourceNote(
        text: 'Зураг ба гарчиг: МСБХ-ны албан ёсны медиа хэсгээс. Видео тоглуулах холбоос demo хувилбарт холбогдоогүй.',
      ),
      const SectionTitle('БУСАД МЭДЭЭ'),
      FeatureTile(
        icon: Icons.flag_outlined,
        title: 'Монголын шигшээ баг',
        subtitle: 'FIBA цонх · тэмцээн · бүрэлдэхүүн',
        onTap: () => openFeature(
          context,
          'Монголын шигшээ баг',
          'МСБХ, FIBA тэмцээний мэдээний булан',
          ['Хуваарь', 'Бүрэлдэхүүн', 'Тоглолтын үр дүн'],
        ),
      ),
      FeatureTile(
        icon: Icons.search_rounded,
        title: 'Баг, тоглогч хайх',
        subtitle: 'Баг · тоглогч · тэмцээн',
        onTap: () => openFeature(
          context,
          'Хайлт',
          'Монголын сагсан бөмбөгийн демо хайлт',
          ['Багууд', 'Тоглогчид', 'Мэдээ'],
        ),
      ),
    ],
  );
}

// ================= STATS & ANALYTICS =================

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const PageHeading('Статистик', 'МСБХ · үндэсний дээд лиг'),
        const DemoDataBanner(),
        const SectionTitle('СТАТИСТИКИЙН ДЕМО ЖИШЭЭ'),
        const Row(
          children: [
            Expanded(child: StatBox('91.3', 'ОНОО')),
            SizedBox(width: 10),
            Expanded(child: StatBox('47.8%', 'FG')),
            SizedBox(width: 10),
            Expanded(child: StatBox('32.3%', '3P')),
          ],
        ),
        const SourceNote(
          text: 'Дараах багийн дундаж ба шидэлтийн хувь нь дизайны жишээ. Албан хүснэгтийн багийн байр, хожил-хожигдлыг доороос үзнэ үү.',
        ),
        const SectionTitle('ТОГЛОГЧ ХАРЬЦУУЛАХ'),
        AppCard(
          child: Column(
            children: [
              const Icon(Icons.compare_arrows, size: 35, color: accent),
              const SizedBox(height: 10),
              const Text(
                'ТОГЛОГЧ ХАРЬЦУУЛАЛТ',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
              ),
              const SizedBox(height: 8),
              const Text(
                'Хоёр тоглогчийн статистик, амжилтыг харьцуул.',
                textAlign: TextAlign.center,
                style: TextStyle(color: muted, fontSize: 12),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: accent),
                  onPressed: () => openFeature(
                    context,
                    'Тоглогч харьцуулах',
                    'Монгол тоглогчдын жишээ үзүүлэлт',
                    [
                      'Э. Дөлгөөн vs Б. Одбаяр',
                      'Оноо',
                      'Самбар',
                      'Дамжуулалт',
                      'Шидэлтийн хувь',
                      'Карьерын амжилт',
                    ],
                  ),
                  child: const Text('ХАРЬЦУУЛАХ'),
                ),
              ),
            ],
          ),
        ),
        const SectionTitle('САГСНЫ АНАЛИТИК'),
        const AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ШИДЭЛТИЙН ҮЗҮҮЛЭЛТ · ЖИШЭЭ',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              PerformanceBar('2PT', 0.72),
              PerformanceBar('3PT', 0.43),
              PerformanceBar('FT', 0.85),
            ],
          ),
        ),
        const SectionTitle('ҮНДЭСНИЙ ДЭЭД ЛИГ · ХҮСНЭГТ'),
        const StandingsCard(),
        const SourceNote(
          text:
              'МСБХ · 2026–27 улирал · шалгасан $checkedDate · автоматаар шинэчлэгдэхгүй',
        ),
        const SectionTitle('ЛИГИЙН ОНООНЫ ТЭРГҮҮЛЭГЧИД'),
        const PlayerStatRow(
          name: 'Wesley Byron',
          team: 'Хаан Шонхорууд',
          ppg: '29.9',
          rpg: '—',
          apg: '—',
          portrait: 'assets/players/wesley_byron.jpg',
        ),
        const PlayerStatRow(
          name: 'Rice Rayvonte',
          team: 'Дархан Юнайтед',
          ppg: '24.5',
          rpg: '—',
          apg: '—',
          portrait: 'assets/players/rice_rayvonte.jpg',
        ),
        const SectionTitle('НЭМЭЛТ СТАТИСТИК'),
        FeatureTile(
          icon: Icons.person_search,
          title: 'Тоглогчийн паспорт',
          subtitle: 'Карьер · улирлын үзүүлэлт · амжилт',
          onTap: () => openFeature(
            context,
            'Player Passport',
            'Basketball player profile',
            ['Career History', 'Season Stats', 'Team History', 'Awards'],
          ),
        ),
        FeatureTile(
          icon: Icons.leaderboard,
          title: 'League Standings',
          subtitle: 'Багуудын хүснэгт',
          onTap: () => openFeature(
            context,
            'League Standings',
            'League rankings',
            ['Team Rankings', 'Wins', 'Losses', 'Points'],
          ),
        ),
        FeatureTile(
          icon: Icons.insights,
          title: 'Advanced Analytics',
          subtitle: 'Shot charts болон season progress',
          onTap: () => openFeature(
            context,
            'Advanced Analytics',
            'Detailed basketball analytics',
            ['Shot Chart', 'Game Statistics', 'Season Progress'],
          ),
        ),
      ],
    );
  }
}

class StatBox extends StatelessWidget {
  final String value;
  final String label;

  const StatBox(this.value, this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: accent,
            ),
          ),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontSize: 10, color: muted)),
        ],
      ),
    );
  }
}

class PerformanceBar extends StatelessWidget {
  final String label;
  final double value;

  const PerformanceBar(this.label, this.value, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text(label, style: const TextStyle(color: muted)),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 8,
                backgroundColor: Colors.white12,
                color: accent,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text('${(value * 100).round()}%'),
        ],
      ),
    );
  }
}

class YouthTournamentsPage extends StatelessWidget {
  const YouthTournamentsPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Өсвөрийн тэмцээн')),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        Container(
          height: 180,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            image: const DecorationImage(
              image: AssetImage('assets/events/chat_court.jpeg'),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Color(0x99090A0C),
                BlendMode.darken,
              ),
            ),
          ),
          child: Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'HOOP · NEXT GEN',
                      style: TextStyle(
                        color: Color(0xFF79B9FF),
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.3,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Залуу тоглогчдын талбай',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      '5x5 · 3x3 · сургуулийн лиг',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Basketball3D(size: 88),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const SectionTitle('ҮРГЭЛЖИЛЖ БУЙ УЛААНБААТАР КАП'),
        const YouthTournamentCard(
          title: 'Улаанбаатар Кап 2026–2027',
          status: 'УЛИРАЛ ЯВАГДАЖ БАЙНА',
          subtitle: '2026.10.10 – 2027.04.30 · Сагсан бөмбөг, волейбол',
          detail: 'Сурагчдын бага, дунд, ахлах насны ангилалтай. Дөрвөн үе шаттай; Лиг 1-ийн тоглолтууд 10-р сарын 10-нд эхэлсэн.',
        ),
        const SizedBox(height: 10),
        const YouthTournamentCard(
          title: 'Дараагийн зарлагдсан тоглолт',
          status: '11.29 · 10:45',
          subtitle: '9-р сургууль – 104-р сургууль',
          detail: 'Улаанбаатар Кап · сагсан бөмбөг · ахлах эрэгтэй, 2-р лиг. Msports-ийн хуваарийн жагсаалтад байгаа тул эхлэх цаг өөрчлөгдөж болзошгүй.',
        ),
        const SizedBox(height: 10),
        const YouthTournamentCard(
          title: 'Лиг 1 · сүүлийн нийтэлсэн хүснэгт',
          status: 'SNAPSHOT · 11.10',
          subtitle:
              '111-р сургууль · Гүн Галуутай · 45-р сургууль · 152-р сургууль',
          detail: 'Эрэгтэй A бүсэд 111-р сургууль 6–0; B бүсэд Гүн Галуутай 6–0; C бүсэд 45-р сургууль 5–1; D бүсэд 152-р сургууль 6–0. Энэ нь 11-р сарын 10-ны нийтлэлийн үзүүлэлт.',
        ),
        const SizedBox(height: 10),
        const YouthTournamentCard(
          title: 'Монголын өсвөрийн 3x3 шигшээ',
          status: 'ДУУССАН · 10.31–11.13',
          subtitle: 'Dakar 2026 · Өсвөрийн олимп · 3x3',
          detail: 'Монголын 3x3 өсвөрийн шигшээний бүрэлдэхүүн, тоглолтын мэдээллийг МСБХ 11-р сарын 3-нд нийтэлсэн. Олимпын наадам 11-р сарын 13-нд дууссан; шинэ тоглолт хүлээгдээгүй.',
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white10),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ЭХ СУРВАЛЖ',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900),
              ),
              SizedBox(height: 7),
              Text(
                'Msports.mn · Улаанбаатар Кап 2026–27 хуваарь, тоглолт, хүснэгт\nМСБХ · mongolia.basketball · өсвөрийн шигшээний мэдээ, Facebook highlights\nНийслэлийн БТСГ · тэмцээний мэдээлэл',
                style: TextStyle(color: muted, fontSize: 10, height: 1.5),
              ),
              SizedBox(height: 8),
              Text(
                'Мэдээллийг 2026.11.25-нд нягталсан. Шинэчлэл автоматаар хийгдэхгүй.',
                style: TextStyle(color: muted, fontSize: 10, height: 1.4),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class YouthTournamentCard extends StatelessWidget {
  final String title, status, subtitle, detail;
  const YouthTournamentCard({
    super.key,
    required this.title,
    required this.status,
    required this.subtitle,
    required this.detail,
  });
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: const Color(0xE815171B),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: Colors.white.withValues(alpha: .09)),
      boxShadow: const [
        BoxShadow(color: Colors.black26, blurRadius: 14, offset: Offset(0, 6)),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF193554),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                status,
                style: const TextStyle(
                  color: Color(0xFF9CCBFF),
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 9),
        Text(
          subtitle,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          detail,
          style: const TextStyle(color: muted, fontSize: 11, height: 1.4),
        ),
      ],
    ),
  );
}

class YouthTournamentPreview extends StatelessWidget {
  const YouthTournamentPreview({super.key});
  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(18),
    onTap: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const YouthTournamentsPage()),
    ),
    child: Container(
      height: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        image: const DecorationImage(
          image: AssetImage('assets/events/chat_court.jpeg'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Color(0x99090A0C), BlendMode.darken),
        ),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Улаанбаатар Кап 2026–27',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                ),
                SizedBox(height: 5),
                Text(
                  'Өсвөрийн лиг · хуваарь · хүснэгт',
                  style: TextStyle(color: Colors.white70, fontSize: 11),
                ),
                SizedBox(height: 10),
                Text(
                  'МЭДЭЭЛЭЛ ҮЗЭХ  →',
                  style: TextStyle(
                    color: Color(0xFF9CCBFF),
                    fontWeight: FontWeight.w900,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          const Basketball3D(size: 68),
        ],
      ),
    ),
  );
}

class Basketball3D extends StatelessWidget {
  final double size;
  const Basketball3D({super.key, this.size = 72});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: size,
    height: size,
    child: CustomPaint(painter: _BasketballPainter()),
  );
}

class _BasketballPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * .43;
    canvas.drawCircle(
      center.translate(0, size.height * .055),
      radius * 1.08,
      Paint()
        ..color = Colors.black.withValues(alpha: .42)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
    );
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-.34, -.42),
          radius: 1.1,
          colors: [
            Color(0xFFFFD17A),
            Color(0xFFFF8A24),
            Color(0xFFE95A13),
            Color(0xFF702508),
          ],
          stops: [0, .34, .72, 1],
        ).createShader(rect),
    );
    canvas.save();
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: radius)),
    );
    final seam = Paint()
      ..color = const Color(0xFF65300F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * .035
      ..strokeCap = StrokeCap.round;
    final v = Path()
      ..moveTo(center.dx, center.dy - radius)
      ..cubicTo(
        center.dx - size.width * .31,
        center.dy - size.height * .2,
        center.dx - size.width * .31,
        center.dy + size.height * .2,
        center.dx,
        center.dy + radius,
      )
      ..moveTo(center.dx, center.dy - radius)
      ..cubicTo(
        center.dx + size.width * .31,
        center.dy - size.height * .2,
        center.dx + size.width * .31,
        center.dy + size.height * .2,
        center.dx,
        center.dy + radius,
      );
    final h = Path()
      ..moveTo(center.dx - radius, center.dy)
      ..cubicTo(
        center.dx - size.width * .18,
        center.dy - size.height * .3,
        center.dx + size.width * .18,
        center.dy - size.height * .3,
        center.dx + radius,
        center.dy,
      )
      ..moveTo(center.dx - radius, center.dy)
      ..cubicTo(
        center.dx - size.width * .18,
        center.dy + size.height * .3,
        center.dx + size.width * .18,
        center.dy + size.height * .3,
        center.dx + radius,
        center.dy,
      );
    canvas.drawPath(v, seam);
    canvas.drawPath(h, seam);
    canvas.drawCircle(
      center.translate(-size.width * .19, -size.height * .22),
      size.width * .18,
      Paint()
        ..color = Colors.white.withValues(alpha: .23)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Pick'Em sample bank. Outcomes are deliberately marked as demo-only.
class PickQuestion {
  final String prompt;
  final List<String> options;
  final int answer;
  final String tag;
  const PickQuestion(this.prompt, this.options, this.answer, this.tag);
}

const List<PickQuestion> pickQuestions = [
  PickQuestion(
    'Эс Жи Эйпс – Омни Эрдэнэт тоглолтод аль баг хожно гэж бодож байна?',
    ['Эс Жи Эйпс', 'Омни Эрдэнэт', 'Нэмэлт цаг'],
    0,
    'ДЭЭД ЛИГ',
  ),
  PickQuestion(
    'ПиЖей Академи – Улаанбаатар Гарди тоглолтод аль баг хожно?',
    ['ПиЖей Академи', 'Улаанбаатар Гарди', 'Нэмэлт цаг'],
    1,
    'ДЭЭД ЛИГ',
  ),
  PickQuestion(
    'Старс – Улаанбаатар Харцага тоглолтод хэн хожно?',
    ['Старс', 'Улаанбаатар Харцага', 'Нэмэлт цаг'],
    0,
    'ДЭЭД ЛИГ',
  ),
  PickQuestion(
    'Хомэн Дивас – Баянгол Амазонс тоглолтод хэн хожно?',
    ['Хомэн Дивас', 'Баянгол Амазонс', 'Нэмэлт цаг'],
    1,
    'ДЭЭД ЛИГ',
  ),
  PickQuestion(
    'Дархан Юнайтед – Хаан Шонхоруудын тоглолтын ялагч?',
    ['Дархан Юнайтед', 'Хаан Шонхорууд', 'Нэмэлт цаг'],
    0,
    'ДЭЭД ЛИГ',
  ),
  PickQuestion(
    'Эс Жи Эйпс – Дархан Юнайтедад аль баг түрүүлэх вэ?',
    ['Эс Жи Эйпс', 'Дархан Юнайтед', 'Нэмэлт цаг'],
    0,
    'ДЭЭД ЛИГ',
  ),
  PickQuestion(
    'Омни – Хаан Шонхоруудын тоглолтод аль нь хожно?',
    ['Омни', 'Хаан Шонхорууд', 'Нэмэлт цаг'],
    1,
    'ДЭЭД ЛИГ',
  ),
  PickQuestion(
    'Соно Бродерс – Сэлэнгэ Бодонс: ялагчийг сонгоорой.',
    ['Соно Бродерс', 'Сэлэнгэ Бодонс', 'Нэмэлт цаг'],
    1,
    'ДЭЭД ЛИГ',
  ),
  PickQuestion(
    'СҮА ТЛЖ – Барууны Дайчид: аль баг хожно?',
    ['СҮА ТЛЖ', 'Барууны Дайчид', 'Нэмэлт цаг'],
    0,
    'ДЭЭД ЛИГ',
  ),
  PickQuestion(
    'Хөвсгөл Капитан – ISJ Хангарьд тоглолтын ялагч?',
    ['Хөвсгөл Капитан', 'ISJ Хангарьд', 'Нэмэлт цаг'],
    1,
    'ДЭЭД ЛИГ',
  ),
  PickQuestion(
    'Эс Жи Эйпс – Омни тоглолтод аль баг илүү оноо авах вэ?',
    ['Эс Жи Эйпс', 'Омни', 'Тэнцүү'],
    0,
    'ОНОО',
  ),
  PickQuestion(
    'PJ Academy – UB Gardi тоглолтын эхний үеийг хэн авах вэ?',
    ['PJ Academy', 'UB Gardi', 'Тэнцүү'],
    1,
    'ЭХНИЙ ҮЕ',
  ),
  PickQuestion(
    'Stars – UB Khartsaga тоглолтод аль баг эхэлж 20 оноонд хүрэх вэ?',
    ['Stars', 'UB Khartsaga', 'Хэн нь ч үгүй'],
    0,
    'ТОГЛОЛТ',
  ),
  PickQuestion(
    'Human Divas – Bayangol Amazons: аль баг олон самбар авах бол?',
    ['Human Divas', 'Bayangol Amazons', 'Тэнцүү'],
    1,
    'СТАТИСТИК',
  ),
  PickQuestion(
    'Darkhan United – Khan Falcons: аль баг илүү оновчтой дамжуулалт хийх вэ?',
    ['Darkhan United', 'Khan Falcons', 'Тэнцүү'],
    0,
    'ДАМЖУУЛАЛТ',
  ),
  PickQuestion(
    'Аль тоглогч илүү оноо авах вэ?',
    ['Wesley Byron', 'Khalil Ahmad', 'Тэнцүү'],
    0,
    'ТОГЛОГЧ',
  ),
  PickQuestion(
    'Аль тоглогч илүү самбар авах вэ?',
    ['Rice Rayvonte', 'Wesley Byron', 'Тэнцүү'],
    0,
    'ТОГЛОГЧ',
  ),
  PickQuestion(
    'Аль баг 3 онооны шидэлтийг илүү олон оруулах вэ?',
    ['Старс', 'Улаанбаатар Харцага', 'Тэнцүү'],
    1,
    'ШИДЭЛТ',
  ),
  PickQuestion(
    'Тоглолт 10 онооны зөрүүтэй дуусах уу?',
    ['Тийм', 'Үгүй', 'Нэмэлт цаг'],
    1,
    'ТОГЛОЛТ',
  ),
  PickQuestion(
    'Аль баг эхний 5 минутанд тэргүүлэх вэ?',
    ['ПиЖей Академи', 'Улаанбаатар Гарди', 'Тэнцүү'],
    1,
    'ЭХЛЭЛ',
  ),
  PickQuestion(
    '3x3 тоглолтод аль баг 21 оноонд түрүүлж хүрэх вэ?',
    ['Team Blue', 'Team White', '10 минут дуусна'],
    0,
    '3X3',
  ),
  PickQuestion(
    '3x3 тоглолт үндсэн 10 минут дуусахаас өмнө өндөрлөх үү?',
    ['21 оноонд хүрнэ', '10 минут бүтэн тоглоно', 'Нэмэлт үе'],
    0,
    '3X3',
  ),
  PickQuestion(
    '3x3-д алсын шидэлт амжилттай бол хэдэн оноо вэ?',
    ['1 оноо', '2 оноо', '3 оноо'],
    1,
    '3X3 ДҮРЭМ',
  ),
  PickQuestion(
    '3x3 довтолгооны цаг хэдэн секунд вэ?',
    ['12 секунд', '14 секунд', '24 секунд'],
    0,
    '3X3 ДҮРЭМ',
  ),
  PickQuestion(
    'Сагсан бөмбөгийн баг талбайд хэдэн тоглогчтой тоглодог вэ?',
    ['4', '5', '6'],
    1,
    'ДҮРЭМ',
  ),
  PickQuestion(
    'Нумны доторх шидэлт хэдэн оноо вэ?',
    ['1', '2', '3'],
    1,
    'ДҮРЭМ',
  ),
  PickQuestion(
    'FIBA насанд хүрэгчдийн тоглолт хэдэн үеэс бүрдэх вэ?',
    ['2 үе', '4 үе', '3 үе'],
    1,
    'ДҮРЭМ',
  ),
  PickQuestion(
    'Сайн дамжуулалтаар хамгийн их боломж үүсгэх баг?',
    ['Омни Эрдэнэт', 'Дархан Юнайтед', 'Тэнцүү'],
    0,
    'ДАМЖУУЛАЛТ',
  ),
  PickQuestion(
    'Эцсийн минутанд хожлын шидэлт орно гэж бодож байна уу?',
    ['Тийм', 'Үгүй', 'Оноо тэнцүү'],
    0,
    'ШИЙДВЭРЛЭХ МӨЧ',
  ),
  PickQuestion(
    'Таны таамгаар энэ тойргийн хамгийн оноо авсан тоглогч хэн бэ?',
    ['Wesley Byron', 'Rice Rayvonte', 'Khalil Ahmad'],
    0,
    'ТОГЛОГЧ',
  ),
];

class PickEmPage extends StatefulWidget {
  const PickEmPage({super.key});
  @override
  State<PickEmPage> createState() => _PickEmPageState();
}

class _PickEmPageState extends State<PickEmPage> {
  void _reveal(int index) {
    if (!HoopPreferences.selectedPicks.contains(index) ||
        HoopPreferences.scoredPicks.contains(index)) {
      return;
    }
    final pickedAnswer = _pickedAnswers[index];
    final right =
        pickedAnswer != null && pickedAnswer == pickQuestions[index].answer;
    setState(() {
      if (right) HoopPreferences.xp += 10;
      HoopPreferences.scoredPicks.add(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          right
              ? 'Demo үр дүн таарлаа! +10 XP 🏀'
              : 'Таамаг буруу байлаа. Дараагийнх дээр амжилт!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final english = HoopPreferences.english.value;
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: const Text('HOOP Pick’Em'),
        actions: [
          TextButton(
            onPressed: () =>
                setState(() => HoopPreferences.english.value = !english),
            child: Text(english ? 'EN' : 'MN'),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/events/mike_55.jpeg',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              filterQuality: FilterQuality.high,
            ),
          ),
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xD9090A0C),
                    Color(0xBC090A0C),
                    Color(0xF0090A0C),
                  ],
                  stops: [0, .46, 1],
                ),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 108, 16, 30),
              children: [
                Container(
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: const Color(0xB8101114),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: .12),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black54,
                        blurRadius: 22,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'HOOP · PICK’EM',
                              style: TextStyle(
                                color: Color(0xFF79B9FF),
                                fontSize: 12,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.3,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              english
                                  ? 'Pick before tip-off'
                                  : 'Тоглолтын өмнө сонго',
                              style: const TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              english
                                  ? 'Choose 1–2 per round · +10 XP for each correct pick'
                                  : 'Нэг сорилд 1–2 сонго · зөв бүр +10 XP',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Basketball3D(size: 78),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _PickSummaryCard(
                  xp: HoopPreferences.xp,
                  selected: HoopPreferences.selectedPicks.length,
                  scored: HoopPreferences.scoredPicks.length,
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xD8101114),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        english
                            ? '30 GAME PICKS'
                            : '30 АСУУЛТ · ТОГЛОЛТЫН СОРИЛ',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                          letterSpacing: .5,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        english
                            ? 'Lock up to 2 picks per round. Demo results are revealed after you submit.'
                            : 'Багц бүрээс 1–2 таамаг түгжээд, тоглолтын дараа demo дүнг шалгана.',
                        style: const TextStyle(
                          color: muted,
                          fontSize: 11,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                for (var i = 0; i < pickQuestions.length; i++)
                  _questionCard(i, pickQuestions[i]),
                const SizedBox(height: 12),
                _leaderboardCard(),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color(0xD8101114),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Row(
                    children: [
                      const Basketball3D(size: 46),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Эхний ээлжийн шагналын санаа: 3x3 сагсны бөмбөг 🏀\nБодит шагналын урамшуулал одоогоор зарлагдаагүй.',
                          style: TextStyle(fontSize: 12, height: 1.45),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _questionCard(int index, PickQuestion q) {
    final selected = HoopPreferences.selectedPicks.contains(index);
    final scored = HoopPreferences.scoredPicks.contains(index);
    final english = HoopPreferences.english.value;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: selected ? const Color(0xFF1677D2) : Colors.white10,
          width: selected ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Асуулт ${index + 1}',
                style: const TextStyle(
                  color: Color(0xFF63B0FF),
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                q.tag,
                style: const TextStyle(
                  color: muted,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            q.prompt,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 14,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: [
              for (var j = 0; j < q.options.length; j++)
                ChoiceChip(
                  label: Text(
                    q.options[j],
                    style: const TextStyle(fontSize: 11),
                  ),
                  selected: _pickedAnswers[index] == j,
                  onSelected: (scored || selected)
                      ? null
                      : (_) {
                          _pickedAnswers[index] = j;
                          setState(() {});
                        },
                  selectedColor: Theme.of(context).colorScheme.primary,
                  backgroundColor: const Color(0xFF20242C),
                  side: const BorderSide(color: Colors.white12),
                ),
            ],
          ),
          const SizedBox(height: 10),
          if (!selected)
            OutlinedButton(
              onPressed: _pickedAnswers.containsKey(index)
                  ? () {
                      final roundPickCount = HoopPreferences.selectedPicks
                          .where((pick) => pick ~/ 3 == index ~/ 3)
                          .length;
                      if (roundPickCount >= 2) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Нэг сорилын багцаас хамгийн ихдээ 2 асуулт сонгоно.',
                            ),
                          ),
                        );
                        return;
                      }
                      setState(() => HoopPreferences.selectedPicks.add(index));
                    }
                  : null,
              child: Text(english ? 'Lock this pick' : 'Таамгаа батлах'),
            )
          else if (!scored)
            OutlinedButton.icon(
              onPressed: () => _reveal(index),
              icon: const Icon(Icons.sports_basketball_rounded),
              label: Text(
                english
                    ? 'After game · reveal demo result'
                    : 'Тоглолтын дараа · demo дүн шалгах',
              ),
            )
          else
            Text(
              _pickedAnswers[index] == q.answer
                  ? 'Зөв таалаа · +10 XP'
                  : 'Демо дүн: ${q.options[q.answer]}',
              style: TextStyle(
                color: _pickedAnswers[index] == q.answer
                    ? const Color(0xFF63B0FF)
                    : muted,
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
        ],
      ),
    );
  }

  Widget _leaderboardCard() => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: card,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: Colors.white10),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'PICK’EM · LEADERBOARD',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
        ),
        const SizedBox(height: 10),
        _rankRow('1', 'HOOP ФАНАТ · та', HoopPreferences.xp, true),
        _rankRow('2', 'BlueDunk_23', 40, false),
        _rankRow('3', 'NomadHooper', 30, false),
        _rankRow('4', 'CourtSide', 20, false),
        const SizedBox(height: 6),
        const Text(
          'Жишээ жагсаалт · оноо энэ төхөөрөмжийн demo сессэд хадгалагдана.',
          style: TextStyle(color: muted, fontSize: 10),
        ),
      ],
    ),
  );

  Widget _rankRow(String rank, String name, int points, bool you) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(
      children: [
        Text(
          '#$rank',
          style: const TextStyle(
            color: Color(0xFF63B0FF),
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            name,
            style: TextStyle(
              fontWeight: you ? FontWeight.w800 : FontWeight.w500,
            ),
          ),
        ),
        Text('$points XP', style: const TextStyle(fontWeight: FontWeight.w900)),
      ],
    ),
  );
}

final Map<int, int> _pickedAnswers = {};

class _PickSummaryCard extends StatelessWidget {
  final int xp, selected, scored;
  const _PickSummaryCard({
    required this.xp,
    required this.selected,
    required this.scored,
  });
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    decoration: BoxDecoration(
      color: const Color(0xFF12233A),
      borderRadius: BorderRadius.circular(17),
      border: Border.all(color: const Color(0xFF23466F)),
    ),
    child: Row(
      children: [
        const Icon(Icons.bolt_rounded, color: Color(0xFF63B0FF), size: 26),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$xp XP',
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                ),
              ),
              Text(
                '$selected сонгосон · $scored шалгасан',
                style: const TextStyle(color: Colors.white70, fontSize: 11),
              ),
            ],
          ),
        ),
        const Icon(
          Icons.sports_basketball_rounded,
          color: Color(0xFFFF8A24),
          size: 29,
        ),
      ],
    ),
  );
}

class HoopSettingsPage extends StatelessWidget {
  const HoopSettingsPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Тохиргоо')),
    body: ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text(
          'ХЭЛ / LANGUAGE',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
        ),
        const SizedBox(height: 10),
        ValueListenableBuilder<bool>(
          valueListenable: HoopPreferences.english,
          builder: (context, en, _) => Container(
            decoration: BoxDecoration(
              color: card,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                _settingsRow(
                  context,
                  label: 'Монгол',
                  detail: 'MN',
                  selected: !en,
                  onTap: () => HoopPreferences.english.value = false,
                ),
                _settingsRow(
                  context,
                  label: 'English',
                  detail: 'EN',
                  selected: en,
                  onTap: () => HoopPreferences.english.value = true,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'ӨНГӨНИЙ ЗАГВАР',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
        ),
        const SizedBox(height: 10),
        ValueListenableBuilder<Color>(
          valueListenable: HoopPreferences.themeSeed,
          builder: (context, selected, _) => Container(
            decoration: BoxDecoration(
              color: card,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                for (final option in [
                  (const Color(0xFF1677D2), 'MBA цэнхэр'),
                  (const Color(0xFFEEF0F3), 'Хар · цагаан'),
                  (const Color(0xFFFF8A24), 'Талбайн улбар шар'),
                ])
                  _settingsRow(
                    context,
                    label: option.$2,
                    selected: selected == option.$1,
                    color: option.$1,
                    onTap: () => HoopPreferences.themeSeed.value = option.$1,
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Сонголт энэ апп ажиллаж байх хугацаанд хадгалагдана. Бүртгэл эсвэл cloud sync холбогдоогүй.',
          style: TextStyle(color: muted, fontSize: 11, height: 1.4),
        ),
      ],
    ),
  );

  Widget _settingsRow(
    BuildContext context, {
    required String label,
    String? detail,
    required bool selected,
    required VoidCallback onTap,
    Color? color,
  }) => ListTile(
    onTap: onTap,
    leading: color == null
        ? null
        : CircleAvatar(backgroundColor: color, radius: 11),
    title: Text(label),
    trailing: selected
        ? Icon(
            Icons.check_circle_rounded,
            color: Theme.of(context).colorScheme.primary,
          )
        : detail == null
        ? const Icon(Icons.circle_outlined, color: Colors.white24)
        : Text(detail, style: const TextStyle(color: muted)),
    dense: true,
  );
}

// ================= PROFILE & COMMUNITY =================

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const PageHeading('Профайл', 'Демо · бүртгэл холбогдоогүй'),
        const AppCard(
          child: Column(
            children: [
              CircleAvatar(
                radius: 42,
                backgroundColor: accent,
                child: Icon(Icons.person, size: 45, color: Colors.white),
              ),
              SizedBox(height: 12),
              Text(
                'HOOP.MN ФАНАТ',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
              ),
              SizedBox(height: 5),
              Text(
                'Таны сагсан бөмбөгийн булан',
                style: TextStyle(color: muted),
              ),
            ],
          ),
        ),
        const SectionTitle('МИНИЙ САГС'),
        FeatureTile(
          icon: Icons.badge_outlined,
          title: 'Тоглогчийн паспорт',
          subtitle: 'Өөрийн тоглогчийн профайл',
          onTap: () => openFeature(
            context,
            'Player Passport',
            'Your basketball identity',
            ['Карьерын түүх', 'Улирлын статистик', 'Багийн түүх', 'Амжилт'],
          ),
        ),
        FeatureTile(
          icon: Icons.bookmark_outline,
          title: 'Хадгалсан мэдээ',
          subtitle: 'Хадгалсан мэдээ',
          onTap: () => openFeature(
            context,
            'Saved Articles',
            'Your bookmarked content',
            ['Saved News', 'Saved Highlights'],
          ),
        ),
        FeatureTile(
          icon: Icons.favorite_outline,
          title: 'Дуртай баг, тоглогч, лиг',
          subtitle: 'Дуртай тоглогч, баг, лиг',
          onTap: () => openFeature(
            context,
            'Favorites',
            'Personalize your feed',
            ['Favorite Players', 'Favorite Teams', 'Favorite Leagues'],
          ),
        ),
        const SectionTitle('ФАНАТЫН ОРОН ЗАЙ'),
        FeatureTile(
          icon: Icons.forum_outlined,
          title: 'HOOP community',
          subtitle: 'Сагсан бөмбөгийн хэлэлцүүлэг',
          onTap: () => openFeature(
            context,
            'HOOP community',
            'Connect with basketball fans',
            ['Discussions', 'Polls', 'Player Topics', 'Community Posts'],
          ),
        ),
        FeatureTile(
          icon: Icons.emoji_events_outlined,
          title: 'Pick’Em · 3x3 бөмбөгийн challenge',
          subtitle: '30 асуулт · сорил бүрт 1–2 таамаг · demo',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PickEmPage()),
          ),
        ),
        const SectionTitle('ТОХИРГОО'),
        FeatureTile(
          icon: Icons.smart_toy_outlined,
          title: 'HOOP AI чат · DEMO',
          subtitle: 'Mock хариулт · бодит AI холбогдоогүй',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const HoopChatPage()),
          ),
        ),
        FeatureTile(
          icon: Icons.settings_outlined,
          title: 'Аппын тохиргоо',
          subtitle: 'Монгол / English · өнгөний загвар',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const HoopSettingsPage()),
          ),
        ),
      ],
    );
  }
}

// ================= REUSABLE PAGES =================

class PageHeading extends StatelessWidget {
  final String title;
  final String subtitle;

  const PageHeading(this.title, this.subtitle, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 5),
          Text(subtitle, style: const TextStyle(color: muted, fontSize: 12)),
        ],
      ),
    );
  }
}

class DemoDataBanner extends StatelessWidget {
  const DemoDataBanner({super.key});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(top: 12),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(
      color: const Color(0xFF191B1F),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFF34373D)),
    ),
    child: const Row(
      children: [
        Icon(Icons.info_outline, color: accent, size: 16),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            'МСБХ snapshot · $checkedDate · live шинэчлэлт холбогдоогүй',
            style: TextStyle(
              color: Color(0xFFE2E3E5),
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );
}

class SourceNote extends StatelessWidget {
  final String text;
  const SourceNote({super.key, required this.text});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 7, bottom: 2),
    child: Row(
      children: [
        const Icon(Icons.language, size: 12, color: muted),
        const SizedBox(width: 5),
        Expanded(
          child: Text(text, style: const TextStyle(color: muted, fontSize: 9)),
        ),
      ],
    ),
  );
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const FeatureTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 43,
              height: 43,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: accent),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(color: muted, fontSize: 11),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: muted),
          ],
        ),
      ),
    );
  }
}

class FeaturePage extends StatefulWidget {
  final String title;
  final String description;
  final List<String> items;

  const FeaturePage({
    super.key,
    required this.title,
    required this.description,
    required this.items,
  });

  @override
  State<FeaturePage> createState() => _FeaturePageState();
}

class _FeaturePageState extends State<FeaturePage> {
  final Set<String> completedItems = {};
  String? selected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(backgroundColor: bg, title: Text(widget.title)),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text(
            widget.title.toUpperCase(),
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(widget.description, style: const TextStyle(color: muted)),
          const SizedBox(height: 25),
          if (widget.title.toLowerCase().contains('predict') ||
              widget.title.toLowerCase().contains('таамаг'))
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: DemoDataBanner(),
            ),
          for (final item in widget.items)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AppCard(
                padding: EdgeInsets.zero,
                child: InkWell(
                  borderRadius: BorderRadius.circular(17),
                  onTap: () => setState(() {
                    if (widget.title.toLowerCase().contains('predict') ||
                        widget.title.toLowerCase().contains('таамаг')) {
                      selected = item;
                    } else if (!completedItems.add(item)) {
                      completedItems.remove(item);
                    }
                  }),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(
                          selected == item || completedItems.contains(item)
                              ? Icons.check_circle
                              : Icons.sports_basketball,
                          color: accent,
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Text(item)),
                        Icon(
                          selected == item || completedItems.contains(item)
                              ? Icons.check
                              : Icons.arrow_forward_ios,
                          size: 14,
                          color:
                              selected == item || completedItems.contains(item)
                              ? accent
                              : muted,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          if (selected != null)
            const Padding(
              padding: EdgeInsets.only(top: 4),
              child: Text(
                'Таны демо таамаг хадгалагдлаа · мөнгөн бооцоо байхгүй.',
                style: TextStyle(color: accent, fontSize: 11),
              ),
            ),
          const SizedBox(height: 12),
          const Text(
            'Бүх агуулга, оноо нь демо жишээ. Онлайн үйлчилгээ холбогдоогүй.',
            style: TextStyle(color: muted, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class HoopChatPage extends StatefulWidget {
  const HoopChatPage({super.key});

  @override
  State<HoopChatPage> createState() => _HoopChatPageState();
}

class _HoopChatPageState extends State<HoopChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<_ChatMessage> _messages = [
    _ChatMessage(
      HoopPreferences.english.value
          ? 'Hi! I’m the HOOP.MN basketball helper. Ask about rules, 3x3, player stats, the Mongolia league, or practice.'
          : 'Сайн уу! Би HOOP.MN-ийн сагсны туслах. Дүрэм, 3x3, тоглогчийн статистик, Монголын лиг эсвэл бэлтгэлийн талаар асуугаарай.',
      false,
    ),
  ];

  List<String> get _suggestions => HoopPreferences.english.value
      ? [
          'What are 3x3 rules?',
          'Who leads the Mongolia league?',
          'NBA vs FIBA?',
          'How can I improve my shot?',
        ]
      : [
          '3x3-ын дүрэм ямар вэ?',
          'Монголын лигийн лидер хэн бэ?',
          'NBA ба FIBA юугаараа ялгаатай вэ?',
          'Шидэлтээ яаж сайжруулах вэ?',
        ];

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send([String? suggestedQuestion]) {
    final question = (suggestedQuestion ?? _controller.text).trim();
    if (question.isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage(question, true));
      _messages.add(_ChatMessage(_localizedAnswer(question), false));
      _controller.clear();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOut,
      );
    });
  }

  String _localizedAnswer(String question) {
    if (!HoopPreferences.english.value) {
      return _answerBasketballQuestion(question);
    }
    final q = question.toLowerCase();
    if (q.contains('3x3')) {
      return 'In FIBA 3x3, each team has 3 players on a half court. Games last 10 minutes or end when a team reaches 21 points. Shots inside the arc are worth 1, outside shots 2, and the shot clock is 12 seconds. This app data is a demo snapshot, not live.';
    }
    if (q.contains('nba') || q.contains('fiba')) {
      return 'A standard FIBA senior game has four 10-minute quarters; an NBA game has four 12-minute quarters. Other court and foul rules also differ. 3x3 is a separate format. Schedules and scores in this app are not live.';
    }
    if (q.contains('stand') || q.contains('league') || q.contains('хүснэгт')) {
      return 'The app contains a dated Mongolia league sample snapshot. Please check the official league source for current standings; this demo does not update live.';
    }
    if (q.contains('shoot') || q.contains('шид')) {
      return 'Build a balanced stance, point your shooting elbow toward the basket, use your guide hand only for support, and finish with a relaxed wrist. Start close and add distance gradually.';
    }
    return 'I can help with basketball rules, 3x3, NBA/FIBA basics, player stats, Mongolia league snapshots, skills and practice tips. This is an offline demo helper, not a live AI service. Try asking “What are the 3x3 rules?”';
  }

  String _answerBasketballQuestion(String question) {
    final q = question.toLowerCase();
    bool has(List<String> words) => words.any(q.contains);

    if (has(['3x3', '3 x 3', 'гурван x гурав'])) {
      return 'FIBA 3x3-д нэг баг талбайд 3 тоглогчтой, хагас талбайд тоглоно. Тоглолт 10 минут үргэлжлэх эсвэл аль нэг баг 21 оноонд түрүүлж хүрэхэд дуусна. Нумны доторх довтолгоо 1, гаднах нь 2 оноо; довтолгоо 12 секундэд шидэлт хийх ёстой. Дүрмийн эх сурвалж: FIBA. Demo аппын тоглолтын дүн live биш.';
    }

    if (has(['nba', 'fiba', 'ялгаа', 'дүрмийн ялгаа'])) {
      return 'Гол ялгааны нэг нь тоглолтын хугацаа: NBA 4×12 минут, FIBA-гийн насанд хүрэгчдийн тэмцээн 4×10 минут. NBA болон FIBA-д талбай, зарим алдаа ба тоглолтын журмын дүрэм өөр. 3x3 бол тусдаа формат: 3 тоглогчтой, 10 минут/21 оноо, 12 секундийн шидэлтийн хугацаатай.';
    }

    if (has([
      'хүснэгт',
      'хожил',
      'байр',
      'standing',
      'leaderboard',
      'лидер',
      'тэргүүл',
    ])) {
      return 'МСБХ-ны 2026.11.25-нд шалгасан 2026–27 улирлын snapshot-аар эхний гурав: Эс Жи Эйпс 13–3, Омни Эрдэнэт Майнерс 13–4, Дархан Юнайтед 12–4. Энэ үзүүлэлт автоматаар шинэчлэгдэхгүй.';
    }

    if (has([
      'хуваарь',
      'дараагийн тоглолт',
      'хэзээ тоглох',
      'тоглолт хэдэн цаг',
    ])) {
      return 'МСБХ-ны 2026.11.25-ны шалгалтаар дараагийн хуваарь 11/26: ПиЖей Академи – Улаанбаатар Гарди 08:00; Старс – Улаанбаатар Харцага 09:40; Хомэн Дивас – Баянгол Амазонс 11:20 (Улаанбаатарын цагаар). Live шинэчлэлт холбогдоогүй тул эх сурвалжийг давхар шалгаарай.';
    }

    if (has(['wesley', 'байрон'])) {
      return 'МСБХ-ны 2026–27 улирлын статистикийн snapshot-аар Хаан Шонхоруудын Wesley Byron нэг тоглолтод дунджаар 29.9 оноо, 6.5 самбар, 4.0 дамжуулалттай байна. Тоо өөрчлөгдөж болох тул live статистик гэж үзэж болохгүй.';
    }

    if (has(['rice', 'райс', 'rayvonte'])) {
      return 'МСБХ-ны 2026–27 улирлын snapshot-аар Дархан Юнайтедын Rice Rayvonte нэг тоглолтод дунджаар 24.5 оноо, 4.8 самбар, 3.1 дамжуулалттай байна. Энэ нь live шинэчлэлт биш.';
    }

    if (has(['khalil', 'ахмад', 'ahmad'])) {
      return 'МСБХ-ны 2026–27 улирлын snapshot-аар Омни Эрдэнэт Майнерсын Khalil Ahmad нэг тоглолтод дунджаар 23.8 оноо авч байна. Энэ нь live шинэчлэлт биш.';
    }

    if (has([
      'позици',
      'байрлал',
      'point guard',
      'pg',
      'center',
      'хамгаалагч',
    ])) {
      return 'Товчхондоо: PG тоглолтыг зохион байгуулж дамжуулна; SG оноо авах, гаднаас шидэхэд түлхүү; SF довтолгоо, хамгаалалтад олон талтай; PF самбарт тэмцэж ойроос довтолно; төвийн тоглогч (C) цагираг, самбарыг хамгаалж ойрын бүсэд тоглоно. Баг бүрийн үүрэг тактикаас шалтгаалж өөр.';
    }

    if (has([
      'ppg',
      'rpg',
      'apg',
      'статистик',
      'оноо',
      'самбар',
      'дамжуулалт',
      'fg%',
      '3p%',
    ])) {
      return 'PPG нь нэг тоглолтын дундаж оноо, RPG нь самбар, APG нь оновчтой дамжуулалт. FG% нь нийт шидэлтийн хувь, 3P% нь 3 онооны шидэлтийн хувь. Монголын лигийн тоглогчдын зарим үзүүлэлтийг Статистик хэсгээс харж болно; эндэх өгөгдөл огноотой snapshot.';
    }

    if (has(['шидэлт', 'оноогоо авах', 'shoot'])) {
      return 'Шидэлтээ сайжруулахад: хөлөө тэнцвэртэй байрлуулах, тохойгоо цагираг руу чиглүүлэх, сул гараа зөвхөн тогтоогч болгох, шидсэний дараа бугуйгаа урагш сул тавихад анхаар. Ойрын зайнаас зөв хэлбэрээ тогтоогоод дараа нь зайгаа аажмаар нэм; өвдвөл зогсоод амар.';
    }

    if (has(['дриблинг', 'dribble', 'бөмбөг зал', 'бөмбөгөө авч явах'])) {
      return 'Дриблингээ хөгжүүлэх энгийн дасгал: хоёр гараар ээлжлэн нам, өндөр залалт хийх; дараа нь чиглэлээ солихдоо бөмбөгөө биетэйгээ хамгаал. Эхлээд хурдаа биш хяналтаа сайжруулаад, дараа нь сул гараараа давталт нэм.';
    }

    if (has(['хамгаалалт', 'defense', 'хамгаалах'])) {
      return 'Хамгаалалтад өвдгөө бага зэрэг нугалж, хөлөө хөдөлгөж байрлалаа хадгал; гараа цохихоос илүү замыг хаахад ашигла. Бөмбөг, өөрийн тоглогч, багийн тусламжийн байрлалыг зэрэг ажиглаарай.';
    }

    if (has(['дүрэм', 'алдаа', 'алхалт', '24 секунд', 'оноо хэрхэн'])) {
      return 'Сагсанд баг бөмбөг эзэмшиж довтлоход 24 секундийн шидэлтийн цагтай; тоглолт FIBA-д 4 үе × 10 минут. Алхалт, давхар залалт, талбайн шугам давсан зэрэг нь бөмбөг алдахад хүргэдэг. Тэмцээний нарийн журам FIBA-ийн дүрмийн хувилбараас хамаарна.';
    }

    if (has(['asia cup', 'азийн аварга', 'шигшээ', 'монголын шигшээ'])) {
      return 'Монголын шигшээ, FIBA Asia Cup болон 3x3-ын мэдээг Медиа, Тоглолт хэсгээс үзэж болно. Тэмцээний шинэ хуваарь, бүрэлдэхүүн өөрчлөгддөг тул аппын огноотой snapshot-ыг МСБХ эсвэл FIBA-гийн албан сайтаар нягтлаарай.';
    }

    if (has(['бэлтгэл', 'дасгал', 'сайжруулах', 'training'])) {
      return 'Эхлэхдээ хөнгөн халаалт хийгээд бөмбөг эзэмшилт, дамжуулалт, ойрын зайн зөв хэлбэртэй шидэлтээ ээлжлүүл. Багахан ахицаар хугацаа/давталтаа нэмээд, ус ууж, амралтаа ав. Өвдөлт мэдрэгдвэл дасгалаа зогсоо.';
    }

    return 'Би сагсны дүрэм, 3x3, NBA/FIBA-ийн үндсэн ялгаа, тоглогчийн үзүүлэлт, Монголын лигийн snapshot, техник ба бэлтгэлийн талаар тусалж чадна. Жишээ нь “3x3-ын дүрэм”, “Wesley Byron хэдэн оноо дундажладаг вэ?” эсвэл “дараагийн тоглолт хэзээ вэ?” гэж асуугаарай. Одоогоор энэ нь апп доторх demo туслах болохоос live интернэт AI биш.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg.withValues(alpha: 0.93),
        titleSpacing: 0,
        actions: [
          TextButton.icon(
            onPressed: () =>
                HoopPreferences.english.value = !HoopPreferences.english.value,
            icon: const Icon(Icons.language_rounded, size: 18),
            label: Text(HoopPreferences.english.value ? 'EN' : 'MN'),
          ),
          IconButton(
            tooltip: 'Тохиргоо',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HoopSettingsPage()),
            ),
            icon: const Icon(Icons.tune_rounded),
          ),
        ],
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFF1677D2),
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.sports_basketball_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  HoopPreferences.english.value
                      ? 'HOOP assistant'
                      : 'HOOP туслах',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
                ),
                Text(
                  HoopPreferences.english.value
                      ? 'Basketball guide · local demo'
                      : 'Сагсны мэдлэг · локал demo',
                  style: TextStyle(color: muted, fontSize: 10),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/events/chat_court.jpeg',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(child: ColoredBox(color: const Color(0xB3090A0C))),
          Positioned(
            top: 54,
            right: -46,
            child: Opacity(
              opacity: 0.12,
              child: Image.asset(
                'assets/events/mike_55.jpeg',
                width: 230,
                height: 270,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111C2B),
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(color: const Color(0xFF243B5A)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        color: Color(0xFFFF8A24),
                        size: 16,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          HoopPreferences.english.value
                              ? 'Local demo knowledge · scores and schedule are not live'
                              : 'Сагсны локал demo мэдлэг · оноо, хуваарь live биш',
                          style: TextStyle(
                            color: Color(0xFFE0E8F2),
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
                  children: [
                    for (var index = 0; index < _messages.length; index++)
                      _messageBubble(_messages[index]),
                    if (_messages.length == 1) ...[
                      const Padding(
                        padding: EdgeInsets.only(left: 46, top: 6, bottom: 10),
                        child: Text(
                          'Юу асуух вэ?',
                          style: TextStyle(
                            color: muted,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 46),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final suggestion in _suggestions)
                              ActionChip(
                                label: Text(
                                  suggestion,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                  ),
                                ),
                                backgroundColor: card,
                                side: const BorderSide(color: Colors.white12),
                                onPressed: () => _send(suggestion),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 8, 14, 12),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(12, 5, 6, 5),
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.12),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            minLines: 1,
                            maxLines: 4,
                            textInputAction: TextInputAction.send,
                            onSubmitted: (_) => _send(),
                            decoration: InputDecoration(
                              hintText: HoopPreferences.english.value
                                  ? 'Ask a basketball question…'
                                  : 'Сагсны асуултаа бичээрэй…',
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 12,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 7),
                        IconButton.filled(
                          tooltip: 'Илгээх',
                          onPressed: _send,
                          style: IconButton.styleFrom(
                            backgroundColor: const Color(0xFF1677D2),
                            foregroundColor: Colors.white,
                            fixedSize: const Size(44, 44),
                          ),
                          icon: const Icon(
                            Icons.sports_basketball_rounded,
                            size: 21,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _messageBubble(_ChatMessage message) {
    final fromUser = message.fromUser;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: fromUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!fromUser) ...[
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF1677D2),
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                Icons.sports_basketball_rounded,
                color: Color(0xFFFF8A24),
                size: 20,
              ),
            ),
          ],
          Flexible(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 420),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: fromUser ? const Color(0xFFFF8A24) : card,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(fromUser ? 18 : 5),
                  bottomRight: Radius.circular(fromUser ? 5 : 18),
                ),
                border: fromUser
                    ? null
                    : Border.all(color: Colors.white.withValues(alpha: 0.07)),
              ),
              child: Text(
                message.text,
                style: TextStyle(
                  color: fromUser ? const Color(0xFF111214) : Colors.white,
                  height: 1.42,
                  fontSize: 13,
                ),
              ),
            ),
          ),
          if (fromUser) const SizedBox(width: 40),
        ],
      ),
    );
  }
}

class _ChatMessage {
  final String text;
  final bool fromUser;
  const _ChatMessage(this.text, this.fromUser);
}

class PossessionIndicator extends StatelessWidget {
  const PossessionIndicator({super.key});
  @override
  Widget build(BuildContext context) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.sports_basketball_rounded,
              color: Color(0xFFFF8A24),
              size: 20,
            ),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'БӨМБӨГ ЭЗЭМШИЛ',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFF2C2015),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Text(
                'DEMO · LIVE БИШ',
                style: TextStyle(
                  color: Color(0xFFFFB45D),
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          height: 142,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: const Color(0xFF171D26),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white24),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(painter: _CourtLinesPainter()),
              ),
              Positioned(
                left: 12,
                top: 9,
                child: _courtTeam('Хаан Шонхорууд', left: true),
              ),
              Positioned(
                right: 12,
                top: 9,
                child: _courtTeam('Дархан Юнайтед', left: false),
              ),
              const Positioned(
                left: 42,
                bottom: 31,
                child: Icon(
                  Icons.sports_basketball_rounded,
                  color: Color(0xFFFF8A24),
                  size: 27,
                ),
              ),
              const Positioned(
                left: 13,
                bottom: 11,
                child: Text(
                  'БӨМБӨГ ЭЗЭМШИЖ БАЙНА',
                  style: TextStyle(
                    color: Color(0xFFFFB45D),
                    fontWeight: FontWeight.w900,
                    fontSize: 9,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Жишээ байрлал · тоглолтын бодит live өгөгдөл холбогдоогүй.',
          style: TextStyle(color: muted, fontSize: 9),
        ),
      ],
    ),
  );
  Widget _courtTeam(String team, {required bool left}) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      if (left) TeamLogo(team: team, size: 24),
      if (left) const SizedBox(width: 5),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 100),
        child: Text(
          team,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800),
        ),
      ),
      if (!left) const SizedBox(width: 5),
      if (!left) TeamLogo(team: team, size: 24),
    ],
  );
}

class _CourtLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.white.withValues(alpha: .42)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(10, 8, size.width - 20, size.height - 16),
        const Radius.circular(8),
      ),
      p,
    );
    canvas.drawLine(
      Offset(size.width / 2, 8),
      Offset(size.width / 2, size.height - 8),
      p,
    );
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), 19, p);
    canvas.drawRect(
      Rect.fromLTWH(10, size.height * .32, 35, size.height * .36),
      p,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width - 45, size.height * .32, 35, size.height * .36),
      p,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SourceMeta extends StatelessWidget {
  final String source;
  final String updated;
  const SourceMeta({super.key, required this.source, required this.updated});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 8),
    child: Text(
      'Эх сурвалж: $source · Шинэчлэгдсэн: $updated',
      style: const TextStyle(color: muted, fontSize: 9),
    ),
  );
}
