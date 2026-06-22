import 'package:flutter/material.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class FilePage extends StatefulWidget {
  const FilePage({super.key});

  @override
  State<FilePage> createState() => _FilePageState();
}

class _FilePageState extends State<FilePage> {
  String _fileContent = '';
  String _status = '准备就绪';

  Future<void> _writeFile() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/test.txt');
      await file.writeAsString('Hello, Flutter!\n这是一个文件操作测试。\n写入时间: ${DateTime.now()}');
      setState(() {
        _status = '文件写入成功！';
      });
    } catch (e) {
      setState(() {
        _status = '写入失败: $e';
      });
    }
  }

  Future<void> _readFile() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/test.txt');
      if (await file.exists()) {
        _fileContent = await file.readAsString();
      } else {
        _fileContent = '文件不存在，请先写入';
      }
      setState(() {
        _status = '文件读取成功！';
      });
    } catch (e) {
      setState(() {
        _status = '读取失败: $e';
        _fileContent = '';
      });
    }
  }

  Future<void> _listFiles() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final files = directory.listSync();
      _fileContent = '目录内容:\n';
      for (var file in files) {
        _fileContent += '${file.path}\n';
      }
      setState(() {
        _status = '列出目录成功！';
      });
    } catch (e) {
      setState(() {
        _status = '列出目录失败: $e';
        _fileContent = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '文件操作',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          Container(
            color: Colors.green[100],
            padding: const EdgeInsets.all(16),
            child: Text(_status, style: const TextStyle(fontSize: 18)),
          ),

          const SizedBox(height: 24),

          const Text(
            '文件操作按钮',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _writeFile,
                    child: const Text('写入文件'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _readFile,
                    child: const Text('读取文件'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _listFiles,
                    child: const Text('列出目录'),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '文件内容',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            height: 200,
            child: SingleChildScrollView(
              child: Text(_fileContent),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '核心代码',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            child: const Text(
              '''// 获取应用文档目录
final directory = await getApplicationDocumentsDirectory();

// 写入文件
await File('\${directory.path}/test.txt').writeAsString('内容');

// 读取文件
String content = await File('\${directory.path}/test.txt').readAsString();''',
              style: TextStyle(fontFamily: 'Monospace'),
            ),
          ),
        ],
      ),
    );
  }
}
