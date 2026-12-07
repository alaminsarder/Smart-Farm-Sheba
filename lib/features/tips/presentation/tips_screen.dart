import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ─────────────────────────────────────────────────────────────
//  MODELS
// ─────────────────────────────────────────────────────────────

class TipItem {
  final String title;
  final String description;
  final IconData icon;

  /// Crop tags. Empty = general tip (applies to all crops)
  final List<String> crops;

  const TipItem({
    required this.title,
    required this.description,
    required this.icon,
    this.crops = const [],
  });
}

class TipCategory {
  final String name;
  final IconData icon;
  final Color color;
  final List<TipItem> tips;

  const TipCategory({
    required this.name,
    required this.icon,
    required this.color,
    required this.tips,
  });
}

// ─────────────────────────────────────────────────────────────
//  DESIGN TOKENS  (classic almanac: parchment, ink, brass)
// ─────────────────────────────────────────────────────────────

class _Palette {
  static const forest = Color(0xFF2B4430); // masthead green
  static const brass = Color(0xFFB08A3E); // antique gold
  static const brassLight = Color(0xFFD9B968);
  static const leafDark = Color(0xFF3F6B49); // legible green on dark

  static const lightBg = Color(0xFFF5EFE2); // parchment
  static const lightCard = Color(0xFFFCF8EF); // paper
  static const lightInk = Color(0xFF2A2118); // warm black

  static const darkBg = Color(0xFF14110D);
  static const darkCard = Color(0xFF1D1912);
  static const darkInk = Color(0xFFEDE4D3);
}

Color _tint(Color c, double opacity) =>
    c.withAlpha((opacity.clamp(0.0, 1.0) * 255).round());

/// Serif text style helper for the classic look.
TextStyle _serif({
  required Color color,
  required double size,
  FontWeight weight = FontWeight.w400,
  bool italic = false,
  double? height,
  double spacing = 0,
}) {
  return TextStyle(
    fontFamily: 'Georgia',
    fontFamilyFallback: const ['Times New Roman', 'serif'],
    color: color,
    fontSize: size,
    fontWeight: weight,
    fontStyle: italic ? FontStyle.italic : FontStyle.normal,
    height: height,
    letterSpacing: spacing,
  );
}

const _romans = ['I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X'];

// ─────────────────────────────────────────────────────────────
//  SCREEN
// ─────────────────────────────────────────────────────────────

class TipsScreen extends StatefulWidget {
  const TipsScreen({super.key});

  static const String cropAll = "All Crops";
  static const List<String> crops = [
    cropAll,
    "Tomato",
    "Onion",
    "Potato",
    "Chili",
    "Rice",
    "Wheat",
  ];

  // ---- Data (General farming guide + crop-specific tips) ----
  static const List<TipCategory> categories = [
    TipCategory(
      name: "Irrigation Tips",
      icon: Icons.water_drop_outlined,
      color: Color(0xFF3E6A8A),
      tips: [
        TipItem(
          title: "Water at the right time",
          description:
              "Best time is early morning (5–8 AM) or late afternoon to reduce evaporation.",
          icon: Icons.schedule_rounded,
        ),
        TipItem(
          title: "Check soil before watering",
          description:
              "If soil is wet 2 inches deep, skip irrigation to prevent root problems and save water.",
          icon: Icons.fact_check_rounded,
        ),
        TipItem(
          title: "Avoid waterlogging",
          description:
              "Keep drainage channels clear, especially during rainy season.",
          icon: Icons.warning_rounded,
        ),
        TipItem(
          title: "Prefer drip/furrow when possible",
          description:
              "Drip saves water; furrow reduces leaf wetness and disease risk.",
          icon: Icons.tune_rounded,
        ),
        TipItem(
          title: "Tomato: keep moisture steady",
          description:
              "Avoid irregular watering. Sudden dry→wet can cause cracking and blossom end rot risk.",
          icon: Icons.water_drop_rounded,
          crops: ["Tomato"],
        ),
        TipItem(
          title: "Onion: avoid late heavy irrigation",
          description:
              "Reduce irrigation near maturity to improve bulb curing and reduce rot.",
          icon: Icons.opacity_rounded,
          crops: ["Onion"],
        ),
      ],
    ),
    TipCategory(
      name: "Pest & Disease Monitoring",
      icon: Icons.bug_report_outlined,
      color: Color(0xFF9A5B2E),
      tips: [
        TipItem(
          title: "Inspect leaves regularly",
          description:
              "Check underside of leaves 2–3 times a week for eggs, spots, curling, or holes.",
          icon: Icons.search_rounded,
        ),
        TipItem(
          title: "Act early",
          description:
              "Early control is easier and cheaper than treating a severe infestation.",
          icon: Icons.flash_on_rounded,
        ),
        TipItem(
          title: "Remove infected parts",
          description:
              "Cut and destroy infected leaves/branches to reduce spreading.",
          icon: Icons.content_cut_rounded,
        ),
        TipItem(
          title: "Keep field clean",
          description:
              "Weeds and leftover crop debris often host pests and diseases.",
          icon: Icons.cleaning_services_rounded,
        ),
        TipItem(
          title: "Tomato: watch for blight early",
          description:
              "Look for dark spots on leaves/stems after humid weather. Remove infected leaves and avoid wet foliage at night.",
          icon: Icons.coronavirus_rounded,
          crops: ["Tomato"],
        ),
        TipItem(
          title: "Onion: check thrips damage",
          description:
              "Silvery streaks and leaf curling are common thrips signs. Monitor weekly and act early.",
          icon: Icons.bug_report_rounded,
          crops: ["Onion"],
        ),
      ],
    ),
    TipCategory(
      name: "Fertilizer & Soil Basics",
      icon: Icons.eco_outlined,
      color: Color(0xFF4F6B3A),
      tips: [
        TipItem(
          title: "Use compost/organic matter",
          description:
              "Compost improves soil structure, water holding capacity, and long-term fertility.",
          icon: Icons.grass_rounded,
        ),
        TipItem(
          title: "Apply fertilizer based on crop stage",
          description:
              "Too much fertilizer at the wrong time can reduce yield and increase disease risk.",
          icon: Icons.science_rounded,
        ),
        TipItem(
          title: "Don’t overuse urea",
          description:
              "Excess nitrogen causes weak growth and attracts pests. Balance with other nutrients.",
          icon: Icons.balance_rounded,
        ),
        TipItem(
          title: "Maintain soil moisture after fertilizing",
          description:
              "Light irrigation after applying fertilizer helps nutrient uptake (avoid heavy flooding).",
          icon: Icons.opacity_rounded,
        ),
        TipItem(
          title: "Tomato: calcium helps fruit quality",
          description:
              "Balanced nutrition (including calcium) supports better fruit set and reduces blossom end rot risk.",
          icon: Icons.science_rounded,
          crops: ["Tomato"],
        ),
        TipItem(
          title: "Onion: avoid excess nitrogen late",
          description:
              "Too much nitrogen near bulb formation can reduce storage quality and increase diseases.",
          icon: Icons.warning_rounded,
          crops: ["Onion"],
        ),
      ],
    ),
  ];

  static List<TipItem> get _allTips =>
      categories.expand((c) => c.tips).toList(growable: false);

  @override
  State<TipsScreen> createState() => _TipsScreenState();
}

class _TipsScreenState extends State<TipsScreen> {
  static const int _filterAll = -1;
  static const int _filterSaved = -2;

  final TextEditingController _searchCtrl = TextEditingController();
  final Set<String> _saved = <String>{};

  String _query = "";
  int _filter = _filterAll;
  String _crop = TipsScreen.cropAll;
  int _shuffle = 0;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // ───────────── helpers ─────────────

  bool _isSaved(TipItem t) => _saved.contains(t.title);

  void _toggleSave(TipItem t) {
    HapticFeedback.selectionClick();
    setState(() {
      if (!_saved.remove(t.title)) _saved.add(t.title);
    });
  }

  bool _matchesCrop(TipItem t) {
    if (_crop == TipsScreen.cropAll) return true;
    if (t.crops.isEmpty) return true;
    return t.crops.contains(_crop);
  }

  Future<void> _copy(TipItem t) async {
    await Clipboard.setData(
      ClipboardData(text: "${t.title}\n${t.description}"),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: _Palette.forest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(3),
            side: const BorderSide(color: _Palette.brass),
          ),
          duration: const Duration(seconds: 2),
          content: Text(
            "Tip copied",
            style: _serif(color: Colors.white, size: 14, italic: true),
          ),
        ),
      );
  }

  TipItem _tipOfTheDay() {
    final base = DateTime(2024, 1, 1);
    final days = DateTime.now().difference(base).inDays.abs();
    final filtered = TipsScreen._allTips.where(_matchesCrop).toList();
    final list = filtered.isEmpty ? TipsScreen._allTips : filtered;
    return list[(days + _shuffle) % list.length];
  }

  TipCategory _categoryOf(TipItem tip) {
    for (final c in TipsScreen.categories) {
      if (c.tips.contains(tip)) return c;
    }
    return TipsScreen.categories.first;
  }

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return "Good morning";
    if (h < 17) return "Good afternoon";
    return "Good evening";
  }

  String get _dateLabel {
    const m = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    final d = DateTime.now();
    return "${d.day} ${m[d.month - 1]} ${d.year}";
  }

  List<MapEntry<TipCategory, List<TipItem>>> _visible() {
    final q = _query.trim().toLowerCase();
    final result = <MapEntry<TipCategory, List<TipItem>>>[];

    for (var i = 0; i < TipsScreen.categories.length; i++) {
      if (_filter >= 0 && _filter != i) continue;
      final cat = TipsScreen.categories[i];

      final tips = cat.tips.where((t) {
        if (_filter == _filterSaved && !_isSaved(t)) return false;
        if (!_matchesCrop(t)) return false;
        if (q.isEmpty) return true;
        return t.title.toLowerCase().contains(q) ||
            t.description.toLowerCase().contains(q) ||
            cat.name.toLowerCase().contains(q);
      }).toList();

      if (tips.isNotEmpty) result.add(MapEntry(cat, tips));
    }
    return result;
  }

  // ───────────── build ─────────────

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? _Palette.darkBg : _Palette.lightBg;
    final ink = isDark ? _Palette.darkInk : _Palette.lightInk;
    final visible = _visible();

    return Scaffold(
      backgroundColor: bg,
      body: ListView(
        padding: EdgeInsets.zero,
        physics: const BouncingScrollPhysics(),
        children: [
          _header(context),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _searchField(isDark, ink),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _tipOfTheDayCard(isDark, ink),
          ),
          const SizedBox(height: 22),
          _sectionLabel("By crop", ink),
          const SizedBox(height: 8),
          _cropTabs(ink),
          const SizedBox(height: 18),
          _sectionLabel("By topic", ink),
          const SizedBox(height: 10),
          _filterChips(isDark, ink),
          const SizedBox(height: 22),
          if (visible.isEmpty)
            _emptyState(isDark, ink)
          else
            ...visible.map(
              (e) => Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: _categorySection(
                  TipsScreen.categories.indexOf(e.key),
                  e.key,
                  e.value,
                  isDark,
                  ink,
                ),
              ),
            ),
          _ornament(ink),
          const SizedBox(height: 28),
        ],
      ),
    );
  }

  // ───────────── small decorative pieces ─────────────

  Widget _doubleRule(Color color) => Column(
        children: [
          Container(height: 1, color: color),
          const SizedBox(height: 3),
          Container(height: 1, color: color),
        ],
      );

  Widget _ornament(Color ink) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 48),
        child: Row(
          children: [
            Expanded(child: Container(height: 1, color: _tint(ink, 0.18))),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text("◆",
                  style: TextStyle(fontSize: 9, color: _Palette.brass)),
            ),
            Expanded(child: Container(height: 1, color: _tint(ink, 0.18))),
          ],
        ),
      );

  Widget _sectionLabel(String text, Color ink) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Text(
              text.toUpperCase(),
              style: _serif(
                color: _tint(ink, 0.6),
                size: 11,
                weight: FontWeight.w700,
                spacing: 2.2,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(child: Container(height: 1, color: _tint(ink, 0.12))),
          ],
        ),
      );

  // ───────────── header (masthead) ─────────────

  Widget _header(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    final total = TipsScreen._allTips.length;

    Widget stat(String v, String l, {bool highlight = false}) => Expanded(
          child: Column(
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (c, a) =>
                    FadeTransition(opacity: a, child: c),
                child: Text(
                  v,
                  key: ValueKey(v),
                  style: _serif(
                    color: highlight ? _Palette.brassLight : Colors.white,
                    size: 22,
                    weight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                l.toUpperCase(),
                style: _serif(
                  color: _tint(Colors.white, 0.6),
                  size: 10,
                  spacing: 1.8,
                ),
              ),
            ],
          ),
        );

    Widget vline() => Container(
          width: 1,
          height: 30,
          color: _tint(Colors.white, 0.2),
        );

    return Container(
      padding: EdgeInsets.fromLTRB(20, top + 14, 20, 20),
      decoration: const BoxDecoration(
        color: _Palette.forest,
        border: Border(bottom: BorderSide(color: _Palette.brass, width: 3)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              if (Navigator.of(context).canPop())
                InkWell(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      border: Border.all(color: _tint(Colors.white, 0.4)),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: const Icon(Icons.arrow_back_rounded,
                        color: Colors.white, size: 18),
                  ),
                )
              else
                const SizedBox(width: 30),
              Expanded(
                child: Text(
                  "SMART FARM SHEBA",
                  textAlign: TextAlign.center,
                  style: _serif(
                    color: _Palette.brassLight,
                    size: 11.5,
                    weight: FontWeight.w700,
                    spacing: 3,
                  ),
                ),
              ),
              const SizedBox(width: 30),
            ],
          ),
          const SizedBox(height: 14),
          _doubleRule(_tint(_Palette.brassLight, 0.8)),
          const SizedBox(height: 16),
          Text(
            "The Farming Guide",
            textAlign: TextAlign.center,
            style: _serif(
              color: Colors.white,
              size: 31,
              weight: FontWeight.w700,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Simple habits for healthier crops and better yield.",
            textAlign: TextAlign.center,
            style: _serif(
              color: _tint(Colors.white, 0.75),
              size: 13.5,
              italic: true,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          _doubleRule(_tint(_Palette.brassLight, 0.8)),
          const SizedBox(height: 8),
          Text(
            "$_greeting  ·  $_dateLabel",
            style: _serif(
              color: _tint(Colors.white, 0.65),
              size: 12,
              italic: true,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              stat("$total", "tips"),
              vline(),
              stat("${TipsScreen.categories.length}", "topics"),
              vline(),
              stat("${_saved.length}", "saved", highlight: true),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────── search ─────────────

  Widget _searchField(bool isDark, Color ink) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? _Palette.darkCard : _Palette.lightCard,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: _tint(ink, 0.25)),
      ),
      child: TextField(
        controller: _searchCtrl,
        onChanged: (v) => setState(() => _query = v),
        style: _serif(color: ink, size: 15),
        cursorColor: _Palette.brass,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: "Search tips, e.g. urea, drip, weeds",
          hintStyle: _serif(color: _tint(ink, 0.45), size: 14.5, italic: true),
          prefixIcon: Icon(Icons.search_rounded, color: _tint(ink, 0.55)),
          suffixIcon: _query.isEmpty
              ? null
              : IconButton(
                  icon: Icon(Icons.close_rounded, color: _tint(ink, 0.55)),
                  onPressed: () {
                    _searchCtrl.clear();
                    setState(() => _query = "");
                  },
                ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  // ───────────── crop tabs (underlined text) ─────────────

  Widget _cropTabs(Color ink) {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: TipsScreen.crops.length,
        separatorBuilder: (_, __) => const SizedBox(width: 22),
        itemBuilder: (_, i) {
          final c = TipsScreen.crops[i];
          final selected = _crop == c;

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _crop = c);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: selected ? _Palette.brass : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Text(
                c,
                style: _serif(
                  color: selected ? ink : _tint(ink, 0.55),
                  size: 15,
                  weight: selected ? FontWeight.w700 : FontWeight.w400,
                  italic: !selected,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ───────────── tip of the day ─────────────

  Widget _tipOfTheDayCard(bool isDark, Color ink) {
    final tod = _tipOfTheDay();
    final cat = _categoryOf(tod);
    final saved = _isSaved(tod);
    final card = isDark ? _Palette.darkCard : _Palette.lightCard;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 380),
      switchInCurve: Curves.easeOutCubic,
      transitionBuilder: (child, anim) =>
          FadeTransition(opacity: anim, child: child),
      child: Container(
        key: ValueKey("${tod.title}::$_crop"),
        width: double.infinity,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: card,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: _Palette.brass, width: 1.5),
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(18, 14, 8, 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            border: Border.all(color: _tint(_Palette.brass, 0.5)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.wb_sunny_outlined,
                      size: 16, color: _Palette.brass),
                  const SizedBox(width: 8),
                  Text(
                    "TIP OF THE DAY",
                    style: _serif(
                      color: _Palette.brass,
                      size: 11.5,
                      weight: FontWeight.w700,
                      spacing: 2.2,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: saved ? "Remove bookmark" : "Save tip",
                    onPressed: () => _toggleSave(tod),
                    icon: Icon(
                      saved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: saved ? _Palette.brass : _tint(ink, 0.5),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Text(
                  tod.title,
                  style: _serif(
                    color: ink,
                    size: 21,
                    weight: FontWeight.w700,
                    height: 1.25,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Text(
                  tod.description,
                  style: _serif(
                    color: _tint(ink, 0.78),
                    size: 14.5,
                    italic: true,
                    height: 1.55,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(height: 1, color: _tint(ink, 0.12)),
              Row(
                children: [
                  Icon(cat.icon, size: 14, color: cat.color),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      cat.name,
                      overflow: TextOverflow.ellipsis,
                      style: _serif(color: _tint(ink, 0.7), size: 12.5),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => setState(() => _shuffle++),
                    style: TextButton.styleFrom(
                      foregroundColor: _Palette.brass,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    icon: const Icon(Icons.shuffle_rounded, size: 17),
                    label: Text(
                      "Another tip",
                      style: _serif(
                        color: _Palette.brass,
                        size: 13.5,
                        weight: FontWeight.w700,
                        italic: true,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────── topic filter chips ─────────────

  Widget _filterChips(bool isDark, Color ink) {
    final items = <_ChipData>[
      _ChipData(_filterAll, "All", Icons.apps_rounded, _Palette.forest, null),
      _ChipData(_filterSaved, "Saved", Icons.bookmark_border_rounded,
          _Palette.brass, _saved.length),
      for (var i = 0; i < TipsScreen.categories.length; i++)
        _ChipData(
          i,
          TipsScreen.categories[i].name,
          TipsScreen.categories[i].icon,
          TipsScreen.categories[i].color,
          null,
        ),
    ];

    final baseColor = isDark ? _Palette.darkCard : _Palette.lightCard;

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final d = items[i];
          final selected = _filter == d.id;
          // In dark mode the forest chip needs to stay legible
          final fill =
              d.id == _filterAll && isDark ? _Palette.leafDark : d.color;

          return GestureDetector(
            onTap: () => setState(() => _filter = d.id),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: selected ? fill : baseColor,
                borderRadius: BorderRadius.circular(3),
                border: Border.all(
                  color: selected ? fill : _tint(ink, 0.25),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(d.icon,
                      size: 16, color: selected ? Colors.white : d.color),
                  const SizedBox(width: 7),
                  Text(
                    d.label,
                    style: _serif(
                      size: 13.5,
                      weight: FontWeight.w700,
                      color: selected ? Colors.white : ink,
                    ),
                  ),
                  if (d.badge != null && d.badge! > 0) ...[
                    const SizedBox(width: 7),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 1),
                      decoration: BoxDecoration(
                        color: selected
                            ? _tint(Colors.white, 0.28)
                            : _tint(d.color, 0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Text(
                        "${d.badge}",
                        style: _serif(
                          size: 11.5,
                          weight: FontWeight.w700,
                          color: selected ? Colors.white : ink,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ───────────── category section ─────────────

  Widget _categorySection(
    int index,
    TipCategory cat,
    List<TipItem> tips,
    bool isDark,
    Color ink,
  ) {
    final cardColor = isDark ? _Palette.darkCard : _Palette.lightCard;
    final numeral = index >= 0 && index < _romans.length ? _romans[index] : "";

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: _tint(ink, 0.25)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Chapter heading
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "$numeral.",
                  style: _serif(
                    color: cat.color,
                    size: 26,
                    weight: FontWeight.w700,
                    italic: true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cat.name,
                        style: _serif(
                          color: ink,
                          size: 18,
                          weight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        tips.length == cat.tips.length
                            ? "${tips.length} practical tips"
                            : "${tips.length} of ${cat.tips.length} tips",
                        style: _serif(
                          color: _tint(ink, 0.6),
                          size: 12.5,
                          italic: true,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(cat.icon, color: _tint(cat.color, 0.8), size: 24),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 2),
            child: _doubleRule(_tint(cat.color, 0.55)),
          ),

          for (var i = 0; i < tips.length; i++) ...[
            _tipRow(cat, tips[i], ink),
            if (i != tips.length - 1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Container(height: 1, color: _tint(ink, 0.10)),
              ),
          ],
        ],
      ),
    );
  }

  Widget _tipRow(TipCategory cat, TipItem tip, Color ink) {
    final saved = _isSaved(tip);

    return InkWell(
      onLongPress: () => _copy(tip),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 14, 6, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: _tint(cat.color, 0.45)),
              ),
              child: Icon(tip.icon, size: 18, color: cat.color),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tip.title,
                    style: _serif(
                      color: ink,
                      size: 15.5,
                      weight: FontWeight.w700,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    tip.description,
                    style: _serif(
                      color: _tint(ink, 0.72),
                      size: 14,
                      height: 1.5,
                    ),
                  ),
                  if (tip.crops.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: tip.crops.take(2).map((c) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(2),
                            border: Border.all(color: _tint(cat.color, 0.5)),
                          ),
                          child: Text(
                            c.toUpperCase(),
                            style: _serif(
                              color: cat.color,
                              size: 10.5,
                              weight: FontWeight.w700,
                              spacing: 1.2,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ],
              ),
            ),
            Column(
              children: [
                IconButton(
                  visualDensity: VisualDensity.compact,
                  tooltip: saved ? "Remove bookmark" : "Save tip",
                  onPressed: () => _toggleSave(tip),
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (c, a) =>
                        ScaleTransition(scale: a, child: c),
                    child: Icon(
                      saved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      key: ValueKey(saved),
                      size: 22,
                      color: saved ? _Palette.brass : _tint(ink, 0.4),
                    ),
                  ),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  tooltip: "Copy tip",
                  onPressed: () => _copy(tip),
                  icon: Icon(Icons.copy_rounded,
                      size: 18, color: _tint(ink, 0.35)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ───────────── empty state ─────────────

  Widget _emptyState(bool isDark, Color ink) {
    final bool noSaved = _filter == _filterSaved && _query.trim().isEmpty;
    final cropHint = _crop == TipsScreen.cropAll ? "" : " for $_crop";

    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 20, 32, 28),
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: _Palette.brass, width: 1.5),
            ),
            child: Icon(
              noSaved ? Icons.bookmark_add_outlined : Icons.search_off_rounded,
              size: 32,
              color: _Palette.brass,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            noSaved ? "No saved tips yet" : "No tips found$cropHint",
            style: _serif(color: ink, size: 18, weight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            noSaved
                ? "Tap the bookmark on any tip to keep it here."
                : "Try a different word or clear the search.",
            textAlign: TextAlign.center,
            style: _serif(
                color: _tint(ink, 0.6), size: 14, italic: true, height: 1.4),
          ),
          if (!noSaved && _query.isNotEmpty) ...[
            const SizedBox(height: 14),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: _Palette.forest,
                side: const BorderSide(color: _Palette.brass),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(3)),
              ),
              onPressed: () {
                _searchCtrl.clear();
                setState(() => _query = "");
              },
              child: Text("Clear search", style: _serif(color: ink, size: 14)),
            ),
          ],
        ],
      ),
    );
  }
}

class _ChipData {
  final int id;
  final String label;
  final IconData icon;
  final Color color;
  final int? badge;

  const _ChipData(this.id, this.label, this.icon, this.color, this.badge);
}
