import 'package:flutter/material.dart';
import 'social_platform.dart';

/// Facebook
class FacebookPlatform extends SocialPlatform {
  const FacebookPlatform()
      : super(
          name: 'Facebook',
          url: 'https://www.facebook.com/share/16surtHZKf/',
          icon: Icons.facebook,
        );

  @override
  void open() {
    debugPrint('Opening Facebook: $url');
    // هنضيف كود url_launcher لاحقًا
  }
}

/// Instagram
class InstagramPlatform extends SocialPlatform {
  const InstagramPlatform()
      : super(
          name: 'Instagram',
          url: 'https://www.instagram.com/veilux_comp?igsh=ZW10ZW9rN29saWdo',
          icon: Icons.camera_alt,
        );

  @override
  void open() {
    debugPrint('Opening Instagram: $url');
  }
}

/// LinkedIn
class LinkedInPlatform extends SocialPlatform {
  const LinkedInPlatform()
      : super(
          name: 'LinkedIn',
          url: 'https://www.linkedin.com/company/veilux-company/',
          icon: Icons.business,
        );

  @override
  void open() {
    debugPrint('Opening LinkedIn: $url');
  }
}

/// TikTok
class WhatsAppPlatform extends SocialPlatform {
  const WhatsAppPlatform()
      : super(
          name: 'WhatsApp',
          url: 'https://wa.me/message/REZIVKUIEBXBG1',
          icon: Icons.call,
        );

  @override
  void open() {
    debugPrint('Opening TikTok: $url');
  }
}
