import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'api_service.dart';

/// Penangan pesan saat aplikasi tertutup / di latar belakang.
/// Notifikasi sistem ditampilkan Android dari payload FCM.
@pragma('vm:entry-point')
Future<void> penanganLatar(RemoteMessage pesan) async {
  await Firebase.initializeApp();
}

/// Push notification real-time (FCM): izin, token perangkat,
/// notifikasi sistem saat aplikasi dibuka maupun tertutup.
class PushService {
  PushService._();

  static final _lokal = FlutterLocalNotificationsPlugin();
  static bool _siap = false;

  static const _kanal = AndroidNotificationChannel(
    'info_warga',
    'Info Warga',
    description: 'Pengumuman, berita, dan status aspirasi lingkungan RT',
    importance: Importance.high,
  );

  static Future<void> mulai() async {
    if (kIsWeb) return; // Push hanya untuk aplikasi Android terpasang.
    try {
      if (!_siap) {
        await Firebase.initializeApp();
        FirebaseMessaging.onBackgroundMessage(penanganLatar);

        const initLokal = InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        );
        await _lokal.initialize(initLokal);
        await _lokal
            .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>()
            ?.createNotificationChannel(_kanal);

        // Saat aplikasi sedang dibuka, tampilkan sebagai notifikasi sistem.
        FirebaseMessaging.onMessage.listen(_tampil);
        FirebaseMessaging.instance.onTokenRefresh.listen(_kirimToken);
        _siap = true;
      }

      await FirebaseMessaging.instance.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null) await _kirimToken(token);
    } catch (_) {
      // Push gagal tidak boleh mengganggu aplikasi utama.
    }
  }

  static Future<void> _kirimToken(String token) async {
    if (!api.sudahLogin) return;
    try {
      await api.simpanTokenFcm(token);
    } catch (_) {}
  }

  static Future<void> _tampil(RemoteMessage pesan) async {
    final n = pesan.notification;
    if (n == null) return;
    await _lokal.show(
      pesan.hashCode,
      n.title,
      n.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _kanal.id,
          _kanal.name,
          channelDescription: _kanal.description,
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
      ),
    );
  }
}
