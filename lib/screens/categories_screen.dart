import 'package:flutter/material.dart';

class CategoriesTab extends StatelessWidget {
  const CategoriesTab({super.key, required this.onBack});
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final items = const [
      _CategoryItem(icon: '🔥', title: 'Top News', subtitle: 'Breaking news and trending stories'),
      _CategoryItem(icon: '🏛️', title: 'Politics', subtitle: 'Government and political updates'),
      _CategoryItem(icon: '💼', title: 'Economy', subtitle: 'Business and economic news'),
      _CategoryItem(icon: '⚽', title: 'Sports', subtitle: 'Sports updates and achievements'),
      _CategoryItem(icon: '🏘️', title: 'Local', subtitle: 'Local community news'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 4, 16, 4),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: onBack,
              ),
              const SizedBox(width: 4),
              const Text('Categories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            itemBuilder: (context, i) {
              final item = items[i];
              return _CategoryCard(item: item, onTap: () {});
            },
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemCount: items.length,
          ),
        ),
      ],
    );
  }
}

class _CategoryItem {
  final String icon;
  final String title;
  final String subtitle;
  const _CategoryItem({required this.icon, required this.title, required this.subtitle});
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.item, required this.onTap});
  final _CategoryItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black12),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2))],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Text(item.icon, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text(item.subtitle, style: const TextStyle(color: Colors.black54)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.black45),
            ],
          ),
        ),
      ),
    );
  }
}
