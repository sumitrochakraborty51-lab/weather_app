import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';
import '../widgets/weather_card.dart';
import '../widgets/state_views.dart';

enum ViewState { empty, loading, success, error }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final WeatherService _weatherService = WeatherService();

  ViewState _state = ViewState.empty;
  WeatherModel? _weather;
  String _errorMessage = '';

  Future<void> _searchCity() async {
    final city = _searchController.text.trim();
    if (city.isEmpty) return;

    setState(() => _state = ViewState.loading);

    try {
      final result = await _weatherService.fetchWeather(city);
      setState(() {
        _weather = result;
        _state = ViewState.success;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _state = ViewState.error;
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _buildSearchBar(),
              const SizedBox(height: 24),
              Expanded(child: _buildBody()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      controller: _searchController,
      decoration: InputDecoration(
        hintText: 'Search city',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onSubmitted: (_) => _searchCity(),
      textInputAction: TextInputAction.search,
    );
  }

  Widget _buildBody() {
    switch (_state) {
      case ViewState.empty:
        return const EmptyStateView();
      case ViewState.loading:
        return const LoadingStateView();
      case ViewState.error:
        return ErrorStateView(message: _errorMessage);
      case ViewState.success:
        return WeatherCard(weather: _weather!);
    }
  }
}
