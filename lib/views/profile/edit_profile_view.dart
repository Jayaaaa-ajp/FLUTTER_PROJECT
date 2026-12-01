import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/auth_view_model.dart';
import '../../core/ember_tokens.dart';
import '../widgets/ember_ui.dart';

/// Name and mobile number. Email is the login, so it can't change here.
class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});
  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  late final _auth = context.read<AuthViewModel>();
  late final _name = TextEditingController(text: _auth.user?.name ?? '');
  late final _phone = TextEditingController(text: _auth.user?.phone ?? '');

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  bool get _phoneOk {
    final p = _phone.text.replaceAll(RegExp(r'[\s-]'), '');
    return p.isEmpty || RegExp(r'^(09|\+639)\d{9}$').hasMatch(p);
  }

  Future<void> _save() async {
    final ok = await _auth.updateProfile(name: _name.text, phone: _phone.text.isEmpty ? null : _phone.text);
    if (!mounted) return;
    if (ok) {
      toast(context, 'Profile saved');
      Navigator.of(context).pop();
    } else {
      toast(context, _auth.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();
    final t = context.ember;
    final ready = _name.text.trim().length >= 2 && _phoneOk;
    return EPage(
      title: 'Edit profile',
      body: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
        EField(controller: _name, label: 'Full name', hint: 'Juan Dela Cruz', onChanged: (_) => setState(() {})),
        const SizedBox(height: 16),
        EField(controller: _phone, label: 'Mobile number', hint: '0917 123 4567', keyboard: TextInputType.phone, onChanged: (_) => setState(() {})),
        if (!_phoneOk) ...[
          const SizedBox(height: 6),
          Text('Use an 11-digit PH number like 0917 123 4567.', style: TextStyle(fontSize: 13, color: t.danger)),
        ],
        const SizedBox(height: 16),
        Text('Email', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: t.text)),
        const SizedBox(height: 6),
        Text(auth.user?.email ?? '', style: TextStyle(fontSize: 15, color: t.muted)),
        const SizedBox(height: 4),
        Text('Your email is your login, so it can\'t be changed here.', style: TextStyle(fontSize: 13, color: t.muted)),
      ]),
      bottom: EButton('Save', busy: auth.busy, onPressed: ready ? _save : null),
    );
  }
}
