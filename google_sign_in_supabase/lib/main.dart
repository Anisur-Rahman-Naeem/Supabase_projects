import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(
    url: 'https://bmmtrnjkzsdwdjxprbms.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJtbXRybmprenNkd2RqeHByYm1zIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE3NTE2ODUsImV4cCI6MjA3NzMyNzY4NX0.puWL_hlYkWPzomD2sZqn2YcFv-n_UEppBFZ0w46IPNM',
  );
  runApp(const MyApp());
}

final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter Demo', home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? _userId;

  @override
  void initState() {
    super.initState();

    supabase.auth.onAuthStateChange.listen((data) {
      setState(() {
        _userId = data.session?.user.id;
      });
    });
  }

  Future<void> _nativeGoogleSignin() async {
    const webClientId =
        '441769000197-0snmr98hejkqsc18bd475itpohqvqvpf.apps.googleusercontent.com';

    final GoogleSignIn signIn = GoogleSignIn.instance;

    // At the start of your app, initialize the GoogleSignIn instance
    unawaited(signIn.initialize(serverClientId: webClientId));

    // Perform the sign in
    final googleAccount = await signIn.authenticate();
    final googleAuthorization = await googleAccount.authorizationClient
        .authorizationForScopes(['email', 'profile']);
    final googleAuthentication = googleAccount!.authentication;
    final idToken = googleAuthentication.idToken;
    final accessToken = googleAuthorization!.accessToken;

    if (idToken == null) {
      throw 'No ID Token found.';
    }

    await supabase.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: accessToken,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(_userId ?? 'Not signed in'),
              ElevatedButton(
                onPressed: () async {
                  if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
                    _nativeGoogleSignin();
                  }
                  await supabase.auth.signInWithOAuth(OAuthProvider.google);
                },
                child: Text('Sign in with Google'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
