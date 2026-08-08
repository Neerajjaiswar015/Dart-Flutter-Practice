// Day 3 — second screen: receives data via Navigator arguments and
// displays it with ListView.builder or GridView.builder.

import 'package:flutter/material.dart';
import '../models/item.dart';

class ItemListScreen extends StatefulWidget {
  const ItemListScreen({super.key});

  @override
  State<ItemListScreen> createState() => _ItemListScreenState();
}

class _ItemListScreenState extends State<ItemListScreen> {
  bool _showGrid = false;

  @override
  Widget build(BuildContext context) {
    final items = ModalRoute.of(context)!.settings.arguments as List<Item>;

    return Scaffold(
      appBar: AppBar(
        title: Text('Items (${items.length})'),
        actions: [
          IconButton(
            icon: Icon(_showGrid ? Icons.view_list : Icons.grid_view),
            tooltip: _showGrid ? 'Show as list' : 'Show as grid',
            onPressed: () => setState(() => _showGrid = !_showGrid),
          ),
        ],
      ),
      body: items.isEmpty
          ? const Center(child: Text('No items yet'))
          : _showGrid
          ? GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.1,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) => _ItemCard(item: items[index]),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Card(
                  child: ListTile(
                    title: Text(item.title),
                    subtitle: item.note.isNotEmpty ? Text(item.note) : null,
                  ),
                );
              },
            ),
    );
  }
}

class _ItemCard extends StatelessWidget {
  final Item item;

  const _ItemCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            if (item.note.isNotEmpty)
              Text(item.note, style: TextStyle(color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }
}
