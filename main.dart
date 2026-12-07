import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const OnlyUsApp());
}

const Color ink = Color(0xFF09070D);
const Color panel = Color(0xFF17111F);
const Color purple = Color(0xFF8B5CF6);
const Color pink = Color(0xFFFF6FAE);

class OnlyUsApp extends StatelessWidget {
  const OnlyUsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ONLY US',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: ink,
        colorScheme: const ColorScheme.dark(
          primary: purple,
          secondary: pink,
          surface: panel,
        ),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: panel,
          hintStyle: const TextStyle(color: Colors.white38),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.white.withOpacity(.08)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: purple),
          ),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Container(
                width: 104,
                height: 104,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [purple, pink],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: pink.withOpacity(.22),
                      blurRadius: 36,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: const Icon(Icons.favorite_rounded,
                    color: Colors.white, size: 48),
              ),
              const SizedBox(height: 28),
              const Text(
                'ONLY US',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 34,
                  letterSpacing: 5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Only Two Hearts. One Private World.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60, fontSize: 14),
              ),
              const SizedBox(height: 26),
              const PrototypeNotice(),
              const Spacer(),
              FilledButton(
                style: primaryButtonStyle,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CreateAccountScreen()),
                ),
                child: const Text('Create private account'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                style: outlinedButtonStyle,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PairScreen()),
                ),
                child: const Text('I have a pairing code'),
              ),
              const SizedBox(height: 18),
              const Text(
                'Privacy-first by design • Android edition',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white38, fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PrototypeNotice extends StatelessWidget {
  const PrototypeNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF24172B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: pink.withOpacity(.24)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: pink, size: 19),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Development prototype. Accounts, pairing and encryption are not connected yet. Do not use this build for private conversations.',
              style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create account')),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const StepLabel('01', 'Your private space'),
            const SizedBox(height: 14),
            const Text(
              'Choose a display name',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'A phone number or email will not be required in the planned account system.',
              style: TextStyle(color: Colors.white60, height: 1.5),
            ),
            const SizedBox(height: 26),
            TextField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Display name',
                hintText: 'Your name',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
            const Spacer(),
            FilledButton(
              style: primaryButtonStyle,
              onPressed: () => showPrototypeMessage(context),
              child: const Text('Continue'),
            ),
            const SizedBox(height: 12),
            const Text(
              'Account creation will be enabled after the secure identity service is implemented.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white38, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

class PairScreen extends StatelessWidget {
  const PairScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Connect your two hearts')),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const StepLabel('02', 'Secure pairing'),
            const SizedBox(height: 14),
            const Text(
              'Enter pairing code',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'A short-lived, single-use code will be created by the other account. Both people must verify and approve the connection.',
              style: TextStyle(color: Colors.white60, height: 1.5),
            ),
            const SizedBox(height: 26),
            const TextField(
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(
                labelText: 'Pairing code',
                hintText: 'Enter code',
                prefixIcon: Icon(Icons.key_rounded),
              ),
            ),
            const Spacer(),
            FilledButton(
              style: primaryButtonStyle,
              onPressed: () => showPrototypeMessage(context),
              child: const Text('Verify and connect'),
            ),
            const SizedBox(height: 12),
            const Text(
              'Pairing is a UI placeholder; no account is connected in this prototype.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white38, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

class StepLabel extends StatelessWidget {
  final String number;
  final String label;
  const StepLabel(this.number, this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: BoxDecoration(
            color: purple.withOpacity(.18),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(number,
              style: const TextStyle(color: pink, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 10),
        Text(label, style: const TextStyle(color: Colors.white60)),
      ],
    );
  }
}

void showPrototypeMessage(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Prototype only — secure backend is not connected yet.'),
      behavior: SnackBarBehavior.floating,
    ),
  );
}

final ButtonStyle primaryButtonStyle = FilledButton.styleFrom(
  backgroundColor: purple,
  foregroundColor: Colors.white,
  minimumSize: const Size.fromHeight(54),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  textStyle: const TextStyle(fontWeight: FontWeight.bold),
);

final ButtonStyle outlinedButtonStyle = OutlinedButton.styleFrom(
  foregroundColor: Colors.white,
  minimumSize: const Size.fromHeight(54),
  side: BorderSide(color: Colors.white.withOpacity(.18)),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
);
