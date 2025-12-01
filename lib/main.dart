import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bottom Nav Assignment',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Controllers للصفحة الرئيسية
  final TextEditingController _firstController = TextEditingController();
  final TextEditingController _secondController = TextEditingController();

  // صفحات الـ BottomNavigationBar
  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = <Widget>[
      _buildHomePage(),
      _buildSearchPage(),
      _buildSettingsPage(),
      _buildAccountPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bottom Navigation Demo'),
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Account',
          ),
        ],
      ),
    );
  }

  // ================== Home Page ==================
  Widget _buildHomePage() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Home Page',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _firstController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'First Text Field',
              hintText: 'Enter some text here',
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _secondController,
            readOnly: true,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Second Text Field',
              hintText: 'Copied text will appear here',
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _secondController.text = _firstController.text;
              });
            },
            child: const Text('Copy First to Second'),
          ),
        ],
      ),
    );
  }

  // ================== Search Page ==================
  Widget _buildSearchPage() {
    final List<String> items = [
      'Search Item 1',
      'Search Item 2',
      'Search Item 3',
      'Search Item 4',
      'Search Item 5',
      'Search Item 6',
    ];

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.search),
          title: Text(items[index]),
          subtitle: Text('Subtitle for ${items[index]}'),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            // ممكن تضيف أي اكشن هنا
          },
        );
      },
    );
  }

  // ================== Settings Page ==================
  Widget _buildSettingsPage() {
    return ListView(
      children: [
        const ListTile(
          leading: Icon(Icons.lock),
          title: Text('Change Password'),
        ),
        SwitchListTile(
          secondary: const Icon(Icons.notifications),
          title: const Text('Enable Notifications'),
          value: true,
          onChanged: (value) {
            // مجرد مثال، ما فيه منطق حقيقي
          },
        ),
        const ListTile(
          leading: Icon(Icons.language),
          title: Text('Language'),
          subtitle: Text('English'),
        ),
      ],
    );
  }

  // ================== Account Page ==================
  Widget _buildAccountPage() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Account Page',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 24),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('User Name'),
            subtitle: Text('student@example.com'),
          ),
          ListTile(
            leading: Icon(Icons.calendar_today),
            title: Text('Member Since'),
            subtitle: Text('2024'),
          ),
        ],
      ),
    );
  }
}