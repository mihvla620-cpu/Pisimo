import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() => runApp(const PisimoApp());

class PisimoApp extends StatelessWidget {
  const PisimoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pisimo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          brightness: Brightness.light,
        ),
      ),
      home: const PisimoHomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PisimoHomeScreen extends StatefulWidget {
  const PisimoHomeScreen({super.key});

  @override
  State<PisimoHomeScreen> createState() => _PisimoHomeScreenState();
}

class _PisimoHomeScreenState extends State<PisimoHomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _folders = ["Все", "Семья", "Личные", "Работа"];
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _folders.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pisimo', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: Colors.orange,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.orange,
          tabs: _folders.map((f) => Tab(text: f)).toList(),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.orange),
              accountName: Text("Михаил", style: TextStyle(fontWeight: FontWeight.bold)),
              accountEmail: Text("Канал: @mihvlaMusic"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Colors.orange, size: 40),
              ),
            ),
            ..._folders.map((f) => ListTile(
              leading: const Icon(Icons.folder_outlined, color: Colors.orange),
              title: Text(f),
            )),
          ],
        ),
      ),
      body: Column(
        children: [
          // БЛОК ИСТОРИЙ И ЖИВЫХ ЭФИРОВ
          _buildStoriesSection(),
          const Divider(height: 1),
          // СПИСОК ЧАТОВ
          Expanded(
            child: ListView.builder(
              itemCount: 15,
              itemBuilder: (context, index) => ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.orangeAccent,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                title: Text("Чат №${index + 1}"),
                subtitle: const Text("Последнее сообщение в мессенджере Pisimo..."),
                trailing: const Text("17:44", style: TextStyle(fontSize: 12, color: Colors.grey)),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateOptions(context),
        backgroundColor: Colors.orange,
        child: const Icon(Icons.edit, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Чаты"),
          BottomNavigationBarItem(icon: Icon(Icons.contacts), label: "Контакты"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Настройки"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Профиль"),
        ],
      ),
    );
  }

  Widget _buildStoriesSection() => SizedBox(
        height: 115,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          children: [
            _buildStoryItem("Моя история", Icons.add, isPrimary: true, onTap: () {
              _showStoryMenu(context);
            }),
            _buildStoryItem("Яндекс Live", Icons.live_tv, isLive: true, onTap: () {
              Navigator.push(context, MaterialPageRoute(
                // Запускаем реальный тестовый видеопоток через плеер
                builder: (context) => const LiveStreamScreen(streamUrl: "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4")
              ));
            }),
            _buildStoryItem("Твой участок", Icons.wb_sunny_outlined),
            _buildStoryItem("Мир Супер", Icons.games_outlined),
          ],
        ),
      );

  Widget _buildStoryItem(String title, IconData icon, {bool isPrimary = false, bool isLive = false, VoidCallback? onTap}) =>
      GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isLive ? Colors.red : (isPrimary ? Colors.orange : Colors.grey.shade300),
                    width: 2,
                  ),
                ),
                child: CircleAvatar(
                  radius: 28,
                  backgroundColor: isLive ? Colors.red.shade100 : Colors.orange.shade50,
                  child: Icon(icon, color: isLive ? Colors.red : Colors.orange, size: 24),
                ),
              ),
              const SizedBox(height: 4),
              SizedBox(
                width: 68,
                child: Text(
                  title,
                  style: const TextStyle(fontSize: 10),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: Center,
                ),
              ),
            ],
          ),
        ),
      );

  void _showStoryMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Wrap(
          children: [
            ListTile(leading: const Icon(Icons.image, color: Colors.orange), title: const Text("Опубликовать фото")),
            ListTile(leading: const Icon(Icons.videocam, color: Colors.orange), title: const Text("Записать видео")),
            ListTile(leading: const Icon(Icons.live_tv, color: Colors.red), title: const Text("Начать трансляцию")),
          ],
        ),
      ),
    );
  }

  void _showCreateOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(leading: const Icon(Icons.group, color: Colors.orange), title: const Text("Создать группу")),
            ListTile(leading: const Icon(Icons.campaign, color: Colors.orange), title: const Text("Создать канал")),
          ],
        ),
      ),
    );
  }
}

// --- ЭКРАН ЖИВОГО ЭФИРА (ПЛЕЕР) ---
class LiveStreamScreen extends StatefulWidget {
  final String streamUrl;
  const LiveStreamScreen({super.key, required this.streamUrl});

  @override
  State<LiveStreamScreen> createState() => _LiveStreamScreenState();
}

class _LiveStreamScreenState extends State<LiveStreamScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.streamUrl))
      ..initialize().then((_) {
        setState(() {}); // Перерисовываем экран, когда видео готово
        _controller.play(); // Сразу запускаем эфир
        _controller.setLooping(true); // Зацикливаем для теста
      });
  }

  @override
  void dispose() {
    _controller.dispose(); // Обязательно освобождаем память смартфона
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("Прямой эфир", style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: _controller.value.isInitialized
            ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              )
            : const CircularProgressIndicator(color: Colors.orange), // Крутилка загрузки
      ),
    );
  }
}

