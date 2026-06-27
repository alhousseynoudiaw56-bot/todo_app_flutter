import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
  List<String> todos = [];
  List<bool> todosFaits = [];

  TextEditingController controller = TextEditingController();

  void ajouterTache() {
    String texte = controller.text;
    if (texte.isNotEmpty) {
      setState(() {
        todos.add(texte);
        todosFaits.add(false);
      });
      controller.clear();
    }
  }

  void basculerTache(int index) {
    setState(() {
      todosFaits[index] = !todosFaits[index];
    });
  }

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
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      labelText: 'Nouvelle tache',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: ajouterTache,
                  child: const Text('Ajouter'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: todosFaits[index],
                        onChanged: (valeur) {
                          basculerTache(index);
                        },
                      ),
                      title: Text(
                        todos[index],
                        style: TextStyle(
                          decoration: todosFaits[index]
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          color: todosFaits[index] ? Colors.grey : Colors.black,
                        ),
                      ),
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