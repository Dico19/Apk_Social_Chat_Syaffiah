import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// ===============================
/// KONFIGURASI USER (GANTI DI SINI)
/// ===============================
const String kUserDisplayName = 'Syaffiah'; // ganti dengan nama kamu
const String kUserUsername = '@syaffiah'; // ganti username kamu
const String kUserEmail = 'syaffiah@example.com'; // ganti email kamu

// Foto profil kamu (yang hitam)
const String kProfilePhotoPath = 'assets/profile.jpeg';

// Foto-foto user lain (teman, orang di feed/notif/chat)
const List<String> kOtherUserPhotos = [
  'assets/user1.jpeg',
  'assets/user2.jpg',
  'assets/user3.jpg',
  'assets/user4.jpg',
  'assets/user5.jpg',
  'assets/user6.jpg',
  'assets/user7.jpg',
];

ImageProvider getUserAvatarImage(int index) {
  return AssetImage(kOtherUserPhotos[index % kOtherUserPhotos.length]);
}

/// MyApp sekarang Stateful supaya bisa ganti tema (light / dark)
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  void _toggleTheme(bool value) {
    setState(() {
      _isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Sosial Chat',
      debugShowCheckedModeBanner: false,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.dark,
      ),
      home: MainScreen(isDarkMode: _isDarkMode, onChangedTheme: _toggleTheme),
    );
  }
}

/// Halaman utama dengan BottomNavigationBar (5 tab)
class MainScreen extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onChangedTheme;

  const MainScreen({
    super.key,
    required this.isDarkMode,
    required this.onChangedTheme,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // List halaman (5 layar)
  final List<Widget> _pages = const [
    FeedPage(),
    ChatListPage(),
    CreatePostPage(),
    NotificationsPage(),
    ProfilePage(),
  ];

  // Judul AppBar per tab
  final List<String> _titles = const [
    'Beranda',
    'Chat',
    'Buat Posting',
    'Notifikasi',
    'Profil',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _showSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature (dummy, belum di-implementasi)')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        // ikon menu kiri atas buat buka Drawer
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(context).openDrawer(),
            );
          },
        ),
      ),

      /// NAVIGATION DRAWER
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const UserAccountsDrawerHeader(
                accountName: Text(kUserDisplayName),
                accountEmail: Text(kUserEmail),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage(kProfilePhotoPath),
                ),
              ),
              SwitchListTile(
                title: const Text('Mode Gelap'),
                secondary: const Icon(Icons.dark_mode_outlined),
                value: widget.isDarkMode,
                onChanged: (value) {
                  widget.onChangedTheme(value);
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: const Text('Settings'),
                onTap: () {
                  Navigator.pop(context); // tutup drawer
                  _showSoon(context, 'Settings');
                },
              ),
              ListTile(
                leading: const Icon(Icons.help_outline),
                title: const Text('Help'),
                onTap: () {
                  Navigator.pop(context);
                  _showSoon(context, 'Help');
                },
              ),
              const Spacer(),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () {
                  Navigator.pop(context);
                  _showSoon(context, 'Logout');
                },
              ),
            ],
          ),
        ),
      ),

      body: IndexedStack(index: _currentIndex, children: _pages),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Posting',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Notif',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

/// =========================
/// 1. Halaman Beranda / Feed
/// =========================
class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dummyPosts = List.generate(
      10,
      (index) => {
        'username': 'user_$index',
        'time': '2 jam lalu',
        'content': 'Ini adalah postingan ke-$index di forum mini kita.',
      },
    );

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: dummyPosts.length,
      itemBuilder: (context, index) {
        final post = dummyPosts[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(backgroundImage: getUserAvatarImage(index)),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post['username']!,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          post['time']!,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(post['content']!),
                const SizedBox(height: 8),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.thumb_up_alt_outlined),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.comment_outlined),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.share_outlined),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// =====================
/// 2. Halaman List Chat
/// =====================
class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dummyChats = List.generate(
      8,
      (index) => {
        'name': 'Teman $index',
        'lastMessage': 'Pesan terakhir dari Teman $index...',
        'time': '10:${index}0',
      },
    );

    return ListView.builder(
      itemCount: dummyChats.length,
      itemBuilder: (context, index) {
        final chat = dummyChats[index];
        return ListTile(
          leading: CircleAvatar(backgroundImage: getUserAvatarImage(index)),
          title: Text(chat['name']!),
          subtitle: Text(chat['lastMessage']!),
          trailing: Text(
            chat['time']!,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    ChatDetailPage(name: chat['name']!, avatarIndex: index),
              ),
            );
          },
        );
      },
    );
  }
}

/// =======================
/// 2b. Halaman Detail Chat
/// =======================
class ChatDetailPage extends StatelessWidget {
  final String name;
  final int avatarIndex;

  const ChatDetailPage({
    super.key,
    required this.name,
    required this.avatarIndex,
  });

  @override
  Widget build(BuildContext context) {
    final messages = [
      'Halo, apa kabar?',
      'Lagi coba bikin app Flutter nih.',
      'Mantap, semangat terus ya!',
      'Siap, terima kasih 🙌',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(backgroundImage: getUserAvatarImage(avatarIndex)),
            const SizedBox(width: 8),
            Text(name),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final isMe = index.isEven;
                return Align(
                  alignment: isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isMe
                          ? Theme.of(context).colorScheme.primaryContainer
                          : Theme.of(context).colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(messages[index]),
                  ),
                );
              },
            ),
          ),
          const _MessageInputBar(),
        ],
      ),
    );
  }
}

/// Bar input pesan di bawah detail chat (dummy)
class _MessageInputBar extends StatefulWidget {
  const _MessageInputBar();

  @override
  State<_MessageInputBar> createState() => _MessageInputBarState();
}

class _MessageInputBarState extends State<_MessageInputBar> {
  final TextEditingController _controller = TextEditingController();

  void _send() {
    if (_controller.text.trim().isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Kirim (dummy): ${_controller.text}')),
    );
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8.0,
        ).copyWith(bottom: 8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  hintText: 'Tulis pesan...',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(onPressed: _send, icon: const Icon(Icons.send)),
          ],
        ),
      ),
    );
  }
}

/// =======================
/// 3. Halaman Buat Posting
/// =======================
class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final TextEditingController _controller = TextEditingController();

  void _submitPost() {
    if (_controller.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi dulu postingannya ya 🙂')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Posting dikirim (dummy): ${_controller.text}')),
    );
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _controller,
            maxLines: 6,
            decoration: const InputDecoration(
              hintText: 'Bagikan sesuatu ke forum...',
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.icon(
              onPressed: _submitPost,
              icon: const Icon(Icons.send),
              label: const Text('Posting'),
            ),
          ),
        ],
      ),
    );
  }
}

/// =======================
/// 4. Halaman Notifikasi
/// =======================
class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dummyNotifs = [
      'User_1 menyukai postinganmu.',
      'Teman 2 mengomentari postinganmu.',
      'Ada 3 pesan baru di chat.',
      'Forum: ada topik baru yang mungkin kamu suka.',
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: dummyNotifs.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(backgroundImage: getUserAvatarImage(index)),
          title: Text(dummyNotifs[index]),
          subtitle: const Text('Baru saja'),
          onTap: () {},
        );
      },
    );
  }
}

/// =======================
/// 5. Halaman Profil User
/// =======================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage(kProfilePhotoPath),
          ),
          const SizedBox(height: 12),
          Text(
            kUserDisplayName,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(kUserUsername, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              _ProfileStat(label: 'Posting', value: '12'),
              _ProfileStat(label: 'Pengikut', value: '128'),
              _ProfileStat(label: 'Mengikuti', value: '87'),
            ],
          ),
          const SizedBox(height: 24),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('Bio', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 8),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Ini adalah bio singkat pengguna. Kamu bisa mengubahnya nanti '
              'ketika sudah terhubung dengan backend / database.',
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                // Di sini nanti bisa diarahkan ke halaman edit profil
              },
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Edit Profil (dummy)'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        Text(label),
      ],
    );
  }
}
