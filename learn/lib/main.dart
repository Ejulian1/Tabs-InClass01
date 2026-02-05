import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: TabsNonScrollableDemo());
  }
}

class TabsNonScrollableDemo extends StatefulWidget {
  const TabsNonScrollableDemo({super.key});

  @override
  State<TabsNonScrollableDemo> createState() => _TabsNonScrollableDemoState();
}

class _TabsNonScrollableDemoState extends State<TabsNonScrollableDemo>
    with SingleTickerProviderStateMixin, RestorationMixin {
  late final TabController _tabController;
  final RestorableInt tabIndex = RestorableInt(0);

  @override
  String? get restorationId => 'tab_non_scrollable_demo';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(tabIndex, 'tab_index');
    _tabController.index = tabIndex.value;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() => tabIndex.value = _tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    tabIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Tabs Demo'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          tabs: [for (final t in tabs) Tab(text: t)],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Container(
            color: const Color.fromARGB(255, 212, 119, 150),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Hola this Tab 1!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Alert! Alert!'),
                          content: const Text('You are inside lab1 alert'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Close'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: const Text('Show Alert Dialog'),
                  ),
                ],
              ),
            ),
          ),

          Center(
            child: Image.network(
              'cutecow.png',
              width: 300,
              height: 300,
            ),
          ),

          Center(
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('this is a sanckbar'),
                  ),
                );
              },
              child: const Text('click click click'),
            ),
          ),

      ListView(
             children: const [
               Card(
                child: ListTile(
                  title: Text('Dog'),
                    subtitle: Text('bark brk bark'),
               ),
    ),
    Card(
      child: ListTile(
        title: Text('cat'),
        subtitle: Text('mewo meow meow'),
      ),
    ),
  ],
),
        ],
      ),
    );
  }
}
