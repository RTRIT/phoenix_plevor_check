import 'package:dio/dio.dart';
import 'package:get/get.dart' hide MultipartFile, FormData;
import 'package:phoenix_plevor_check/data/api/network_client.dart';
import 'package:phoenix_plevor_check/domain/translation_repository.dart';
import 'package:phoenix_plevor_check/model/user_model.dart';
import 'package:phoenix_plevor_check/utils/shared_pref/prefs_utils.dart';
import 'package:phoenix_plevor_check/utils/translate/appt_ranslations.dart';

class TranslationRepositoryImpl implements TranslationRepository {
  final client = Get.find<HTTPProvider>();

  @override
  Future<AppTranslations> getTranslations() async {
    var params = {
      'p': 'user',
      'a': 'loadMultilingual',
      'token': appPrefs.userToken,
    };

    final response = await client.makeGet('', query: params);

    return AppTranslations.fromJson(response);
  }

  @override
  Future<void> updateUserLanguage(AvailableLanguage language) async {
    var params = {
      'p': 'user',
      'a': 'updateLanguage',
      'token': appPrefs.userToken,
    };

    var data = FormData.fromMap({
      'language': language.language,
    });

    await client.makePost('', queryParameters: params, data: data);
  }
}
