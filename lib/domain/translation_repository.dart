import 'package:phoenix_plevor_check/model/user_model.dart';
import 'package:phoenix_plevor_check/utils/translate/appt_ranslations.dart';

abstract class TranslationRepository {
  Future<AppTranslations> getTranslations();

  Future<void> updateUserLanguage(AvailableLanguage language);
}