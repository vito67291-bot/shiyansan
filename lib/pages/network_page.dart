import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class NetworkPage extends StatefulWidget {
  const NetworkPage({super.key});

  @override
  State<NetworkPage> createState() => _NetworkPageState();
}

class _NetworkPageState extends State<NetworkPage> {
  String _response = '';
  String _status = '准备就绪';

  Future<void> _fetchData() async {
    setState(() {
      _status = '正在请求...';
    });
    try {
      final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts/1'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _response = JsonEncoder.withIndent('  ').convert(data);
        setState(() {
          _status = '请求成功！状态码: ${response.statusCode}';
        });
      } else {
        setState(() {
          _status = '请求失败！状态码: ${response.statusCode}';
          _response = '';
        });
      }
    } catch (e) {
      setState(() {
        _status = '请求异常: $e';
        _response = '';
      });
    }
  }

  Future<void> _fetchList() async {
    setState(() {
      _status = '正在请求...';
    });
    try {
      final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        _response = '获取到 ${data.length} 条数据:\n';
        for (var i = 0; i < 5 && i < data.length; i++) {
          _response += '${data[i]['title']}\n';
        }
        setState(() {
          _status = '请求成功！获取到 ${data.length} 条数据';
        });
      } else {
        setState(() {
          _status = '请求失败！状态码: ${response.statusCode}';
          _response = '';
        });
      }
    } catch (e) {
      setState(() {
        _status = '请求异常: $e';
        _response = '';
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
            '网络请求',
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
            '网络请求按钮',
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
                    onPressed: _fetchData,
                    child: const Text('获取单条数据'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _fetchList,
                    child: const Text('获取列表数据'),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '响应数据',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            height: 300,
            child: SingleChildScrollView(
              child: Text(_response),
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
              '''// 导入http包
import 'package:http/http.dart' as http;

// GET请求
final response = await http.get(Uri.parse('URL'));

// 解析JSON
final data = json.decode(response.body);

// 状态码判断
if (response.statusCode == 200) {
  // 请求成功
}''',
              style: TextStyle(fontFamily: 'Monospace'),
            ),
          ),
        ],
      ),
    );
  }
}
