import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:phoenix_plevor_check/main_binding.dart';
import 'package:phoenix_plevor_check/utils/routes/app_routes.dart';
import 'package:phoenix_plevor_check/utils/styles/style.dart';
import 'package:phoenix_plevor_check/utils/translate/appt_ranslations.dart';
import 'package:phoenix_plevor_check/utils/shared_pref/prefs_utils.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsUtils.init();
  setStatusBar();
  await MainBinding().dependencies();
  runApp(const MyApp());
}

void setStatusBar() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ),
  );
  // SystemChrome.setEnabledSystemUIOverlays([]);
  // if android then this line:
  if (GetPlatform.isAndroid) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky, overlays: [
      SystemUiOverlay.top,
    ]);
  } else {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [
      SystemUiOverlay.top,
    ]);
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        SystemChannels.textInput.invokeMethod('TextInput.hide');
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus) {
          FocusScope.of(context).requestFocus(FocusNode());
        }
      },
      child: ScreenUtilInit(
          designSize: const Size(393, 853),
          minTextAdapt: true,
          splitScreenMode: false,
          rebuildFactor: (_, __) => true,
          builder: (context, child) {
            final mediaQuery = MediaQuery.of(context);
            final scale = mediaQuery.textScaler.clamp(minScaleFactor: 1.0, maxScaleFactor: 1.1);
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: scale),
              child: GetMaterialApp(
                  theme: appLightTheme,
                  darkTheme: appLightTheme,
                  debugShowCheckedModeBanner: false,
                  // translations: translations,
                  locale: AppTranslations.locale,
                  fallbackLocale: AppTranslations.fallbackLocale,
                  getPages: routes,
                  initialRoute: AppRoutes.splash,
                  builder: EasyLoading.init(),
                  initialBinding: MainBinding(),
                  routingCallback: (routing) {}),
            );
          }),
    );
  }
}
