import 'package:flutter/material.dart';

class NotificatonPage extends StatelessWidget {
  const NotificatonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Center(child: Text("This is notiication page"))],
      ),
    );
  }
}
