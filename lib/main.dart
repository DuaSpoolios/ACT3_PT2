import 'package:flutter/material.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFE6E6FA), // lavender
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE6E6FA),
          foregroundColor: Colors.purple,
        ),
      ),
      home: const WeatherTabs(),
    );
  }
}

class WeatherTabs extends StatefulWidget {
  const WeatherTabs({super.key});

  @override
  State<WeatherTabs> createState() => _WeatherTabsState();
}

class _WeatherTabsState extends State<WeatherTabs>
    with SingleTickerProviderStateMixin, RestorationMixin {
  late TabController _tabController;
  final RestorableInt tabIndex = RestorableInt(0);

  @override
  String get restorationId => 'weather_tabs';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(tabIndex, 'tab_index');
    _tabController.index = tabIndex.value;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      setState(() {
        tabIndex.value = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    tabIndex.dispose();
    super.dispose();
  }

  //Image links
  final String sunnyImg  = 'https://thumbs.dreamstime.com/b/sunny-day-1868032.jpg';
  final String rainyImg  = 'https://thumbs.dreamstime.com/b/rain-umbrella-rain-umbrella-weather-concept-154769997.jpg?w=1400';
  final String snowyImg  = 'https://thumbs.dreamstime.com/b/snowy-trees-city-park-sunny-day-white-background-132778541.jpg';
  final String cloudyImg = 'https://t3.ftcdn.net/jpg/03/10/45/78/360_F_310457894_HIpFBaxSQxiptoVgx0y1o4ZGXyH92YO9.jpg';
  // ----------------------------------------------

  Widget _weatherImage(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        url,
        width: 300,
        height: 200,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stack) => Container(
          width: 300,
          height: 200,
          color: const Color(0xFFEDE7F6),
          alignment: Alignment.center,
          child: const Text(
            'Image failed to load',
            style: TextStyle(color: Colors.purple),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tabs = ['Sunny', 'Rainy', 'Snowy', 'Cloudy'];
    final images = [sunnyImg, rainyImg, snowyImg, cloudyImg];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather Gallery'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.purple,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.purple,
          tabs: [for (final t in tabs) Tab(text: t)],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          for (final img in images)
            Center(child: _weatherImage(img)),
        ],
      ),
      bottomNavigationBar: const BottomAppBar(
        color: Color(0xFFE6E6FA),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            "Weather App – 4 Images",
            style: TextStyle(color: Colors.purple, fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
