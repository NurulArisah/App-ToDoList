import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/task_input.dart';
import '../widgets/task_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0; // 0 = All, 1 = Active, 2 = Done

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);

    // Pilih list sesuai filter index
    final tasks = _selectedIndex == 0
        ? taskProvider.tasks
        : _selectedIndex == 1
            ? taskProvider.activeTasks
            : taskProvider.doneTasks;

    return Scaffold(
      body: Row(
        children: [
          // 👈 Sidebar NavigationRail
          NavigationRail(
            backgroundColor: const Color(0xFF647FBC),
            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            labelType: NavigationRailLabelType.all,
            minWidth: 100,
            minExtendedWidth: 200,
            unselectedIconTheme: const IconThemeData(color: Color(0xFFFAFDD6)),
            selectedIconTheme: const IconThemeData(
              color: Color(0xFFAED6CF),
              size: 28,
            ),
            unselectedLabelTextStyle: const TextStyle(color: Color(0xFFFAFDD6)),
            selectedLabelTextStyle: const TextStyle(
              color: Color(0xFFAED6CF),
              fontWeight: FontWeight.bold,
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.list),
                label: Text("All"),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.pending_actions),
                label: Text("Active"),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.check_box),
                label: Text("Done"),
              ),
            ],
          ),

          // 👉 Konten utama
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                  "To-Do List App",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF647FBC),
                    fontSize: 30,
                  )
                  ?? const TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
                  ),
                ),
                const TaskInput(), // widget input
                Expanded(
                  child: ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (ctx, i) => TaskItem(task: tasks[i]),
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
