import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _dobController = TextEditingController();

  String? _gender;
  bool _acceptedTerms = false;

  bool _hasUppercase = false;
  bool _hasLowercase = false;
  bool _hasDigit = false;
  bool _hasMinLength = false;
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  void _checkPassword(String value) {
    setState(() {
      _hasUppercase = value.contains(RegExp(r'[A-Z]'));
      _hasLowercase = value.contains(RegExp(r'[a-z]'));
      _hasDigit = value.contains(RegExp(r'[0-9]'));
      _hasMinLength = value.length >= 8;
    });
  }

  Future<void> _saveCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', _emailController.text);
    await prefs.setString('password', _passwordController.text);
    await prefs.setString('name', _nameController.text);
  }

  void _register() async {
    if (_formKey.currentState!.validate() &&
        _gender != null &&
        _acceptedTerms) {
      await _saveCredentials();
      Navigator.pushNamed(context, '/success');
    } else {
      if (_gender == null || !_acceptedTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Lengkapi semua data dan syarat ketentuan'),
          ),
        );
      }
    }
  }

  Future<void> _selectDate() async {
    final initialDate = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: initialDate,
    );
    if (pickedDate != null) {
      final formatted = DateFormat('dd-MM-yyyy').format(pickedDate);
      setState(() {
        _dobController.text = formatted;
      });
    }
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) return 'Nama wajib diisi';
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
      return 'Nama hanya boleh huruf dan spasi';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email wajib diisi';
    final emailRegex = RegExp(r'^[\w-\.]+@gmail\.com$');
    if (!emailRegex.hasMatch(value)) return 'Email harus berformat @gmail.com';
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) return 'No HP wajib diisi';
    if (!RegExp(r'^\d+$').hasMatch(value)) return 'No HP hanya boleh angka';
    if (value.length < 10) return 'No HP minimal 10 digit';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) return 'Password wajib diisi';
    if (!_hasMinLength || !_hasUppercase || !_hasLowercase || !_hasDigit) {
      return 'Password tidak memenuhi syarat';
    }
    return null;
  }

  Color _getColor(bool condition, String value) {
    if (value.isEmpty) return Colors.grey;
    return condition ? Colors.green : Colors.red;
  }

  Widget _buildRequirementText(String text, bool condition, String value) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0, bottom: 2),
        child: Text(
          '• $text',
          textAlign: TextAlign.left,
          style: TextStyle(fontSize: 12, color: _getColor(condition, value)),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, {IconData? icon}) {
    return InputDecoration(
      labelText: label,
      hintText: 'Masukkan $label',
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      filled: true,
      fillColor: Colors.white,
      suffixIcon: icon != null ? Icon(icon, color: Colors.teal) : null,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.teal, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[100],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            color: Colors.white,
            elevation: 15,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Center(
                      child: Image.asset(
                        'assets/gambar_2.png',
                        height: 130,
                        width: 130,
                        fit: BoxFit.contain,
                        errorBuilder:
                            (context, error, stackTrace) => const Icon(
                              Icons.error,
                              size: 50,
                              color: Colors.red,
                            ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    TextFormField(
                      controller: _nameController,
                      decoration: _inputDecoration(
                        'Nama Lengkap',
                        icon: Icons.person,
                      ),
                      validator: _validateName,
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _phoneController,
                      decoration: _inputDecoration('No HP', icon: Icons.phone),
                      keyboardType: TextInputType.phone,
                      validator: _validatePhone,
                    ),
                    const SizedBox(height: 16),

                    GestureDetector(
                      onTap: _selectDate,
                      child: AbsorbPointer(
                        child: TextFormField(
                          controller: _dobController,
                          decoration: _inputDecoration(
                            'Tanggal Lahir',
                            icon: Icons.calendar_today,
                          ),
                          validator:
                              (value) =>
                                  value == null || value.trim().isEmpty
                                      ? 'Wajib diisi'
                                      : null,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Jenis Kelamin:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Row(
                      children: [
                        Flexible(
                          child: RadioListTile<String>(
                            title: const Text('Laki-laki'),
                            value: 'Laki-laki',
                            groupValue: _gender,
                            onChanged:
                                (value) => setState(() => _gender = value),
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            activeColor:
                                Colors.teal,
                          ),
                        ),
                        SizedBox(
                          width: 8,
                        ), 
                        Flexible(
                          child: RadioListTile<String>(
                            title: const Text('Perempuan'),
                            value: 'Perempuan',
                            groupValue: _gender,
                            onChanged:
                                (value) => setState(() => _gender = value),
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            activeColor: Colors.teal,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _emailController,
                      decoration: _inputDecoration('Email', icon: Icons.email),
                      keyboardType: TextInputType.emailAddress,
                      validator: _validateEmail,
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _passwordController,
                      decoration: InputDecoration(
                        labelText: 'Kata Sandi',
                        hintText: 'Masukkan Kata Sandi',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.teal,
                          ),
                          onPressed: () {
                            setState(() {
                              _isPasswordVisible = !_isPasswordVisible;
                            });
                          },
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Colors.teal,
                            width: 2,
                          ),
                        ),
                      ),
                      obscureText: !_isPasswordVisible,
                      onChanged: _checkPassword,
                      validator: _validatePassword,
                    ),

                    const SizedBox(height: 8),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildRequirementText(
                          'Minimal 8 karakter',
                          _hasMinLength,
                          _passwordController.text,
                        ),
                        _buildRequirementText(
                          'Huruf besar (A-Z)',
                          _hasUppercase,
                          _passwordController.text,
                        ),
                        _buildRequirementText(
                          'Huruf kecil (a-z)',
                          _hasLowercase,
                          _passwordController.text,
                        ),
                        _buildRequirementText(
                          'Angka (0-9)',
                          _hasDigit,
                          _passwordController.text,
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Checkbox(
                          value: _acceptedTerms,
                          onChanged:
                              (value) => setState(
                                () => _acceptedTerms = value ?? false,
                              ),
                          activeColor:
                              Colors.teal,
                        ),

                        const Expanded(
                          child: Text(
                            'Saya menerima syarat dan ketentuan',
                            style: TextStyle(fontSize: 12, color: Colors.teal),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _register,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          minimumSize: const Size(double.infinity, 48),
                        ),
                        child: const Text(
                          'Daftar',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
