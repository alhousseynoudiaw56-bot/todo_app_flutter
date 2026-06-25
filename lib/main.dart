import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
lApp(
      title: 'Todo App',
      home: const MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // 1. Notre liste de tâches
  List<String> todos = [];

  // 1bis. Pour chaque tâche, est-elle cochée (faite) ou pas ?
  // todosFaits[i] correspond toujours à todos[i]
  List<bool> todosFaits = [];

  // 2. Pour lire ce qu’on tape
  TextEditingController controller = TextEditingController();

  void ajouterTache() {
    String texte = controller.text;
    if (texte.isNotEmpty) {
      setState(() {
        todos.add(texte); // On ajoute le texte
        todosFaits.add(false); // La nouvelle tâche n'est pas faite par défaut
      });
      controller.clear(); // On vide le champ
    }
  }

  // Coche / décoche la tâche à l'index donné
  void basculerTache(int index) {
    setState(() {
      todosFaits[index] = !todosFaits[index]; // on inverse vrai/faux
    });
  }

  // Supprime la tâche à l'index donné
  void supprimerTache(int index) {
    setState(() {
      todos.removeAt(index);
      todosFaits.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Ligne : Champ + Bouton
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      labelText: 'Nouvelle tâche',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: ajouterTache, // On appelle la fonction
                  child: const Text('Ajouter'),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Afficher la liste
            Expanded(
              child: ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      // Case à cocher à gauche
                      leading: Checkbox(
                        value: todosFaits[index],
                        onChanged: (valeur) {
                          basculerTache(index);
                        },
                      ),
                      // Texte de la tâche (barré si elle est faite)
                      title: Text(
                        todos[index],
                        style: TextStyle(
                          decoration: todosFaits[index]
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          color: todosFaits[index] ? Colors.grey : Colors.black,
                        ),
                      ),
                      // Bouton de suppression à droite
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          supprimerTache(index);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}