import 'package:flutter/material.dart';
import 'categories_screen.dart';
import 'bookmarks_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const routeName = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  late final List<Widget> _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = [
      _HomeTab(onTapProfile: () => setState(() => _currentIndex = 3)),
      CategoriesTab(onBack: () => setState(() => _currentIndex = 0)),
      BookmarksTab(onBack: () => setState(() => _currentIndex = 0)),
      ProfileTab(
        onBack: () => setState(() => _currentIndex = 0),
        onOpenSavedArticles: () => setState(() => _currentIndex = 2),
        onOpenSaved: () => setState(() => _currentIndex = 2),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _tabs[_currentIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.category_outlined), selectedIcon: Icon(Icons.category), label: 'Categories'),
          NavigationDestination(icon: Icon(Icons.bookmark_border), selectedIcon: Icon(Icons.bookmark), label: 'Bookmarks'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab({required this.onTapProfile});
  final VoidCallback onTapProfile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.article, color: Colors.red),
                ),
                const SizedBox(width: 8),
                Text('DariNaba', style: theme.textTheme.titleLarge?.copyWith(color: Colors.red, fontWeight: FontWeight.bold)),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
                IconButton(onPressed: onTapProfile, icon: const Icon(Icons.person_outline)),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search news...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 44,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              children: const [
                _Chip(label: 'Top News', selected: true),
                _Chip(label: 'Politics'),
                _Chip(label: 'Economy'),
                _Chip(label: 'Sports'),
              ],
            ),
          ),
        ),
        SliverList.builder(
          itemBuilder: (context, index) => const _NewsCard(index: 0),
          itemCount: 6,
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, this.selected = false});
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) {},
        selectedColor: Colors.red,
        labelStyle: TextStyle(color: selected ? Colors.white : Colors.black87),
        side: BorderSide(color: selected ? Colors.red : Colors.black12),
      ),
    );
  }
}

class _NewsCard extends StatelessWidget {
  const _NewsCard({required this.index});
  final int index;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.network(
                  'https://picsum.photos/seed/news$index/800/450',
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: index.isEven ? Colors.red.shade50 : Colors.green.shade50,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(index.isEven ? 'Local' : 'Economy', style: TextStyle(color: index.isEven ? Colors.red : Colors.green, fontWeight: FontWeight.w600, fontSize: 12)),
                        ),
                        const Spacer(),
                        Text('2h ago', style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      index.isEven
                          ? 'Bhutan Achieves Carbon Negative Status for Fifth Consecutive Year'
                          : 'New Trade Agreement Signed with Regional Partners',
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'The Kingdom of Bhutan continues to lead the world in environmental conservation, maintaining its carbon...',
                      style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black87),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: const [
                        _IconText(icon: Icons.favorite_border, text: '342'),
                        SizedBox(width: 16),
                        _IconText(icon: Icons.mode_comment_outlined, text: '28'),
                        SizedBox(width: 16),
                        _IconText(icon: Icons.share_outlined, text: 'Share'),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _IconText extends StatelessWidget {
  const _IconText({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: Colors.black54),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(color: Colors.black87)),
      ],
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(title, style: Theme.of(context).textTheme.titleLarge),
    );
  }
}
