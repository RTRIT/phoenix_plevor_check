import 'package:get/utils.dart';
import 'package:phoenix_plevor_check/utils/loading/loading_utils.dart';
import 'package:url_launcher/url_launcher.dart';

class LauncherUtils {
  static Future<void> launchURL(String url) async {
    if (GetPlatform.isIOS){
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        LoadingUtils.showError('Can not launch url');
      }
    } else {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
      } else {
        LoadingUtils.showError('Can not launch url');
      }
    }
  }
}
