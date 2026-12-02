import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://images.unsplash.com/photo-1504457047772-27faf1c00561',
            ),
          ),
        ),
        title: const Text('Unibe'),
        centerTitle: true,
      ),
      body: const _Chatview(),
    );
  }
}

class _Chatview extends StatelessWidget {
  const _Chatview();

  @override
  Widget build(BuildContext context) {
    int total = 0;

    for (int i = 0; i < 20; i++) {
      total += i;
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 20,
                itemBuilder: (context, index) {
                  return Text('Indice.....: $index');
                },
              ),
            ),
            Text('Total: $total'),
          ],
        ),
      ),
    );
  }
}