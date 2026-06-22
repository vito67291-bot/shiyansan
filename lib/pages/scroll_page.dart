import 'package:flutter/material.dart';

class ScrollPage extends StatelessWidget {
  const ScrollPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '滚动组件',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          const Text(
            '1. SingleChildScrollView',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            height: 200,
            child: SingleChildScrollView(
              child: Column(
                children: List.generate(
                  20,
                  (index) => ListTile(
                    title: Text('项目 ${index + 1}'),
                    leading: const Icon(Icons.list),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '2. ListView',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            height: 200,
            child: ListView.builder(
              itemCount: 20,
              itemBuilder: (context, index) => ListTile(
                title: Text('列表项 ${index + 1}'),
                subtitle: Text('描述信息 ${index + 1}'),
              ),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '3. GridView',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            height: 200,
            child: GridView.count(
              crossAxisCount: 3,
              children: List.generate(
                12,
                (index) => Container(
                  margin: const EdgeInsets.all(4),
                  color: Colors.primaries[index % Colors.primaries.length],
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '4. ListView.separated',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            height: 200,
            child: ListView.separated(
              itemCount: 10,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) => ListTile(
                title: Text('分离列表项 ${index + 1}'),
              ),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '5. CustomScrollView',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(16),
            height: 300,
            child: CustomScrollView(
              slivers: [
                const SliverAppBar(
                  title: Text('CustomScrollView'),
                  floating: true,
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => ListTile(
                      title: Text('SliverList Item ${index + 1}'),
                    ),
                    childCount: 15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
