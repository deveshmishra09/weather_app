import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/bloc/weather_bloc.dart';
import 'package:weather_app/data/data_provider/weather_data_provider.dart';
import 'package:weather_app/data/repository/weather_repository.dart';
import 'package:weather_app/presentation/screens/weather_screen.dart';

void main() {
  testWidgets('weather screen adapts when rotated to landscape', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    final repository = WeatherRepository(_FixtureWeatherDataProvider());
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => WeatherBloc(repository),
        child: const MaterialApp(home: WeatherScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Delhi'), findsOneWidget);
    expect(tester.takeException(), isNull);

    tester.view.physicalSize = const Size(844, 390);
    await tester.pumpAndSettle();

    expect(find.text('Delhi'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

class _FixtureWeatherDataProvider extends WeatherDataProvider {
  @override
  Future<String> getCurrentWeather(String cityName) async {
    final forecast = List.generate(4, (index) {
      final date = DateTime.now().add(Duration(days: index + 1));
      return {
        'dt_txt': DateFormat('yyyy-MM-dd 12:00:00').format(date),
        'main': {'temp': 24.0, 'temp_min': 20.0, 'temp_max': 27.0},
        'weather': [
          {'main': 'Clear'},
        ],
        'pop': 0.1,
      };
    });

    return jsonEncode({
      'cod': '200',
      'city': {'name': cityName},
      'list': [
        {
          'main': {'temp': 24.0, 'pressure': 1012, 'humidity': 55},
          'weather': [
            {'main': 'Clear'},
          ],
          'wind': {'speed': 3.2},
        },
        ...forecast,
      ],
    });
  }
}
