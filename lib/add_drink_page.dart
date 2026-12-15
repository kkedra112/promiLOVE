import 'package:material_ui/material_ui.dart';
import 'drink_type.dart';

void showAddDrinkPage(BuildContext context) {
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (context) => Scaffold(
        appBar: AppBar(
          title: const Text("Dodaj napój"),
          titleSpacing: 0.0,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          toolbarHeight: 48.0,
          shadowColor: Theme.of(context).colorScheme.shadow,
          elevation: 4.0,
          surfaceTintColor: const Color(0x00000000),
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: defaultDrinkTypes.length,
          itemBuilder: (context, index) {
            final drink = defaultDrinkTypes[index];
            final alcoholPercent = (drink.alcoholContent * 100).toStringAsFixed(
              (drink.alcoholContent * 100) % 1 == 0 ? 0 : 1,
            );

            return Card(
              margin: const EdgeInsets.only(bottom: 12.0),
              child: ListTile(
                leading: Icon(drink.iconData, size: 32.0),
                title: Text(
                  drink.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Zawartość alkoholu: $alcoholPercent%"),
                onTap: () {
                  // Obsługa kliknięcia napoju w kolejnych issues
                },
              ),
            );
          },
        ),
      ),
    ),
  );
}