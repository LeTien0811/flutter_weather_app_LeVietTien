import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/providers/weather_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  void _performSearch(String cityName) {
    if (cityName.isEmpty) return;

    final provider = context.read<WeatherProvider>();

    provider.addToHistory(cityName);

    provider.fetchWeatherByCity(cityName);

    Navigator.pop(context);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WeatherProvider>().loadUserData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Tìm kiếm thành phố"),
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Nhập tên thành phố (VD: Ha Noi)...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => _controller.clear(),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              onSubmitted: (value) => _performSearch(value),
            ),
          ),

          Expanded(
            child: Consumer<WeatherProvider>(
              builder: (context, provider, child) {
                return ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [

                    if (provider.favoriteCities.isNotEmpty) ...[
                      const Text(
                        "Thành phố yêu thích (Tối đa 5)",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        children: provider.favoriteCities.map((city) {
                          return InputChip(
                            avatar: const Icon(Icons.favorite, color: Colors.red, size: 18),
                            label: Text(city),
                            backgroundColor: Colors.red[50],
                            onPressed: () => _performSearch(city),
                            onDeleted: () {
                              provider.removeFavorite(city);
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                    ],

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: const Text(
                          "Lịch sử tìm kiếm (tối đa 10)",
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                        ),),

                        if (provider.searchHistory.isNotEmpty)
                          TextButton(
                            onPressed: () => provider.clearHistory(),
                            child: const Text("Xóa tất cả", style: TextStyle(color: Colors.red)),
                          )
                      ],
                    ),

                    if (provider.searchHistory.isEmpty)
                      const Padding(
                        padding: EdgeInsets.only(top: 20),
                        child: Center(child: Text("Chưa có lịch sử tìm kiếm", style: TextStyle(color: Colors.grey))),
                      ),

                    ...provider.searchHistory.map((city) {
                      final isFav = provider.isFavorite(city);
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.history, color: Colors.grey),
                        title: Text(city, style: const TextStyle(fontSize: 16)),
                        onTap: () => _performSearch(city),
                        trailing: IconButton(
                          icon: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: isFav ? Colors.red : Colors.grey,
                          ),
                          onPressed: () async {
                            try {
                              await provider.addToFavorite(city);
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(e.toString().replaceAll("Exception: ", ""))),
                              );
                            }
                          },
                        ),
                      );
                    }).toList(),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}