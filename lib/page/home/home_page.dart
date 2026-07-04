import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'package:weather_app/model/weather.dart';
import 'package:weather_app/page/detail_page.dart/detail_page.dart';
import 'package:weather_app/page/home/widgets/home_detail_weather.dart';
import 'package:weather_app/page/home/widgets/home_location.dart';
import 'package:weather_app/page/home/widgets/home_temperature.dart';
import 'package:weather_app/page/home/widgets/home_weather_icon.dart';
import 'package:weather_app/providers/weather_provider.dart';

import 'package:weather_app/page/my_app.dart';
import 'package:weather_app/main.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<WeatherProvider>().getWeatherCurrent();

    _setupFirebaseMessaging();
    _handleNotificationTap();
    _subscribeToWeatherTopic();

    _scheduleDailyMorningNotification();
  }

  // =================================================================
  // KHU VỰC 1: XỬ LÝ FIREBASE CLOUD MESSAGING (PUSH TỪ SERVER)
  // =================================================================

  Future<void> _handleNotificationTap() async {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('👉 Đã bấm vào thông báo khi app chạy ngầm!');
      _navigateToDetail();
    });

    RemoteMessage? initialMessage = await FirebaseMessaging.instance
        .getInitialMessage();
    if (initialMessage != null) {
      debugPrint('👉 Đã bấm vào thông báo để khởi động app!');
      Future.delayed(const Duration(milliseconds: 500), () {
        _navigateToDetail();
      });
    }
  }

  void _navigateToDetail() {
    navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (context) => const DetailPage()),
    );
  }

  void _subscribeToWeatherTopic() async {
    try {
      await FirebaseMessaging.instance.subscribeToTopic('weather_hanoi');
      debugPrint('✅ Đã đăng ký topic: weather_hanoi');
    } catch (e) {
      debugPrint('❌ Lỗi đăng ký topic: $e');
    }
  }

  void _setupFirebaseMessaging() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('📩 Nhận được thông báo khi app đang mở!');
      if (message.notification != null) {
        String title = message.notification!.title ?? 'Thông báo thời tiết';
        String body = message.notification!.body ?? '';

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            margin: EdgeInsets.only(
              bottom: MediaQuery.of(context).size.height - 180,
              left: 16,
              right: 16,
            ),
            content: Row(
              children: [
                const Icon(Icons.notifications_active, color: Colors.white),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(body),
                    ],
                  ),
                ),
              ],
            ),
            backgroundColor: const Color(0xff1D6CF3),
            duration: const Duration(seconds: 5),
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'XEM',
              textColor: Colors.yellow,
              onPressed: () => _navigateToDetail(),
            ),
          ),
        );
      }
    });
  }

  // =================================================================
  // KHU VỰC 2: XỬ LÝ LOCAL NOTIFICATION (HẸN GIỜ TRONG APP)
  // =================================================================

  void _scheduleDailyMorningNotification() async {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      7,
      0,
    );

    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    await flutterLocalNotificationsPlugin.zonedSchedule(
      id: 101,
      title: 'Bản tin thời tiết 🌤️',
      body:
          'Hôm nay trời nắng đẹp, nhiệt độ mát mẻ. Chúc bạn một ngày tốt lành!',
      scheduledDate: scheduledDate,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'high_importance_channel',
          'Cảnh báo thời tiết',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  // ĐÃ SỬA HÀM NÀY ĐỂ BẮT LỖI VÀ BẮN TỨC THÌ
  void _scheduleTestNotification() async {
    try {
      debugPrint("🚀 Đang kích hoạt lệnh bắn thông báo tức thì...");

      await flutterLocalNotificationsPlugin.show(
        id: 99,
        title: 'Kiểm tra tức thì 🚀',
        body: 'Nếu bạn thấy cái này, khởi tạo đã thành công!',
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'high_importance_channel',
            'Cảnh báo thời tiết',
            importance: Importance.max,
            priority: Priority.high,
          ),
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã chạy lệnh bắn ngay lập tức!')),
      );
    } catch (e) {
      // In lỗi ra tab Debug Console để bắt bệnh
      debugPrint("❌ LỖI RỒI: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi: $e'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _scheduleTestNotification,
        backgroundColor: Colors.white,
        child: const Icon(Icons.timer, color: Color(0xff1D6CF3)),
      ),
      body: Container(
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xff1D6CF3), Color(0xff19D2FE)],
          ),
        ),
        child: FutureBuilder(
          future: context.read<WeatherProvider>().getWeatherCurrent(),
          initialData: null,
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }
            if (!snapshot.hasData) {
              return const Center(
                child: Text(
                  'Không có dữ liệu thời tiết',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
            WeatherData data = snapshot.data as WeatherData;

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                HomeWeatherIcon(nameIcon: data.weather[0].main),
                HomeTemperature(temp: data.main.temp),
                HomeLocation(namelocation: data.name),
                const SizedBox(height: 40),
                HomeDetailWeather(
                  humidity: data.main.humidity,
                  speedWind: data.wind.speed,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
