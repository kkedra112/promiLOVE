import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import 'add_drink_page.dart';
import 'drink_entry.dart';
import 'settings_page.dart';

const double addButtonSize = 80;
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alkoholove',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: .fromARGB(255, 0, 32, 64), brightness: .dark),
        pageTransitionsTheme: PageTransitionsTheme(
          builders: {
            TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          },
        ),
      ),
      home: const HomeScreen(title: 'Alkoholove'),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.title});
  final String title;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<DrinkEntry> _entries = [];

  void _addDrinkEntry(DrinkEntry entry) {
    setState(() {
      _entries.add(entry);
    });
  }

  String _formatTime(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String _formatVolume(double volume) {
    return volume % 1 == 0 ? volume.toInt().toString() : volume.toString();
  }

  String _formatAlcoholPercent(double alcoholContent) {
    final percent = alcoholContent * 100;
    return percent.toStringAsFixed(percent % 1 == 0 ? 0 : 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          IconButton(
            onPressed: () => showSettingsPage(context),
            icon: Icon(Icons.settings_rounded),
            iconSize: 28,
          ),
        ],
        toolbarHeight: 48.0,
        shadowColor: Theme.of(context).colorScheme.shadow,
        elevation: 4.0,
      ),
      body: _entries.isEmpty
          ? const Center(
              child: Text('Brak dodanych napojów'),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 100.0),
              itemCount: _entries.length,
              itemBuilder: (context, index) {
                final entry = _entries[_entries.length - 1 - index];
                final drink = entry.drinkType;
                final volumeText = _formatVolume(entry.volume);
                final alcoholText = _formatAlcoholPercent(drink.alcoholContent);
                final timeText = _formatTime(entry.timeOfDrink);

                return Card(
                  margin: const EdgeInsets.only(bottom: 12.0),
                  child: ListTile(
                    leading: Icon(drink.iconData, size: 32.0),
                    title: Text(
                      drink.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('$alcoholText% • $volumeText ml'),
                    trailing: Text(
                      timeText,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: SizedBox(
        width: addButtonSize,
        height: addButtonSize,
        child: FloatingActionButton(
          shape: CircleBorder(),
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          onPressed: () => showAddDrinkPage(context, onAddDrink: _addDrinkEntry),
          elevation: 4.0,
          child: Icon(Icons.add_rounded, size: addButtonSize / 2),
        ),
      ),
    );
  }
}