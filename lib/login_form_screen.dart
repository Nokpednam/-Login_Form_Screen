import 'package:flutter/material.dart';

class LoginFormScreen extends StatefulWidget {
  const LoginFormScreen({super.key});

  @override
  State<LoginFormScreen> createState() => _LoginFormScreenState();
}

class _LoginFormScreenState extends State<LoginFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _emailiController;
  late final TextEditingController _passwordController;

  String _savedEmail = '';
  String _savedPassword = '';

  @override
  void initState() {
    super.initState();
    _emailiController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailiController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text('กรุณาป้อนข้อมูลเพื่อเข้าสู่ระบบ'),
              const SizedBox(height: 12.0),
              TextFormField(
                controller: _emailiController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'you@example.com',
                  prefixIcon: const Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาป้อน Email';
                  }
                  if (!value.contains('@')) {
                    return 'กรุณาป้อน Email ของท่านให้ถูกต้อง';
                  }
                  return null;
                },
                onSaved: (value) {
                  if (value != null) {
                    _savedEmail = value;
                  }
                },
              ),
              const SizedBox(height: 12.0),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  hintText: 'กรุณาใส่รหัส',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาป้อน Password';
                  }
                  if (value.length < 8) {
                    return 'Password น้อยกว่า 8 ตัวอักษร';
                  }
                  return null;
                },
                onSaved: (value) {
                  if (value != null) {
                    _savedPassword = value;
                  }
                },
              ),
              SizedBox(height: 12.0),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState != null &&
                      _formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('ฟอร์มถูกต้อง กำลังประมวลผลข้อมูล...'),
                      ),
                    );
                    print('อีเมลที่บันทึก: $_savedEmail');
                    print('รหัสผ่านที่บันทึก: $_savedPassword');
                  } else {
                    print('password ไม่ถูกต้อง');
                  }
                },
                child: Text('LOGIN'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
