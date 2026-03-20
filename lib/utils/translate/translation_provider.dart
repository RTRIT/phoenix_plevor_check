import 'package:get/get.dart';
import 'package:phoenix_plevor_check/ui/config.dart';
import 'package:phoenix_plevor_check/utils/translate/appt_ranslations.dart';

class TranslationProvider extends GetConnect {
  Future<AppTranslations?> getTranslations() async {

    final response = await get(languagesProviderUrl, decoder: AppTranslations.fromJson);

    if (response.hasError) {
      return Future.error(response.statusText!);
    }

    return response.body;
  }
}