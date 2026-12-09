import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/view_state.dart';
import '../providers/api_provider.dart';
import 'api_detail_screen.dart';

class ApiListScreen extends StatefulWidget {
  const ApiListScreen({super.key});

  @override
  State<ApiListScreen> createState() => _ApiListScreenState();
}

class _ApiListScreenState extends State<ApiListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ApiProvider>().fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ApiProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('List API - Ahmad Aziz'),
      ),
      body: Builder(
        builder: (context) {
          if (provider.state == ViewState.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.state == ViewState.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(provider.error ?? 'Gagal memuat data'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => provider.fetchProducts(),
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          if (provider.state == ViewState.empty ||
              provider.products.isEmpty) {
            return const Center(child: Text('Data kosong'));
          }

          return ListView.builder(
            itemCount: provider.products.length,
            itemBuilder: (context, index) {
              final product = provider.products[index];
              return Card(
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: ListTile(
                  leading: Hero(
                    tag: 'produk-${product.id}',
                    child: CircleAvatar(
                      child: Text(product.id.toString()),
                    ),
                  ),
                  title: Text(product.title),
                  subtitle: Text(product.description),
                  trailing: Text('Rp ${product.price.toInt()}'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ApiDetailScreen(item: {
                          'id': product.id,
                          'title': product.title,
                          'body': product.description,
                          'userId': product.id,
                        }),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}