import 'package:countries_todo_app/presentations/home_screen/widget/empty_state.dart';
import 'package:flutter/material.dart';

class CountriesScreen extends StatefulWidget {
  final bool byCode;
  const CountriesScreen({super.key, required this.byCode});

  @override
  State<CountriesScreen> createState() => _CountriesScreenState();
}

class _CountriesScreenState extends State<CountriesScreen> {
  final List<Map<String, String>> _countries = const [
    {"name": "Nigeria", "code": "+234"},
    {"name": "United States", "code": "+1"},
    {"name": "United Kingdom", "code": "+44"},
    {"name": "Canada", "code": "+1"},
    {"name": "Germany", "code": "+49"},
    {"name": "France", "code": "+33"},
    {"name": "Kenya", "code": "+254"},
    {"name": "India", "code": "+91"},
    {"name": "Brazil", "code": "+55"},
    {"name": "Australia", "code": "+61"},
    {"name": "China", "code": "+86"},
    {"name": "Japan", "code": "+81"},
    {"name": "South Africa", "code": "+27"},
    {"name": "Egypt", "code": "+20"},
    {"name": "Mexico", "code": "+52"},
  ];

  String _query = '';

  List<Map<String, String>> get _filtered {
    final q = _query.toLowerCase();
    var list = _countries.where((c) {
      if (widget.byCode) return c['code']!.toLowerCase().contains(q);
      return c['name']!.toLowerCase().contains(q);
    }).toList();

    if (widget.byCode) {
      list.sort((a, b) => a['code']!.compareTo(b['code']!));
    } else {
      list.sort((a, b) => a['name']!.compareTo(b['name']!));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.byCode ? 'Countries by code' : 'Countries by name';
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: widget.byCode
                    ? 'Search code, e.g. +1'
                    : 'Search country name',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Row(
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const Spacer(),
                Text('${_filtered.length} results'),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _filtered.isEmpty
                ? const EmptyState(message: 'No countries match your search')
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    itemBuilder: (context, i) {
                      final c = _filtered[i];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(child: Text(c['name']![0])),
                          title: Text(c['name']!),
                          subtitle: Text('Dial code: ${c['code']}'),
                          trailing: widget.byCode
                              ? Text(
                                  c['code']!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                              : null,
                          onTap: () {},
                        ),
                      );
                    },
                    separatorBuilder: (_, __) => const SizedBox(height: 6),
                    itemCount: _filtered.length,
                  ),
          ),
        ],
      ),
    );
  }
}
