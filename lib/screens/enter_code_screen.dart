import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/primary_button.dart';

class EnterCodeScreen extends StatefulWidget {
  const EnterCodeScreen({super.key});

  @override
  State<EnterCodeScreen> createState() => _EnterCodeScreenState();
}

class _EnterCodeScreenState extends State<EnterCodeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  bool _isVerifying = false;
  bool _isResending = false;
  String? _errorText;
  String? _infoText;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _onVerify() async {
    setState(() {
      _errorText = null;
      _infoText = null;
    });
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isVerifying = true);
    try {
      final email = ModalRoute.of(context)?.settings.arguments as String? ?? '';
      final code = _codeController.text.trim();
      await Future<void>.delayed(const Duration(seconds: 1));
      if (!mounted) return;
      Navigator.pushNamed(context, '/new-password', arguments: email);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorText = e.toString());
    } finally {
      if (mounted) setState(() => _isVerifying = false);
    }
  }

  Future<void> _onResendCode() async {
    if (_isVerifying || _isResending) return;
    setState(() {
      _errorText = null;
      _infoText = null;
      _isResending = true;
    });
    try {
      final email = ModalRoute.of(context)?.settings.arguments as String? ?? '';
      await Future<void>.delayed(const Duration(seconds: 1));
      if (!mounted) return;
      setState(() => _infoText = 'Code sent again to $email');
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorText = e.toString());
    } finally {
      if (mounted) setState(() => _isResending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final email = ModalRoute.of(context)?.settings.arguments as String?;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Check your email',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  email != null && email.isNotEmpty
                      ? 'Enter the 6-digit code sent to $email'
                      : 'Enter the 6-digit code',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 28),
                TextFormField(
                  controller: _codeController,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    hintText: 'Code',
                    counterText: '',
                  ),
                  validator: (value) {
                    final v = value?.trim() ?? '';
                    if (v.length != 6) return 'Code must be 6 digits';
                    return null;
                  },
                ),
                if (_errorText != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _errorText!,
                    style: const TextStyle(
                      color: Colors.redAccent,
                      fontSize: 13,
                    ),
                  ),
                ],
                if (_infoText != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _infoText!,
                    style: const TextStyle(color: Colors.green, fontSize: 13),
                  ),
                ],
                const SizedBox(height: 28),
                PrimaryButton(
                  text: 'Verify',
                  isLoading: _isVerifying,
                  onPressed: _onVerify,
                ),
                const SizedBox(height: 18),
                Center(
                  child: TextButton(
                    onPressed: (_isVerifying || _isResending)
                        ? null
                        : _onResendCode,
                    child: Text(
                      _isResending ? 'Sending...' : 'Send the code again',
                      style: TextStyle(
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
