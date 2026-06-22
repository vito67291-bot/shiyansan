import 'package:flutter/material.dart';

class BasicWidgetsPage extends StatefulWidget {
  const BasicWidgetsPage({super.key});

  @override
  State<BasicWidgetsPage> createState() => _BasicWidgetsPageState();
}

class _BasicWidgetsPageState extends State<BasicWidgetsPage> {
  bool _checkboxValue = false;
  bool _switchValue = false;
  String? _radioValue = 'A';
  String _textFieldValue = '';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '基础组件',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          const Text(
            '1. Text 组件',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  '普通文本',
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 8),
                Text(
                  '带样式的文本',
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '多行文本示例，展示文本对齐和溢出处理。多行文本示例，展示文本对齐和溢出处理。多行文本示例，展示文本对齐和溢出处理。',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '2. Button 组件',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('ElevatedButton'),
                ),
                const SizedBox(width: 16),
                TextButton(
                  onPressed: () {},
                  child: const Text('TextButton'),
                ),
                const SizedBox(width: 16),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('OutlinedButton'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '3. Image 组件',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: const Center(
              child: FlutterLogo(size: 120),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '4. Icon 组件',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: Row(
              children: const [
                Icon(Icons.home, size: 40, color: Colors.blue),
                SizedBox(width: 16),
                Icon(Icons.email, size: 40, color: Colors.green),
                SizedBox(width: 16),
                Icon(Icons.settings, size: 40, color: Colors.orange),
                SizedBox(width: 16),
                Icon(Icons.favorite, size: 40, color: Colors.red),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '5. TextField 组件',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) => setState(() => _textFieldValue = value),
              decoration: const InputDecoration(
                labelText: '输入框',
                hintText: '请输入内容',
                border: OutlineInputBorder(),
              ),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '6. Checkbox 复选框',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Checkbox(
                  value: _checkboxValue,
                  onChanged: (value) => setState(() => _checkboxValue = value!),
                ),
                const Text('复选框'),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '7. Switch 开关',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Switch(
                  value: _switchValue,
                  onChanged: (value) => setState(() => _switchValue = value),
                ),
                const Text('开关'),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '8. Radio 单选框',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Radio<String>(
                      value: 'A',
                      groupValue: _radioValue,
                      onChanged: (value) => setState(() => _radioValue = value),
                    ),
                    const Text('选项 A'),
                  ],
                ),
                Row(
                  children: [
                    Radio<String>(
                      value: 'B',
                      groupValue: _radioValue,
                      onChanged: (value) => setState(() => _radioValue = value),
                    ),
                    const Text('选项 B'),
                  ],
                ),
                Row(
                  children: [
                    Radio<String>(
                      value: 'C',
                      groupValue: _radioValue,
                      onChanged: (value) => setState(() => _radioValue = value),
                    ),
                    const Text('选项 C'),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '9. ProgressIndicator 进度指示器',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: const Column(
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                LinearProgressIndicator(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
