import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: NumberGrid(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class NumberGrid extends StatelessWidget {
  const NumberGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        padding: EdgeInsets.zero,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5, // 每行几个数字（可改）
          childAspectRatio: 2, // 控制格子宽高比例
        ),
        itemBuilder: (context, index) {
          return Center(
            child: Text(
              '${index + 1}', // 递增数字
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        },
      ),
    );
  }
}