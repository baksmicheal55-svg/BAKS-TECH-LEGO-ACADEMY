import 'package:material_ui/material_ui.dart';
import '../models/course.dart';
import '../services/academy_database.dart';
import 'lesson_screen.dart';
import 'auth_screen.dart';

class HomeScreen extends StatefulWidget {
  final Map<String, Object?> user;
  const HomeScreen({super.key, required this.user});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;
  int _completed = 0;
  int _students = 0;

  int get userId => widget.user['id'] as int;
  bool get isAdmin => widget.user['role'] == 'admin';

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final db = AcademyDatabase.instance;
    final completed = isAdmin ? 0 : await db.completedLessons(userId);
    final students = isAdmin ? await db.countStudents() : 0;
    if (mounted) setState(() { _completed = completed; _students = students; });
  }

  void _logout() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const AuthScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = isAdmin
      ? [_adminPage(), _coursesPage()]
      : [_studentPage(), _coursesPage()];
    return Scaffold(
      appBar: AppBar(
        title: const Text('BAKS TECH ACADEMY', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed: _logout, tooltip: 'Sign out', icon: const Icon(Icons.logout)),
        ],
      ),
      body: SafeArea(child: pages[_tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (value) => setState(() => _tab = value),
        destinations: [
          NavigationDestination(
            icon: Icon(isAdmin ? Icons.admin_panel_settings_outlined : Icons.home_outlined),
            label: isAdmin ? 'Admin' : 'Home'),
          const NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'Courses'),
        ],
      ),
    );
  }

  Widget _studentPage() {
    final name = widget.user['display_name'] as String;
    final total = academyCourses.fold<int>(0, (sum, course) => sum + course.lessons.length);
    final progress = total == 0 ? 0.0 : (_completed / total).clamp(0.0, 1.0);
    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF102033), Color(0xFF1D3B4B)]),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('LEARN. BUILD. INNOVATE.', style: TextStyle(color: Color(0xFF86EFAC), fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text('Hello, $name', style: const TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text('Your next robotics breakthrough starts here.',
                style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 18),
              ClipRRect(borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(value: progress, minHeight: 9,
                  backgroundColor: Colors.white24, color: const Color(0xFF4ADE80))),
              const SizedBox(height: 7),
              Text('$_completed of $total lessons completed',
                style: const TextStyle(color: Colors.white70, fontSize: 12)),
            ]),
          ),
          const SizedBox(height: 22),
          const Text('Your learning paths', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...academyCourses.map(_courseCard),
          const SizedBox(height: 16),
          const Text('Learning tip', style: TextStyle(fontWeight: FontWeight.bold)),
          const Card(child: Padding(
            padding: EdgeInsets.all(16),
            child: Text('Build carefully, test one change at a time, and write down what your robot does. Good engineers learn from every test.'),
          )),
        ],
      ),
    );
  }

  Widget _coursesPage() => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Text('EV3 COURSE LIBRARY', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      const Text('Choose a learning path and work through its lessons.'),
      const SizedBox(height: 14),
      ...academyCourses.map(_courseCard),
    ],
  );

  Widget _courseCard(Course course) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE8F7EC),
          child: Text(course.icon, style: const TextStyle(fontSize: 23)),
        ),
        title: Text(course.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text('${course.level} • ${course.lessons.length} lessons\n${course.description}'),
        ),
        isThreeLine: true,
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => CourseDetailScreen(course: course, userId: userId),
        )).then((_) => _refresh()),
      ),
    );
  }

  Widget _adminPage() {
    return FutureBuilder<List<Map<String, Object?>>>(
      future: AcademyDatabase.instance.getStudents(),
      builder: (context, snapshot) {
        final students = snapshot.data ?? [];
        return ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF102033),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.admin_panel_settings, color: Color(0xFF4ADE80), size: 34),
                const SizedBox(height: 8),
                const Text('Administrator dashboard',
                  style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                const Text('Manage and monitor this device’s academy accounts.',
                  style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 16),
                Text('$_students registered students',
                  style: const TextStyle(color: Color(0xFF86EFAC), fontWeight: FontWeight.bold)),
              ]),
            ),
            const SizedBox(height: 20),
            const Text('Registered learners', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (snapshot.connectionState == ConnectionState.waiting)
              const Center(child: CircularProgressIndicator())
            else if (students.isEmpty)
              const Card(child: Padding(
                padding: EdgeInsets.all(18),
                child: Text('No student accounts have been registered yet.'),
              ))
            else
              ...students.map((student) => Card(
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.school_outlined)),
                  title: Text(student['display_name'] as String),
                  subtitle: Text('@${student['username']}'),
                  trailing: const Icon(Icons.verified_user_outlined),
                ),
              )),
            const SizedBox(height: 14),
            const Card(child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('Foundation note: this dashboard manages accounts stored on this device. Multi-device administration and online synchronisation will be added with the backend phase.'),
            )),
          ],
        );
      },
    );
  }
}

class CourseDetailScreen extends StatelessWidget {
  final Course course;
  final int userId;
  const CourseDetailScreen({super.key, required this.course, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(course.title)),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text(course.description, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 18),
          ...course.lessons.map((lesson) => Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.menu_book_outlined)),
              title: Text(lesson.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(lesson.summary),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => LessonScreen(lesson: lesson, userId: userId),
              )),
            ),
          )),
        ],
      ),
    );
  }
}
