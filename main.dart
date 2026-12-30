import 'package:flutter/material.dart';

void main() => runApp(const NovaApp());

const bg = Color(0xFF080817);
const panel = Color(0xFF15162D);
const blue = Color(0xFF367BFF);
const purple = Color(0xFF9B5CFF);

class NovaApp extends StatelessWidget {
  const NovaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'NOVA VISUALS',
    debugShowCheckedModeBanner: false,
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(seedColor: purple, brightness: Brightness.dark),
    ),
    home: const NovaHome(),
  );
}

class NovaHome extends StatefulWidget {
  const NovaHome({super.key});
  @override
  State<NovaHome> createState() => _NovaHomeState();
}

class _NovaHomeState extends State<NovaHome> {
  int tab = 0;
  String version = '1.21.4';
  String profile = 'Balanced';
  double ram = 3, chunks = 12;
  bool shaders = true, shadows = true, water = true, clouds = true;
  bool bloom = true, particles = true, vsync = true, motionBlur = false;

  void msg(String s) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(s), backgroundColor: panel));

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(children: [
      const _Glow(),
      SafeArea(child: Column(children: [
        _header(),
        Expanded(child: IndexedStack(index: tab, children: [
          _home(), _graphics(), _game(), _about()
        ])),
        _nav(),
      ])),
    ]),
  );

  Widget _header() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
    child: Row(children: [
      Container(width: 42, height: 42,
        decoration: BoxDecoration(gradient: const LinearGradient(colors: [blue,purple]),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: purple.withOpacity(.4), blurRadius: 18)]),
        child: const Icon(Icons.bolt, color: Colors.white)),
      const SizedBox(width: 12),
      const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('NOVA VISUALS', style: TextStyle(fontWeight: FontWeight.w900,
          letterSpacing: 2, fontSize: 16)),
        Text('MINECRAFT EXPERIENCE', style: TextStyle(color: Colors.white54,
          fontSize: 9, letterSpacing: 1.5)),
      ]),
      const Spacer(),
      const Icon(Icons.circle, color: Color(0xFF55DDA5), size: 9),
      const SizedBox(width: 6),
      const Text('READY', style: TextStyle(fontSize: 10, letterSpacing: 1)),
    ]),
  );

  Widget _nav() => Container(
    margin: const EdgeInsets.fromLTRB(14, 8, 14, 12),
    padding: const EdgeInsets.symmetric(vertical: 8),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.white12)),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
      _navItem(Icons.dashboard, 'Главная', 0),
      _navItem(Icons.tune, 'Графика', 1),
      _navItem(Icons.sports_esports, 'Игра', 2),
      _navItem(Icons.info_outline, 'О проекте', 3),
    ]),
  );

  Widget _navItem(IconData icon, String name, int i) => InkWell(
    onTap: () => setState(() => tab = i),
    child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: tab == i ? purple : Colors.white54),
        const SizedBox(height: 3),
        Text(name, style: TextStyle(fontSize: 10,
          color: tab == i ? Colors.white : Colors.white54)),
      ])),
  );

  Widget _home() => ListView(padding: const EdgeInsets.all(18), children: [
    Container(padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: [Color(0xFF192B59), Color(0xFF30204E), Color(0xFF17172E)]),
        border: Border.all(color: blue.withOpacity(.4))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('YOUR WORLD.\nYOUR RULES.', style: TextStyle(
          fontSize: 29, fontWeight: FontWeight.w900, height: 1.12)),
        const SizedBox(height: 8),
        const Text('Настрой свой Minecraft под себя.',
          style: TextStyle(color: Color(0xFFC6C8E8))),
        const SizedBox(height: 22),
        SizedBox(width: double.infinity, child: FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: purple,
            padding: const EdgeInsets.symmetric(vertical: 16)),
          onPressed: () => msg('Игровой движок пока не подключён. Кнопка станет рабочей после интеграции Minecraft.'),
          icon: const Icon(Icons.play_arrow), label: const Text('ЗАПУСТИТЬ MINECRAFT'))),
      ])),
    const SizedBox(height: 20), _heading('БЫСТРЫЙ СТАТУС'),
    Row(children: [
      Expanded(child: _stat('ВЕРСИЯ', version, Icons.layers)),
      const SizedBox(width: 10),
      Expanded(child: _stat('ПРОФИЛЬ', profile, Icons.speed)),
    ]),
    const SizedBox(height: 18), _heading('БЫСТРЫЕ НАСТРОЙКИ'),
    _switch('Шейдеры', 'Визуальные эффекты', Icons.auto_awesome, shaders,
      (v) => setState(() => shaders = v)),
    _switch('Тени', 'Динамическое освещение', Icons.wb_shade, shadows,
      (v) => setState(() => shadows = v)),
    _switch('Красивая вода', 'Отражения и прозрачность', Icons.water, water,
      (v) => setState(() => water = v)),
    _note('Важно', 'Переключатели пока меняют настройки интерфейса. Для применения к игре понадобятся игровые моды и подключение движка.'),
  ]);

  Widget _graphics() => ListView(padding: const EdgeInsets.all(18), children: [
    _pageTitle('Графика', 'Создай свой визуальный стиль'),
    _heading('ПРОФИЛЬ ПРОИЗВОДИТЕЛЬНОСТИ'),
    Wrap(spacing: 8, children: ['FPS','Balanced','Ultra'].map((p) =>
      ChoiceChip(label: Text(p), selected: profile == p,
        selectedColor: purple.withOpacity(.4),
        onSelected: (_) => setState(() => profile = p))).toList()),
    const SizedBox(height: 18), _heading('ПАМЯТЬ'),
    _slider('Выделенная RAM', '${ram.toStringAsFixed(1)} GB', ram, 1, 6,
      (v) => setState(() => ram = v)),
    const SizedBox(height: 14), _heading('ДАЛЬНОСТЬ ПРОРИСОВКИ'),
    _slider('Чанки', '${chunks.round()}', chunks, 4, 24,
      (v) => setState(() => chunks = v)),
    const SizedBox(height: 18), _heading('ВИЗУАЛЬНЫЕ ЭФФЕКТЫ'),
    _switch('Шейдеры', 'Свет и атмосфера', Icons.auto_awesome, shaders,
      (v) => setState(() => shaders = v)),
    _switch('Тени', 'Объёмные тени объектов', Icons.wb_shade, shadows,
      (v) => setState(() => shadows = v)),
    _switch('Вода', 'Отражения и прозрачность', Icons.water, water,
      (v) => setState(() => water = v)),
    _switch('Объёмные облака', 'Детальное небо', Icons.cloud, clouds,
      (v) => setState(() => clouds = v)),
    _switch('Bloom', 'Свечение ярких объектов', Icons.flare, bloom,
      (v) => setState(() => bloom = v)),
    _switch('Размытие движения', 'Motion blur', Icons.blur_on, motionBlur,
      (v) => setState(() => motionBlur = v)),
    _switch('VSync', 'Синхронизация кадров', Icons.sync, vsync,
      (v) => setState(() => vsync = v)),
    _switch('Частицы', 'Эффекты окружения', Icons.grain, particles,
      (v) => setState(() => particles = v)),
    OutlinedButton.icon(onPressed: () => setState(() {
      profile = 'Balanced'; ram = 3; chunks = 12;
      shaders = shadows = water = clouds = bloom = particles = vsync = true;
      motionBlur = false;
    }), icon: const Icon(Icons.restart_alt), label: const Text('СБРОСИТЬ НАСТРОЙКИ')),
  ]);

  Widget _game() => ListView(padding: const EdgeInsets.all(18), children: [
    _pageTitle('Игровой профиль', 'Версия и параметры запуска'),
    _heading('ВЕРСИЯ MINECRAFT JAVA'),
    _card(DropdownButtonFormField<String>(
      value: version, dropdownColor: panel, decoration: const InputDecoration(
        labelText: 'Выбери версию', border: InputBorder.none),
      items: ['1.21.4','1.21.1','1.20.4','1.20.1','1.19.4']
        .map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
      onChanged: (v) => setState(() => version = v ?? version))),
    const SizedBox(height: 18), _heading('ТЕКУЩИЕ ПАРАМЕТРЫ'),
    _stat('ПРОФИЛЬ', profile, Icons.tune),
    const SizedBox(height: 9), _stat('ПАМЯТЬ', '${ram.toStringAsFixed(1)} GB', Icons.memory),
    const SizedBox(height: 9), _stat('ДАЛЬНОСТЬ', '${chunks.round()} чанков', Icons.visibility),
    const SizedBox(height: 18),
    _note('Следующий этап', 'Выбор версии пока работает внутри меню. Для загрузки и запуска Minecraft Java нужно подключить настоящий лаунчер, авторизацию и игровые файлы.'),
  ]);

  Widget _about() => ListView(padding: const EdgeInsets.all(18), children: [
    _pageTitle('О NOVA VISUALS', 'A new way to experience Minecraft'),
    _card(const Column(children: [
      Icon(Icons.bolt, color: purple, size: 58),
      SizedBox(height: 12),
      Text('NOVA VISUALS', style: TextStyle(fontWeight: FontWeight.w900,
        fontSize: 22, letterSpacing: 2)),
      SizedBox(height: 8),
      Text('Version 0.2 • Interface preview',
        style: TextStyle(color: Colors.white54)),
      SizedBox(height: 18),
      Text('Проект лаунчера и визуальной панели для Minecraft Java. Интерфейс уже готов как основа. Подключение игрового движка, загрузки модов и шейдеров — отдельный этап разработки.',
        textAlign: TextAlign.center, style: TextStyle(height: 1.5, color: Color(0xFFCAC9E0))),
    ])),
    const SizedBox(height: 18), _heading('ПЛАН ПРОЕКТА'),
    _feature('Неоновый интерфейс', true),
    _feature('Настройки графики', true),
    _feature('Профили производительности', true),
    _feature('Подключение Minecraft Java', false),
    _feature('Установка шейдеров и модов', false),
    _feature('Авторизация и управление версиями', false),
  ]);

  Widget _pageTitle(String t, String s) => Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(t, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
      const SizedBox(height: 5), Text(s, style: const TextStyle(color: Colors.white54)),
    ]));

  Widget _heading(String s) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(s, style: const TextStyle(color: Colors.white54,
      fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.4)));

  Widget _card(Widget child) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.white12)), child: child);

  Widget _stat(String t, String v, IconData icon) => Expanded(child: _card(Row(children: [
    Icon(icon, color: purple), const SizedBox(width: 9),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(t, style: const TextStyle(fontSize: 9, color: Colors.white54)),
      Text(v, overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontWeight: FontWeight.bold)),
    ])),
  ])));

  Widget _switch(String t, String sub, IconData icon, bool value, ValueChanged<bool> fn) =>
    _card(SwitchListTile(contentPadding: EdgeInsets.zero, secondary: Icon(icon, color: purple),
      title: Text(t, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      subtitle: Text(sub, style: const TextStyle(fontSize: 11, color: Colors.white54)),
      value: value, activeColor: purple, onChanged: fn));

  Widget _slider(String t, String v, double n, double min, double max, ValueChanged<double> fn) =>
    _card(Column(children: [
      Row(children: [Text(t), const Spacer(), Text(v, style: const TextStyle(color: purple))]),
      Slider(value: n.clamp(min,max), min: min, max: max,
        divisions: (max-min).round(), activeColor: purple, onChanged: fn),
    ]));

  Widget _note(String t, String s) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: const Color(0xFF18213B),
      borderRadius: BorderRadius.circular(15), border: Border.all(color: blue.withOpacity(.3))),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Icon(Icons.info_outline, color: blue), const SizedBox(width: 10),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(t, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4), Text(s, style: const TextStyle(
          fontSize: 12, height: 1.4, color: Color(0xFFB7BBD8))),
      ])),
    ]));

  Widget _feature(String s, bool done) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(children: [
      Icon(done ? Icons.check_circle : Icons.radio_button_unchecked,
        color: done ? const Color(0xFF55DDA5) : Colors.white38, size: 18),
      const SizedBox(width: 10), Text(s, style: TextStyle(
        color: done ? Colors.white : Colors.white54)),
    ]));
}

class _Glow extends StatelessWidget {
  const _Glow();
  @override
  Widget build(BuildContext context) => const IgnorePointer(child: Stack(children: [
    Positioned(top: -140, right: -100, child: _Orb(color: Color(0x229B5CFF))),
    Positioned(bottom: 40, left: -150, child: _Orb(color: Color(0x22367BFF))),
  ]));
}
class _Orb extends StatelessWidget {
  final Color color;
  const _Orb({required this.color});
  @override
  Widget build(BuildContext context) => Container(width: 300, height: 300,
    decoration: BoxDecoration(shape: BoxShape.circle,
      boxShadow: [BoxShadow(color: color, blurRadius: 100, spreadRadius: 35)]));
}
