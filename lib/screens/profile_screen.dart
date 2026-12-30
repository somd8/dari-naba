import 'package:flutter/material.dart';
import '../main.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key, required this.onBack, required this.onOpenSavedArticles, required this.onOpenSaved});
  final VoidCallback onBack;
  final VoidCallback onOpenSavedArticles;
  final VoidCallback onOpenSaved;

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  bool notifications = true;
  bool darkMode = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (darkMode != isDark) darkMode = isDark;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 4, 16, 8),
          child: Row(
            children: [
              IconButton(icon: const Icon(Icons.arrow_back), onPressed: widget.onBack),
              const SizedBox(width: 4),
              const Text('Profile', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
        const Divider(height: 1),
        // Body
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            children: [
              // Profile summary
              Center(
                child: Builder(builder: (context) {
                  final profile = MyApp.of(context)?.profile;
                  final avatarColor = Colors.primaries[(profile?.avatarIndex ?? 0) % Colors.primaries.length].shade400;
                  return Column(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: avatarColor,
                        child: const Icon(Icons.person, color: Colors.white),
                      ),
                      const SizedBox(height: 8),
                      Text(profile?.name ?? 'Guest', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(profile?.email ?? '-', style: const TextStyle(color: Colors.black54)),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () => Navigator.of(context).pushNamed('/edit-profile'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('Edit Profile'),
                      ),
                    ],
                  );
                }),
              ),
              const SizedBox(height: 16),
              _SectionCard(children: [
                _NavTile(icon: Icons.bookmark_outline, title: 'Saved Articles', onTap: widget.onOpenSavedArticles),
                const Divider(height: 1),
                _NavTile(icon: Icons.favorite_border, title: 'Liked News', onTap: () {}),
              ]),
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Text('Settings', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: 8),
              _SectionCard(children: [
                SwitchListTile.adaptive(
                  secondary: const Icon(Icons.notifications_outlined),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  title: const Text('Notifications'),
                  subtitle: const Text('Get updates on breaking news'),
                  value: notifications,
                  onChanged: (v) => setState(() => notifications = v),
                ),
                const Divider(height: 1),
                SwitchListTile.adaptive(
                  secondary: const Icon(Icons.dark_mode_outlined),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  title: const Text('Dark Mode'),
                  subtitle: const Text('Switch to dark theme'),
                  value: darkMode,
                  onChanged: (v) {
                    MyApp.of(context)?.setThemeMode(v ? ThemeMode.dark : ThemeMode.light);
                    setState(() => darkMode = v);
                  },
                ),
              ]),
              const SizedBox(height: 16),
              _SectionCard(children: [
                _NavTile(title: 'About DariNaba', trailing: const Icon(Icons.chevron_right), onTap: () {}),
                const Divider(height: 1),
                _NavTile(title: 'Privacy Policy', trailing: const Icon(Icons.chevron_right), onTap: () {}),
                const Divider(height: 1),
                _NavTile(title: 'Terms of Service', trailing: const Icon(Icons.chevron_right), onTap: () {}),
              ]),
              const SizedBox(height: 16),
              InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {},
                child: Ink(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Sign Out', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({this.icon, required this.title, this.subtitle, this.trailing, required this.onTap});
  final IconData? icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: icon != null ? Icon(icon) : null,
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle!, style: const TextStyle(color: Colors.black54)) : null,
      trailing: trailing ?? const Icon(Icons.chevron_right),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
    );
  }
}
