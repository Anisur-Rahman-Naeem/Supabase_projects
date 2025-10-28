import 'package:flutter/material.dart';
import 'package:flutter_user_management/components/avatar.dart';
import 'package:flutter_user_management/main.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  @override
  void dispose() {
    _usernameController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  final _usernameController = TextEditingController();
  final _websiteController = TextEditingController();
  String? _imageUrl;

  @override
  void initState() {
    super.initState();
    _getInitialProfile();
  }

  Future<void> _getInitialProfile() async {
    final userId = supabase.auth.currentUser!.id;
    final data =
        await supabase.from('profiles').select().eq('id', userId).single();
    setState(() {
      _usernameController.text = data['username'];
      _websiteController.text = data['website'];
      _imageUrl = data['avatar_url'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Account')),
      body: ListView(
        padding: EdgeInsets.all(12),
        children: [
          Avatar(
            imageUrl: _imageUrl,
            onUpload: (imageUrl) async {
              setState(() {
                _imageUrl = imageUrl;
              });
              final userId = supabase.auth.currentUser!.id;
              await supabase
                  .from('profiles')
                  .update({'avatar_url': imageUrl})
                  .eq('id', userId);
            },
          ),
          SizedBox(height: 12),
          TextFormField(
            controller: _usernameController,
            decoration: InputDecoration(label: Text('Username')),
          ),
          SizedBox(height: 12),
          TextFormField(
            controller: _websiteController,
            decoration: InputDecoration(label: Text('Website')),
          ),
          SizedBox(height: 12),
          ElevatedButton(
            onPressed: () async {
              final username = _usernameController.text.trim();
              final website = _websiteController.text.trim();
              final userId = supabase.auth.currentUser!.id;

              await supabase
                  .from('profiles')
                  .update({'username': username, 'website': website})
                  .eq('id', userId);

              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Your data has been saved')),
                );
              }
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }
}
