import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Week 2 Flutter Task',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const Week2HomePage(),
    );
  }
}

class Week2HomePage extends StatefulWidget {
  const Week2HomePage({super.key});

  @override
  State<Week2HomePage> createState() => _Week2HomePageState();
}

class _Week2HomePageState extends State<Week2HomePage> {
  static const _counterKey = 'counter_value';
  static const _tasksKey = 'todo_tasks';

  int _counter = 0;
  List<String> _tasks = <String>[];
  final TextEditingController _taskController = TextEditingController();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = prefs.getInt(_counterKey) ?? 0;
      _tasks = prefs.getStringList(_tasksKey) ?? <String>[];
      _isLoading = false;
    });
  }

  Future<void> _saveCounter() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_counterKey, _counter);
  }

  Future<void> _saveTasks() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_tasksKey, _tasks);
  }

  void _increaseCounter() {
    setState(() {
      _counter++;
    });
    _saveCounter();
  }

  void _decreaseCounter() {
    setState(() {
      _counter--;
    });
    _saveCounter();
  }

  void _addTask() {
    final String task = _taskController.text.trim();
    if (task.isEmpty) return;

    setState(() {
      _tasks.add(task);
      _taskController.clear();
    });
    _saveTasks();
  }

  void _deleteTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
    _saveTasks();
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Week 2: State & Storage'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.calculate), text: 'Counter'),
              Tab(icon: Icon(Icons.checklist), text: 'To-Do List'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildCounterTab(),
            _buildTodoTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildCounterTab() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Counter Value',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Text(
            '$_counter',
            style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FilledButton.icon(
                onPressed: _decreaseCounter,
                icon: const Icon(Icons.remove),
                label: const Text('Decrease'),
              ),
              const SizedBox(width: 12),
              FilledButton.icon(
                onPressed: _increaseCounter,
                icon: const Icon(Icons.add),
                label: const Text('Increase'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTodoTab() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _taskController,
                  decoration: const InputDecoration(
                    labelText: 'New task',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _addTask(),
                ),
              ),
              const SizedBox(width: 10),
              FilledButton(
                onPressed: _addTask,
                child: const Text('Add'),
              ),
            ],
          ),
        ),
        Expanded(
          child: _tasks.isEmpty
              ? const Center(
                  child: Text(
                    'No tasks yet. Add your first task.',
                    style: TextStyle(fontSize: 16),
                  ),
                )
              : ListView.builder(
                  itemCount: _tasks.length,
                  itemBuilder: (context, index) {
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      child: ListTile(
                        title: Text(_tasks[index]),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _deleteTask(index),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
