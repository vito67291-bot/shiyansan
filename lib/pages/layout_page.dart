import 'package:flutter/material.dart';

class LayoutPage extends StatelessWidget {
  const LayoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '布局组件',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          const Text(
            '1. Row 横向布局',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(width: 60, height: 60, color: Colors.blue),
                Container(width: 60, height: 60, color: Colors.green),
                Container(width: 60, height: 60, color: Colors.orange),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '2. Column 纵向布局',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            height: 200,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(width: 60, height: 60, color: Colors.blue),
                Container(width: 60, height: 60, color: Colors.green),
                Container(width: 60, height: 60, color: Colors.orange),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '3. Stack 层叠布局',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            height: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(width: 150, height: 150, color: Colors.blue),
                Container(width: 100, height: 100, color: Colors.green),
                Container(width: 50, height: 50, color: Colors.orange),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '4. Container 容器',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue[100],
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.grey,
                    blurRadius: 4,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
              child: const Center(child: Text('Container演示')),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '5. Expanded 弹性布局',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(height: 60, color: Colors.blue),
                ),
                Expanded(
                  flex: 2,
                  child: Container(height: 60, color: Colors.green),
                ),
                Expanded(
                  flex: 1,
                  child: Container(height: 60, color: Colors.orange),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '6. Padding 内边距',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Container(height: 60, color: Colors.purple),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '7. Align 对齐',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            height: 150,
            child: Align(
              alignment: Alignment.bottomRight,
              child: Container(width: 60, height: 60, color: Colors.pink),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '8. Center 居中',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            height: 150,
            child: const Center(
              child: Text('居中显示'),
            ),
          ),
        ],
      ),
    );
  }
}
