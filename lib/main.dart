import 'package:aplikasi_magang/app.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/date_symbol_data_local.dart';

Future<void> main() async {
  //Add widgets Binding
  final WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  // Todo: Init local Storage
  await GetStorage.init();
  // Todo: Await Native Splash
  // FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  // Todo: Inilitialize Firebase
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform).then((FirebaseApp value) => Get.put(AuthenticationRepository()));
  // Todo: Inilitialize Autheniication
  await initializeDateFormatting('id_ID', null);
  runApp( const MyApp());
}
