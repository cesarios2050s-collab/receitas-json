import 'package:flutter/material.dart';

class ReceitaListaPage extends StatelessWidget {
  final String categoria;
  final List<dynamic> receitas;

  const ReceitaListaPage({
    super.key,
    required this.categoria,
    required this.receitas,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(categoria)),
      body: ListView.builder(
        itemCount: receitas.length,
        itemBuilder: (context, index) {
          final item = receitas[index];

          return Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              leading: Image.network(
                item['image'],
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              title: Text(item['name']),
              subtitle: Text(item['difficulty']),
            ),
          );
        },
      ),
    );
  }
}