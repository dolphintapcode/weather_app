import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:geolocator/geolocator.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:weather_app/page/my_app.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'firebase_options.dart';

const AndroidNotificationChannel channel = AndroidNotificationChannel(
  'high_importance_channel', // ID của kênh (nhớ kỹ dòng này)
  'Cảnh báo thời tiết', // Tên kênh sẽ hiện trong cài đặt của điện thoại
  description:
      'Kênh này dùng để bung popup thông báo các cảnh báo thời tiết quan trọng.',
  importance: Importance
      .max, // ĐÂY LÀ CHÌA KHÓA: Ép thông báo phải nhảy popup (Heads-up)
);

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

// 2. HÀM XỬ LÝ BACKGROUND: Chạy khi app đang chạy ngầm hoặc đã bị tắt hoàn toàn
// Lưu ý: BẮT BUỘC phải đặt hàm này ở ngoài cùng (top-level), không nằm trong class nào.
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Cần khởi tạo lại Firebase trong luồng background
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  debugPrint(
    "📩 Đã nhận thông báo chạy ngầm. Message ID: ${message.messageId}",
  );
}

Future<Position> _determinePosition() async {
  bool serviceEnabled;
  LocationPermission permission;

  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    return Future.error('Dịch vụ định vị chưa được bật.');
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return Future.error('Quyền truy cập vị trí bị từ chối.');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    return Future.error(
      'Quyền truy cập vị trí bị từ chối vĩnh viễn, không thể yêu cầu quyền.',
    );
  }

  return await Geolocator.getCurrentPosition();
}

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  // 1. KHỞI TẠO DATA MÚI GIỜ
  tz.initializeTimeZones();
  // Set mặc định múi giờ Việt Nam
  tz.setLocalLocation(tz.getLocation('Asia/Ho_Chi_Minh'));

  // 3. KHỞI TẠO FIREBASE
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // 4. LẮNG NGHE BACKGROUND MESSAGE
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // 4.1 TẠO KÊNH THÔNG BÁO CHO ANDROID TRƯỚC KHI APP CHẠY
  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >()
      ?.createNotificationChannel(channel);

  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
  );

  await flutterLocalNotificationsPlugin.initialize(
    settings: initializationSettings,
  );

  // 5. XIN QUYỀN NHẬN THÔNG BÁO (Rất quan trọng cho iOS và Android 13 trở lên)
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );
  debugPrint('Trạng thái cấp quyền thông báo: ${settings.authorizationStatus}');

  // 6. LẤY FCM TOKEN
  // Token này chính là "địa chỉ nhà" của chiếc điện thoại. Firebase cần nó để biết gửi thông báo cho ai.
  String? token = await messaging.getToken();
  debugPrint("🔥 FCM Token của thiết bị này: $token");

  Position positionCurrent = await _determinePosition();

  runApp(MyApp(positionCurrent: positionCurrent));
}
