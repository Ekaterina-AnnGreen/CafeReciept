import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          print('Войти в личный кабинет');
        },
        child: const Text(
          'Войти в личный кабинет',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
