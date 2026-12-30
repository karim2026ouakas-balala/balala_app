import 'package:flutter/material.dart';

class HomeMapScreen extends StatefulWidget {
  const HomeMapScreen({super.key});

  @override
  State createState() => _HomeMapScreenState();
}

class _HomeMapScreenState extends State {
  String selectedLanguage = 'الإنجليزية';
  bool previewAllDoors = false;
  int xp = 0;

  static const Color yellow = Color(0xFFFFC107);
  static const Color amber = Color(0xFFFFA000);
  static const Color charcoal = Color(0xFF1E293B);

  final Map> doorsByLang = {
    'الإنجليزية': [
      {
        'title': 'الباب الأول: أفريقيا',
        'subtitle': 'بداية الرحلة والتأسيس (A1 - A2)',
        'unlocked': true,
        'countries': ['جنوب أفريقيا', 'نيجيريا'],
      },
      {
        'title': 'الباب الثاني: أوروبا',
        'subtitle': 'المحادثة والعمل (B1)',
        'unlocked': false,
        'countries': ['المملكة المتحدة'],
      },
      {
        'title': 'الباب الثالث: آسيا',
        'subtitle': 'الاحتراف والسياقات المتقدمة (B2 - C1)',
        'unlocked': false,
        'countries': ['سنغافورة'],
      },
    ],
    'الفرنسية': [
      {
        'title': 'الباب الأول: أفريقيا',
        'subtitle': 'أساسيات الفرنسية (A1)',
        'unlocked': true,
        'countries': ['المغرب'],
      },
      {
        'title': 'الباب الثاني: أوروبا',
        'subtitle': 'الحوارات اليومية (B1)',
        'unlocked': false,
        'countries': ['فرنسا'],
      },
      {
        'title': 'الباب الثالث: آسيا',
        'subtitle': 'تواصل متقدم (B2)',
        'unlocked': false,
        'countries': ['فيتنام'],
      },
    ],
    'الإسبانية': [
      {
        'title': 'الباب الأول: أفريقيا',
        'subtitle': 'التحيات والأساسيات (A1)',
        'unlocked': true,
        'countries': ['غينيا الاستوائية'],
      },
      {
        'title': 'الباب الثاني: أوروبا',
        'subtitle': 'المحادثة الإسبانية (B1)',
        'unlocked': false,
        'countries': ['إسبانيا'],
      },
      {
        'title': 'الباب الثالث: آسيا',
        'subtitle': 'مفردات متقدمة (B2)',
        'unlocked': false,
        'countries': ['الفلبين'],
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    final doors = doorsByLang[selectedLanguage] ?? doorsByLang['الإنجليزية']!;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: yellow,
        foregroundColor: charcoal,
        title: const Text(
          'Balala: Languages to the Top',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'معاينة كل الأبواب',
            icon: Icon(previewAllDoors ? Icons.lock_open : Icons.lock),
            onPressed: () => setState(() => previewAllDoors = !previewAllDoors),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Chip(
                backgroundColor: const Color(0xFFFFF3C4),
                avatar: const Icon(Icons.bolt, color: amber),
                label: Text('$xp XP'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: DropdownButtonFormField(
                  value: selectedLanguage,
                  decoration: InputDecoration(
                    labelText: 'اللغة',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: doorsByLang.keys
                      .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => selectedLanguage = v);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...doors.map((door) {
            final isUnlocked = (door['unlocked'] as bool) || previewAllDoors;
            final countries = List.from(door['countries'] as List);
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: isUnlocked ? amber : Colors.grey.shade300,
                  width: 2,
                ),
              ),
              child: ExpansionTile(
                initiallyExpanded: isUnlocked,
                leading: CircleAvatar(
                  backgroundColor: isUnlocked ? yellow : Colors.grey.shade300,
                  foregroundColor: charcoal,
                  child: Icon(isUnlocked ? Icons.door_front_door : Icons.lock),
                ),
                title: Text(
                  door['title'] as String,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(door['subtitle'] as String),
                children: countries.map((country) {
                  return ListTile(
                    leading: Icon(
                      isUnlocked ? Icons.flag : Icons.lock_outline,
                      color: isUnlocked ? amber : Colors.grey,
                    ),
                    title: Text(country),
                    trailing: const Icon(Icons.chevron_left),
                    onTap: () {
                      if (!isUnlocked) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('فعّل أيقونة القفل في الأعلى لمعاينة الباب.'),
                          ),
                        );
                        return;
                      }
                      setState(() => xp += 15);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('تم فتح مرحلة $country (+15 XP)')),
                      );
                    },
                  );
                }).toList(),
              ),
            );
          }),
        ],
      ),
    );
  }
}
