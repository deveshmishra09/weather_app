import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/bloc/weather_bloc.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  static const Color _inkColor = Color(0xFF1E1E1E);
  static const Color _accentYellow = Color(0xFFE5CE44);
  static const List<Map<String, String>> _stateCapitals = [
    {'state': 'Andhra Pradesh', 'city': 'Amaravati'},
    {'state': 'Arunachal Pradesh', 'city': 'Itanagar'},
    {'state': 'Assam', 'city': 'Dispur'},
    {'state': 'Bihar', 'city': 'Patna'},
    {'state': 'Chhattisgarh', 'city': 'Raipur'},
    {'state': 'Goa', 'city': 'Panaji'},
    {'state': 'Gujarat', 'city': 'Gandhinagar'},
    {'state': 'Haryana', 'city': 'Chandigarh'},
    {'state': 'Himachal Pradesh', 'city': 'Shimla'},
    {'state': 'Jharkhand', 'city': 'Ranchi'},
    {'state': 'Karnataka', 'city': 'Bengaluru'},
    {'state': 'Kerala', 'city': 'Thiruvananthapuram'},
    {'state': 'Madhya Pradesh', 'city': 'Bhopal'},
    {'state': 'Maharashtra', 'city': 'Mumbai'},
    {'state': 'Manipur', 'city': 'Imphal'},
    {'state': 'Meghalaya', 'city': 'Shillong'},
    {'state': 'Mizoram', 'city': 'Aizawl'},
    {'state': 'Nagaland', 'city': 'Kohima'},
    {'state': 'Odisha', 'city': 'Bhubaneswar'},
    {'state': 'Punjab', 'city': 'Chandigarh'},
    {'state': 'Rajasthan', 'city': 'Jaipur'},
    {'state': 'Sikkim', 'city': 'Gangtok'},
    {'state': 'Tamil Nadu', 'city': 'Chennai'},
    {'state': 'Telangana', 'city': 'Hyderabad'},
    {'state': 'Tripura', 'city': 'Agartala'},
    {'state': 'Uttar Pradesh', 'city': 'Lucknow'},
    {'state': 'Uttarakhand', 'city': 'Dehradun'},
    {'state': 'West Bengal', 'city': 'Kolkata'},
  ];
  Timer? _clockTimer;

  @override
  void initState() {
    super.initState();
    context.read<WeatherBloc>().add(WeatherFetched());
    _scheduleClockUpdate();
  }

  void _scheduleClockUpdate() {
    final now = DateTime.now();
    final nextMinute = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute + 1,
    );

    _clockTimer = Timer(nextMinute.difference(now), () {
      if (!mounted) return;
      setState(() {});
      _scheduleClockUpdate();
    });
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    super.dispose();
  }

  Future<void> _showCityPicker(String currentCity) async {
    final selectedCity = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.18),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.7,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.1),
                    width: 1.2,
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
                      child: Column(
                        children: [
                          Container(
                            width: 38,
                            height: 4,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.55),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'Select a city',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: _inkColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'State capitals',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13,
                              color: _inkColor.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                        itemCount: _stateCapitals.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 6),
                        itemBuilder: (context, index) {
                          final stateCapital = _stateCapitals[index];
                          final city = stateCapital['city']!;
                          final isSelected = city == currentCity;

                          return Material(
                            color: Colors.white.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(16),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(16),
                              onTap: () => Navigator.of(context).pop(city),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            stateCapital['state']!,
                                            style: GoogleFonts.plusJakartaSans(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w600,
                                              color: isSelected
                                                  ? _accentYellow
                                                  : _inkColor,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            city,
                                            style: GoogleFonts.plusJakartaSans(
                                              fontSize: 12,
                                              color: _inkColor.withOpacity(0.7),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Icon(
                                      isSelected
                                          ? Icons.check_circle
                                          : Icons.chevron_right,
                                      color: isSelected
                                          ? _accentYellow
                                          : _inkColor.withOpacity(0.7),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (selectedCity != null && mounted) {
      context.read<WeatherBloc>().add(WeatherFetched(cityName: selectedCity));
    }
  }

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    final String formattedTime = DateFormat('HH:mm').format(now);
    final String formattedDate = DateFormat('EEEE | MMM d').format(now);

    return Stack(
      fit: StackFit.expand,
      children: [
        // 1. Background image
        Image.asset(
          'assets/background_images/sunny_weather.jpg',
          fit: BoxFit.cover,
        ),

        // 2. Soft tint so dark text & glass cards stay readable
        Container(color: Colors.white.withOpacity(0.1)),

        // 3. Transparent Scaffold over background
        Scaffold(
          backgroundColor: Colors.transparent,
          extendBodyBehindAppBar: true,
          body: BlocBuilder<WeatherBloc, WeatherState>(
            builder: (context, state) {
              if (state is WeatherFailure) {
                return Center(
                  child: _buildGlassCard(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      state.error,
                      style: const TextStyle(color: _inkColor, fontSize: 16),
                    ),
                  ),
                );
              }

              if (state is! WeatherSuccess) {
                return const Center(
                  child: SpinKitCircle(color: _inkColor, size: 50),
                );
              }

              final data = state.weatherModel;
              final currentTemp = data.currentTemp;
              final currentSky = data.currentSky;
              final currentPressure = data.currentPressure;
              final currentWindSpeed = data.currentWindSpeed;
              final currentHumidity = data.currentHumidity;
              final forecastDays = _buildForecastDays(data.forecastList, now);

              return SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isLandscape =
                        constraints.maxWidth > constraints.maxHeight;
                    final compact = isLandscape;
                    final clockHeader = _buildClockHeader(
                      formattedTime,
                      formattedDate,
                      compact: compact,
                    );
                    final forecastStrip = _buildForecastStrip(
                      forecastDays,
                      compact: compact,
                    );
                    final weatherCard = _buildCurrentWeatherCard(
                      cityName: data.cityName,
                      currentTemp: currentTemp,
                      currentSky: currentSky,
                      currentHumidity: currentHumidity,
                      currentWindSpeed: currentWindSpeed,
                      currentPressure: currentPressure,
                      compact: compact,
                    );
                    final bottomNavigation = _buildBottomNavigation(
                      compact: compact,
                    );
                    final maxContentWidth = constraints.maxWidth > 1200
                        ? 1200.0
                        : (constraints.maxWidth > 700 && !isLandscape
                              ? 720.0
                              : double.infinity);
                    final maxContentHeight =
                        !isLandscape && constraints.maxHeight > 1000
                        ? 900.0
                        : double.infinity;

                    return Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: maxContentWidth,
                          maxHeight: maxContentHeight,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: compact ? 14 : 20,
                            vertical: compact ? 8 : 12,
                          ),
                          child: isLandscape
                              ? Row(
                                  children: [
                                    Expanded(
                                      flex: 4,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          clockHeader,
                                          const SizedBox(height: 18),
                                          forecastStrip,
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      flex: 6,
                                      child: Column(
                                        children: [
                                          Expanded(child: weatherCard),
                                          const SizedBox(height: 6),
                                          bottomNavigation,
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              : Column(
                                  children: [
                                    const SizedBox(height: 8),
                                    clockHeader,
                                    const SizedBox(height: 22),
                                    forecastStrip,
                                    const SizedBox(height: 18),
                                    Expanded(child: weatherCard),
                                    const SizedBox(height: 10),
                                    bottomNavigation,
                                  ],
                                ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  List<_ForecastDay> _buildForecastDays(
    List<dynamic> forecastList,
    DateTime now,
  ) {
    final today = DateTime(now.year, now.month, now.day);
    final groupedForecasts = <DateTime, List<Map>>{};

    for (final forecast in forecastList) {
      if (forecast is! Map) continue;

      final forecastTime = _parseForecastTime(forecast);
      if (forecastTime == null) continue;

      final day = DateTime(
        forecastTime.year,
        forecastTime.month,
        forecastTime.day,
      );
      if (!day.isAfter(today)) continue;

      groupedForecasts.putIfAbsent(day, () => []).add(forecast);
    }

    final days = <_ForecastDay>[];
    for (final entry in groupedForecasts.entries) {
      var low = double.infinity;
      var high = double.negativeInfinity;
      var rainChance = 0.0;

      for (final forecast in entry.value) {
        final main = forecast['main'];
        if (main is Map) {
          final temp = main['temp'];
          final minTemp = main['temp_min'];
          final maxTemp = main['temp_max'];
          if (minTemp is num || temp is num) {
            low = math.min(
              low,
              (minTemp is num ? minTemp : temp as num).toDouble(),
            );
          }
          if (maxTemp is num || temp is num) {
            high = math.max(
              high,
              (maxTemp is num ? maxTemp : temp as num).toDouble(),
            );
          }
        }

        final pop = forecast['pop'];
        if (pop is num) rainChance = math.max(rainChance, pop.toDouble());
      }

      if (!low.isFinite || !high.isFinite) continue;

      final representative = entry.value.firstWhere((forecast) {
        final time = _parseForecastTime(forecast);
        return time != null && time.hour >= 11 && time.hour <= 14;
      }, orElse: () => entry.value.first);
      final weather = representative['weather'];
      final sky = weather is List && weather.isNotEmpty && weather.first is Map
          ? weather.first['main']?.toString() ?? 'Clear'
          : 'Clear';

      days.add(
        _ForecastDay(
          date: entry.key,
          low: low,
          high: high,
          rainChance: (rainChance * 100).round(),
          sky: sky,
        ),
      );
      if (days.length == 4) break;
    }

    return days;
  }

  DateTime? _parseForecastTime(Map forecast) {
    final rawDate = forecast['dt_txt'];
    if (rawDate is String) return DateTime.tryParse(rawDate);

    final timestamp = forecast['dt'];
    if (timestamp is num) {
      return DateTime.fromMillisecondsSinceEpoch(timestamp.toInt() * 1000);
    }
    return null;
  }

  Widget _buildClockHeader(
    String formattedTime,
    String formattedDate, {
    required bool compact,
  }) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            formattedTime,
            style: GoogleFonts.plusJakartaSans(
              fontSize: compact ? 44 : 58,
              fontWeight: FontWeight.w600,
              color: _inkColor,
              letterSpacing: -1,
              height: 1.05,
            ),
          ),
          SizedBox(height: compact ? 3 : 6),
          Text(
            formattedDate,
            style: GoogleFonts.plusJakartaSans(
              fontSize: compact ? 12 : 14,
              fontWeight: FontWeight.w500,
              color: _inkColor.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  IconData _weatherIcon(String sky) {
    switch (sky.toLowerCase()) {
      case 'clouds':
      case 'rain':
      case 'drizzle':
      case 'thunderstorm':
        return Icons.cloud;
      case 'snow':
        return Icons.ac_unit;
      default:
        return Icons.wb_sunny;
    }
  }

  Widget _buildForecastStrip(
    List<_ForecastDay> forecastDays, {
    required bool compact,
  }) {
    return _buildGlassCard(
      padding: EdgeInsets.symmetric(
        vertical: compact ? 8 : 12,
        horizontal: compact ? 5 : 8,
      ),
      child: SizedBox(
        height: compact ? 100 : 112,
        child: forecastDays.isEmpty
            ? Center(
                child: Text(
                  'Forecast unavailable',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    color: _inkColor,
                  ),
                ),
              )
            : Row(
                children: forecastDays
                    .map(
                      (day) => Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 2,
                              vertical: compact ? 3 : 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text(
                                  DateFormat(
                                    'EEE d',
                                  ).format(day.date).toUpperCase(),
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: compact ? 8 : 9,
                                    fontWeight: FontWeight.w600,
                                    color: _inkColor,
                                  ),
                                ),
                                Icon(
                                  _weatherIcon(day.sky),
                                  size: compact ? 18 : 24,
                                  color: day.sky.toLowerCase() == 'clear'
                                      ? _accentYellow
                                      : _inkColor,
                                ),
                                Text(
                                  '${day.high.round()}° / ${day.low.round()}°',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: compact ? 9 : 10,
                                    fontWeight: FontWeight.w500,
                                    color: _inkColor,
                                  ),
                                ),
                                Text(
                                  compact
                                      ? '${day.rainChance}%'
                                      : '${day.rainChance}% Rain',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: compact ? 8 : 9,
                                    color: _inkColor.withOpacity(0.65),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
      ),
    );
  }

  Widget _buildCurrentWeatherCard({
    required String cityName,
    required double currentTemp,
    required String currentSky,
    required int currentHumidity,
    required double currentWindSpeed,
    required int currentPressure,
    required bool compact,
  }) {
    final isSunny = currentSky.toLowerCase() == 'clear';

    return _buildGlassCard(
      padding: EdgeInsets.fromLTRB(
        compact ? 14 : 20,
        compact ? 4 : 12,
        compact ? 12 : 18,
        compact ? 12 : 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  cityName,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: _inkColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                onPressed: () => _showCityPicker(cityName),
                tooltip: 'Change city',
                icon: const Icon(Icons.more_horiz),
                color: _inkColor,
              ),
            ],
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${currentTemp.round()}°',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: compact ? 44 : 54,
                          fontWeight: FontWeight.w500,
                          height: 1,
                          color: _inkColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        currentSky,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: compact ? 12 : 13,
                          color: _inkColor.withOpacity(0.8),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Humidity $currentHumidity%',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: compact ? 11 : 12,
                          color: _inkColor.withOpacity(0.75),
                        ),
                      ),
                      Text(
                        'Wind $currentWindSpeed km/h',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: compact ? 11 : 12,
                          color: _inkColor.withOpacity(0.75),
                        ),
                      ),
                      Text(
                        'Pressure $currentPressure hPa',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: compact ? 11 : 12,
                          color: _inkColor.withOpacity(0.75),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: compact ? 84 : 104,
                  height: compact ? 90 : 112,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (isSunny)
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Container(
                            width: compact ? 48 : 58,
                            height: compact ? 48 : 58,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: _accentYellow,
                            ),
                          ),
                        ),
                      Icon(
                        isSunny ? Icons.cloud : _weatherIcon(currentSky),
                        size: compact ? 72 : 88,
                        color: isSunny ? Colors.white : _inkColor,
                        shadows: const [
                          Shadow(
                            color: Color(0x33000000),
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation({required bool compact}) {
    return SizedBox(
      height: compact ? 44 : 54,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavigationItem(Icons.cloud, 'Weather', selected: true),
          _buildNavigationItem(Icons.near_me, 'Location'),
          _buildNavigationItem(Icons.settings, 'Settings'),
        ],
      ),
    );
  }

  Widget _buildNavigationItem(
    IconData icon,
    String label, {
    bool selected = false,
  }) {
    final color = selected ? _inkColor : _inkColor.withOpacity(0.5);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 19, color: color),
        const SizedBox(height: 3),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(fontSize: 9, color: color),
        ),
      ],
    );
  }

  Widget _buildGlassCard({
    required Widget child,
    required EdgeInsetsGeometry padding,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.15),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.white.withOpacity(0.1), width: 1.2),
        ),
        child: child,
      ),
    );
  }
}

class _ForecastDay {
  final DateTime date;
  final double low;
  final double high;
  final int rainChance;
  final String sky;

  const _ForecastDay({
    required this.date,
    required this.low,
    required this.high,
    required this.rainChance,
    required this.sky,
  });
}
