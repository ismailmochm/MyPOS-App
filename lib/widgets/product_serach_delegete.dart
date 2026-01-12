import 'package:flutter/material.dart';

class ProductSerachDelegete extends SearchDelegate<String> {
  final List<String> products = [
    'Laptop',
    'Mouse',
    'Keyboard',
    'Monitor',
    'Printer',
  ];

  /* ===== ACTION (CLEAR BUTTON) ===== */
  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
    ];
  }

  /* ===== LEADING (BACK BUTTON) ===== */
  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, ''),
    );
  }

  /* ===== RESULT ===== */
  @override
  Widget buildResults(BuildContext context) {
    final result = products
        .where((e) => e.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView.builder(
      itemCount: result.length,
      itemBuilder: (_, i) => ListTile(
        title: Text(result[i]),
        onTap: () => close(context, result[i]),
      ),
    );
  }

  /* ===== SUGGESTION ===== */
  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestion = products
        .where((e) => e.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView.builder(
      itemCount: suggestion.length,
      itemBuilder: (_, i) => ListTile(
        title: Text(suggestion[i]),
        onTap: () {
          query = suggestion[i];
          showResults(context);
        },
      ),
    );
  }
}
