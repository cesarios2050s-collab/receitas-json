import 'package:flutter/material.dart';
import '../services/receita_service.dart';
import 'receita_lista_page.dart';

class ReceitaPage extends StatelessWidget {
  const ReceitaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categorias')),
      body: FutureBuilder<List<dynamic>>(
        future: getReceitas(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          }

          final receitas = snapshot.data ?? [];

         
          final Map<String, List<dynamic>> categorias = {};

          for (var r in receitas) {
            final cat = r['cuisine'] ?? 'Outros';

            categorias.putIfAbsent(cat, () => []);
            categorias[cat]!.add(r);
          }

          return ListView(
            children: categorias.entries.map((entry) {
              return Card(
                margin: const EdgeInsets.all(12),
                child: ListTile(
                  title: Text(entry.key),
                  subtitle: Text('${entry.value.length} receitas'),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ReceitaListaPage(
                          categoria: entry.key,
                          receitas: entry.value,
                        ),
                      ),
                    );
                  },
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}