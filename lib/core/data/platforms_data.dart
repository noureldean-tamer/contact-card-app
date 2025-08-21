import '../models/social_platform.dart';
import '../models/platforms.dart';

class PlatformsData {
  static const List<SocialPlatform> all = [
    FacebookPlatform(),
    InstagramPlatform(),
    LinkedInPlatform(),
    WhatsAppPlatform(),
  ];
}
