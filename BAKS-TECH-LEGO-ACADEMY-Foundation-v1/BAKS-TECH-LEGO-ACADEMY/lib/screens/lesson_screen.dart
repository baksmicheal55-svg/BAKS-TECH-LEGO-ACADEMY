import 'package:material_ui/material_ui.dart';
import '../models/course.dart';
import '../services/academy_database.dart';

class LessonScreen extends StatefulWidget {
  final Lesson lesson;
  final int userId;
  const LessonScreen({super.key, required this.lesson, required this.userId});
  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  bool _completed = false;
  @override
  void initState() {
    super.initState();
    _loadStatus();
  }

  Future<void> _loadStatus() async {
    final value = await AcademyDatabase.instance.isLessonComplete(
      widget.userId, widget.lesson.id);
    if (mounted) setState(() => _completed = value);
  }

  Future<void> _markComplete() async {
    await AcademyDatabase.instance.markLessonComplete(
      widget.userId, widget.lesson.id);
    if (mounted) {
      setState(() => _completed = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lesson marked as complete.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LESSON')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F7EC),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: Icon(Icons.precision_manufacturing_outlined,
                size: 76, color: Color(0xFF16803D)),
            ),
          ),
          const SizedBox(height: 20),
          Text(widget.lesson.level.toUpperCase(),
            style: const TextStyle(color: Color(0xFF16803D), fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 6),
          Text(widget.lesson.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          Text(widget.lesson.summary, style: Theme.of(context).textTheme.titleMedium),
          const Divider(height: 32),
          SelectableText(widget.lesson.body,
            style: const TextStyle(fontSize: 16, height: 1.65)),
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: _completed ? null : _markComplete,
            icon: Icon(_completed ? Icons.check_circle : Icons.done),
            label: Text(_completed ? 'LESSON COMPLETED' : 'MARK LESSON COMPLETE'),
            style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
          ),
        ],
      ),
    );
  }
}
