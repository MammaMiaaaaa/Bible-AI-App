import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/providers/app_providers.dart';
import '../../../data/repositories/repository_providers.dart';
import '../../../services/auth_service.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(firebaseAuthProvider).currentUser;

    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (context, snapshot) {
        final version = snapshot.data?.version ?? '';
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(user?.displayName ?? 'Anonymous'),
                subtitle: Text(user?.email ?? user?.uid ?? 'Not signed in'),
              ),
            ),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.login),
                    title: const Text('Sign in with Google'),
                    onTap: () async => _signInWithGoogle(context, ref),
                  ),
                  const Divider(height: 0),
                  ListTile(
                    leading: const Icon(Icons.logout),
                    title: const Text('Sign out'),
                    onTap: () async => _signOut(context, ref),
                  ),
                ],
              ),
            ),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.sync),
                    title: const Text('Reseed local Bible data'),
                    onTap: () async {
                      await ref.read(seedLoaderProvider).ensureSeeded();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Bible data refreshed')),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Center(child: Text('v$version')),
          ],
        );
      },
    );
  }

  Future<void> _signInWithGoogle(BuildContext context, WidgetRef ref) async {
    final authService = ref.read(authServiceProvider);
    try {
      await authService.signInWithGoogle();
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Signed in with Google')));
    } catch (err) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to sign in: $err')),
      );
    }
  }

  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    final authService = ref.read(authServiceProvider);
    await authService.signOut();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Signed out')));
  }
}
