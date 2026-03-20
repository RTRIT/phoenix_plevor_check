import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response, FormData, MultipartFile;
import 'package:phoenix_plevor_check/data_controller.dart';
import 'package:phoenix_plevor_check/utils/routes/app_navigators.dart';
import 'package:phoenix_plevor_check/utils/shared_pref/prefs_utils.dart';
import '../../domain/auth_repository.dart';

//SOLUTION: https://github.com/cfug/dio/blob/main/example/lib/queued_interceptor_crsftoken.dart

class AppInterceptor extends QueuedInterceptorsWrapper {
  final Dio dio;
  bool isRefreshingToken = false;

  AppInterceptor({
    required this.dio,
  });

  Future<void> refreshToken() async {
    try {
      final authRepository = Get.find<AuthRepository>();
      final user = await authRepository.refreshToken();
      var dataController = Get.find<DataController>();
      dataController.user = user;
      dataController.fetchAndSetLanguage();
      PrefsUtils().userToken = user.token ?? '';
      PrefsUtils().refreshToken = user.refreshToken ?? '';
      PrefsUtils().userId = user.id ?? '';
    } catch (e) {
      PrefsUtils().clear();
      AppNavigators.gotoSplash();
      isRefreshingToken = false; // Reset the flag
      rethrow;
    }
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      if (!isRefreshingToken) {
        isRefreshingToken = true;
        try {
          await refreshToken();
        } catch (e) {
          return handler
              .next(err); // If refreshToken throws, pass the original error
        }
        isRefreshingToken = false;
        // Retry the original request
        var options = err.requestOptions;
        options.queryParameters['token'] = PrefsUtils().userToken;
        if (options.data is FormData) {
          FormData formData = FormData();
          formData.fields.addAll(options.data.fields);

          for (MapEntry mapFile in options.data.files) {
            formData.files.add(MapEntry(
                mapFile.key,
                MultipartFile.fromFileSync(mapFile.value.filename,
                    contentType: mapFile.value.contentType,
                    filename: mapFile.value.filename)));
          }
          options.data = formData;
        }
        final originResult = await dio.fetch(options);
        if (originResult.statusCode == 200) {
          return handler.resolve(originResult);
        }
        return handler.reject(
          DioException(requestOptions: err.requestOptions),
        );
      }
    }
    return handler.next(err);
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    handler.next(options);
  }
}
