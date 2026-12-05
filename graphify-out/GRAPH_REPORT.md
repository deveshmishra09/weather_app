# Graph Report - C:\Users\Devesh\Desktop\Flutter_Projects\Projects\weather_app  (2026-08-09)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 246 nodes · 341 edges · 17 communities (15 shown, 2 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 18 edges (avg confidence: 0.8)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Win32Window
- win32_window.cpp
- weather_bloc.dart
- my_application.cc
- FlutterMacOS
- main.dart
- additional_info_item.dart
- weather_model.dart
- AppDelegate
- wWinMain
- manifest.json
- MainActivity.kt
- secrets.dart

## God Nodes (most connected - your core abstractions)
1. `Win32Window` - 22 edges
2. `MessageHandler` - 12 edges
3. `WeatherBloc` - 11 edges
4. `FlutterWindow` - 10 edges
5. `Create` - 10 edges
6. `WndProc` - 10 edges
7. `MessageHandler` - 9 edges
8. `WeatherState` - 7 edges
9. `_MyApplication` - 7 edges
10. `OnCreate` - 7 edges

## Surprising Connections (you probably didn't know these)
- `wWinMain()` --calls--> `CreateAndAttachConsole()`  [INFERRED]
  windows/runner/main.cpp → windows/runner/utils.cpp
- `Win32Window::Win32Window()` --calls--> `Destroy`  [INFERRED]
  windows/runner/win32_window.cpp → windows/runner/win32_window.h
- `build` --references--> `WeatherRepository`  [EXTRACTED]
  lib/main.dart → lib/data/repository/weather_repository.dart
- `my_application_activate()` --calls--> `fl_register_plugins()`  [INFERRED]
  linux/runner/my_application.cc → linux/flutter/generated_plugin_registrant.cc
- `main()` --calls--> `my_application_new()`  [INFERRED]
  linux/runner/main.cc → linux/runner/my_application.cc

## Import Cycles
- None detected.

## Communities (17 total, 2 thin omitted)

### Community 0 - "Win32Window"
Cohesion: 0.09
Nodes (27): PluginRegistry, RECT, unique_ptr, RegisterPlugins(), DartProject, HWND, LPARAM, LRESULT (+19 more)

### Community 1 - "win32_window.cpp"
Cohesion: 0.12
Nodes (26): Point, Size, HWND, LPARAM, LRESULT, UINT, wchar_t, WPARAM (+18 more)

### Community 2 - "weather_bloc.dart"
Cohesion: 0.11
Nodes (27): @immutable, Bloc, error, WeatherEvent, WeatherFailure, WeatherFetched, WeatherInitial, WeatherLoading (+19 more)

### Community 3 - "my_application.cc"
Cohesion: 0.09
Nodes (22): FlPluginRegistry, FlView, GApplication, gboolean, gchar, GObject, GtkApplication, fl_register_plugins() (+14 more)

### Community 4 - "FlutterMacOS"
Cohesion: 0.10
Nodes (16): Cocoa, Flutter, FlutterMacOS, FlutterPluginRegistry, FlutterSceneDelegate, FlutterViewController, Foundation, SceneDelegate (+8 more)

### Community 5 - "main.dart"
Cohesion: 0.12
Nodes (17): dart:convert, getCurrentWeather, WeatherDataProvider, getCurrentWeather, weatherDataProvider, WeatherRepository, build, main (+9 more)

### Community 6 - "additional_info_item.dart"
Cohesion: 0.12
Nodes (16): IconData, AdditionalInfoItem, build, icon, label, value, build, HourlyForcastItem (+8 more)

### Community 7 - "weather_model.dart"
Cohesion: 0.12
Nodes (16): copyWith, currentHumidity, currentPressure, currentSky, currentTemp, currentWeatherData, currentWindSpeed, forecastList (+8 more)

### Community 8 - "AppDelegate"
Cohesion: 0.16
Nodes (10): Any, FlutterAppDelegate, FlutterImplicitEngineBridge, FlutterImplicitEngineDelegate, AppDelegate, Bool, AppDelegate, Bool (+2 more)

### Community 9 - "wWinMain"
Cohesion: 0.22
Nodes (9): _In_, _In_opt_, string, vector, wWinMain(), wchar_t, CreateAndAttachConsole(), GetCommandLineArguments() (+1 more)

### Community 10 - "manifest.json"
Cohesion: 0.18
Nodes (10): background_color, description, display, icons, name, orientation, prefer_related_applications, short_name (+2 more)

## Knowledge Gaps
- **53 isolated node(s):** `weatherRepository`, `_getCurrentWeather`, `weatherModel`, `error`, `getCurrentWeather` (+48 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `FlutterWindow` connect `Win32Window` to `wWinMain`, `FlutterMacOS`?**
  _High betweenness centrality (0.111) - this node is a cross-community bridge._
- **Why does `Win32Window` connect `Win32Window` to `wWinMain`, `win32_window.cpp`?**
  _High betweenness centrality (0.081) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `MessageHandler` (e.g. with `Destroy` and `GetClientArea`) actually correct?**
  _`MessageHandler` has 4 INFERRED edges - model-reasoned connections that need verification._
- **Are the 2 inferred relationships involving `Create` (e.g. with `Destroy` and `UpdateTheme`) actually correct?**
  _`Create` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `weatherRepository`, `_getCurrentWeather`, `weatherModel` to the rest of the system?**
  _53 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Win32Window` be split into smaller, more focused modules?**
  _Cohesion score 0.0896551724137931 - nodes in this community are weakly interconnected._
- **Should `win32_window.cpp` be split into smaller, more focused modules?**
  _Cohesion score 0.12183908045977011 - nodes in this community are weakly interconnected._