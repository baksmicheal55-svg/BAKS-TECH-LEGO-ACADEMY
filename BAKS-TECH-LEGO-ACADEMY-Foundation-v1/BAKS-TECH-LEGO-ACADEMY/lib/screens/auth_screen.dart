import 'package:material_ui/material_ui.dart';
import '../services/academy_database.dart';
import 'home_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _username = TextEditingController();
  final _password = TextEditingController();
  final _name = TextEditingController();
  bool _register = false;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    _name.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() { _busy = true; _error = null; });
    try {
      final database = AcademyDatabase.instance;
      if (_register) {
        await database.register(
          username: _username.text,
          displayName: _name.text,
          password: _password.text,
        );
      }
      final user = await database.login(_username.text, _password.text);
      if (user == null) throw Exception('Incorrect username or password.');
      if (!mounted) return;
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (_) => HomeScreen(user: user),
      ));
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF102033),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.smart_toy_rounded, color: Color(0xFF4ADE80), size: 62),
                        SizedBox(height: 12),
                        Text('BAKS TECH', style: TextStyle(
                          color: Colors.white, fontSize: 27, fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                        )),
                        SizedBox(height: 4),
                        Text('LEGO ROBOTICS ACADEMY', style: TextStyle(
                          color: Color(0xFF86EFAC), fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        )),
                        SizedBox(height: 8),
                        Text('BUILD • PROGRAM • INNOVATE',
                          style: TextStyle(color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text(_register ? 'Create student account' : 'Welcome back',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(_register ? 'Join the robotics academy.' : 'Sign in to continue learning.'),
                  const SizedBox(height: 20),
                  if (_register) ...[
                    TextField(controller: _name, decoration: const InputDecoration(
                      labelText: 'Full name', prefixIcon: Icon(Icons.badge_outlined))),
                    const SizedBox(height: 12),
                  ],
                  TextField(controller: _username, decoration: const InputDecoration(
                    labelText: 'Username', prefixIcon: Icon(Icons.person_outline))),
                  const SizedBox(height: 12),
                  TextField(controller: _password, obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password', prefixIcon: Icon(Icons.lock_outline))),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(_error!, style: const TextStyle(color: Colors.red)),
                  ],
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: _busy ? null : _submit,
                    style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                    child: _busy
                      ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      : Text(_register ? 'CREATE ACCOUNT' : 'SIGN IN'),
                  ),
                  TextButton(
                    onPressed: () => setState(() { _register = !_register; _error = null; }),
                    child: Text(_register ? 'Already registered? Sign in' : 'New learner? Create an account'),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Administrator starter account: username admin. '
                    'Temporary password: ChangeMe123!  Change this before distributing the app.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
