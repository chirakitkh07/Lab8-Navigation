import 'package:flutter/material.dart';

void main() {
  runApp(const LabApp());
}

class LabApp extends StatelessWidget {
  const LabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Lab',
      // ✅ 1. ใช้ Material 3 และ ColorScheme สี Indigo
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const DashboardPage(),
        '/actions': (_) => const ActionsPage(),
        '/communication': (_) => const CommunicationPage(),
        '/containment': (_) => const ContainmentPage(),
        '/navigation': (_) => const NavigationDemoPage(),
        '/selection': (_) => const SelectionPage(),
        '/textinput': (_) => const TextInputPage(),
      },
    );
  }
}

//////////////////////////////////////////////////////////////
// DASHBOARD (MENU) PAGE - ปรับเป็น Grid สวยงาม
//////////////////////////////////////////////////////////////

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  final List<Map<String, dynamic>> menuItems = const [
    {
      'title': 'Actions',
      'icon': Icons.touch_app,
      'route': '/actions',
      'color': Colors.blue,
    },
    {
      'title': 'Communication',
      'icon': Icons.message,
      'route': '/communication',
      'color': Colors.green,
    },
    {
      'title': 'Containment',
      'icon': Icons.layers,
      'route': '/containment',
      'color': Colors.orange,
    },
    {
      'title': 'Navigation',
      'icon': Icons.map,
      'route': '/navigation',
      'color': Colors.red,
    },
    {
      'title': 'Selection',
      'icon': Icons.check_box,
      'route': '/selection',
      'color': Colors.purple,
    },
    {
      'title': 'Text Inputs',
      'icon': Icons.text_fields,
      'route': '/textinput',
      'color': Colors.teal,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Widgets Lab"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 คอลัมน์
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.2,
          ),
          itemCount: menuItems.length,
          itemBuilder: (context, index) {
            final item = menuItems[index];
            return _buildMenuCard(context, item);
          },
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, Map<String, dynamic> item) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, item['route']),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [item['color'].withOpacity(0.7), item['color']],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item['icon'], size: 48, color: Colors.white),
              const SizedBox(height: 8),
              Text(
                item['title'],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
// ACTIONS - เพิ่ม FAB Extended
//////////////////////////////////////////////////////////////

class ActionsPage extends StatelessWidget {
  const ActionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Actions")),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        label: const Text("Create"),
        icon: const Icon(Icons.edit),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton(
              onPressed: () {},
              child: const Text("Filled Button (Primary)"),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {},
              child: const Text("Outlined Button"),
            ),
            const SizedBox(height: 10),
            TextButton(onPressed: () {}, child: const Text("Text Button")),
            const SizedBox(height: 20),
            const Text("Button types in Material 3"),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
// COMMUNICATION - เพิ่ม Dialog
//////////////////////////////////////////////////////////////

class CommunicationPage extends StatelessWidget {
  const CommunicationPage({super.key});

  void _showSnack(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Action successful!"),
        action: SnackBarAction(label: "Undo", onPressed: () {}),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirm"),
        content: const Text("Do you want to proceed?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Communication")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.info_outline),
              onPressed: () => _showSnack(context),
              label: const Text("Show SnackBar"),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.warning_amber),
              onPressed: () => _showDialog(context),
              label: const Text("Show Alert Dialog"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.errorContainer,
                foregroundColor: Theme.of(context).colorScheme.onErrorContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
// CONTAINMENT - Card สวยขึ้น
//////////////////////////////////////////////////////////////

class ContainmentPage extends StatelessWidget {
  const ContainmentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
      appBar: AppBar(title: const Text("Containment")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(Icons.album),
                  title: Text("Photo Album"),
                  subtitle: Text("Vacation 2023"),
                ),
                Container(
                  height: 150,
                  color: Colors.grey[300],
                  alignment: Alignment.center,
                  child: const Icon(Icons.image, size: 50, color: Colors.grey),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(onPressed: () {}, child: const Text("Share")),
                      TextButton(
                        onPressed: () {},
                        child: const Text("Explore"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
// NAVIGATION DEMO - เหมือนเดิมแต่ปรับ UI
//////////////////////////////////////////////////////////////

class NavigationDemoPage extends StatelessWidget {
  const NavigationDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Navigator")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SubPage()),
              ),
              child: const Text("Go to SubPage (Push)"),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Go Back Home (Pop)"),
            ),
          ],
        ),
      ),
    );
  }
}

class SubPage extends StatelessWidget {
  const SubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sub Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.subdirectory_arrow_right, size: 60),
            const SizedBox(height: 20),
            const Text("This is a pushed page"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Back"),
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
// SELECTION - เพิ่ม Switch และ Radio
//////////////////////////////////////////////////////////////

class SelectionPage extends StatefulWidget {
  const SelectionPage({super.key});

  @override
  State<SelectionPage> createState() => _SelectionPageState();
}

class _SelectionPageState extends State<SelectionPage> {
  bool isChecked = false;
  bool isSwitched = true;
  int selectedRadio = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Selection")),
      body: ListView(
        children: [
          CheckboxListTile(
            title: const Text("Checkbox Option"),
            subtitle: Text("Status: ${isChecked ? 'Checked' : 'Unchecked'}"),
            value: isChecked,
            onChanged: (v) => setState(() => isChecked = v!),
          ),
          const Divider(),
          SwitchListTile(
            title: const Text("Switch Option"),
            subtitle: const Text("Enable notifications"),
            value: isSwitched,
            onChanged: (v) => setState(() => isSwitched = v),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Radio Options:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          RadioListTile(
            title: const Text("Option 1"),
            value: 1,
            groupValue: selectedRadio,
            onChanged: (v) => setState(() => selectedRadio = v!),
          ),
          RadioListTile(
            title: const Text("Option 2"),
            value: 2,
            groupValue: selectedRadio,
            onChanged: (v) => setState(() => selectedRadio = v!),
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
// TEXT INPUT - แสดงผลแบบ Realtime
//////////////////////////////////////////////////////////////

class TextInputPage extends StatefulWidget {
  const TextInputPage({super.key});

  @override
  State<TextInputPage> createState() => _TextInputPageState();
}

class _TextInputPageState extends State<TextInputPage> {
  final TextEditingController _controller = TextEditingController();
  String displayText = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Text Input")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              onChanged: (text) {
                setState(() {
                  displayText = text;
                });
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Type something...",
                prefixIcon: Icon(Icons.edit),
                helperText: "Type above to see changes below",
              ),
            ),
            const SizedBox(height: 30),
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.visibility),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        displayText.isEmpty
                            ? "Waiting for input..."
                            : displayText,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
