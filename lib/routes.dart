import 'package:flutter/material.dart';
import 'package:selvaraj_shanmugam/mobile/contact_mobile.dart';
import 'package:selvaraj_shanmugam/mobile/landing_page_mobile.dart';
import 'package:selvaraj_shanmugam/web/about_web.dart';
import 'package:selvaraj_shanmugam/web/contact_web.dart';
import 'package:selvaraj_shanmugam/web/landing_page_web.dart';
import 'package:selvaraj_shanmugam/web/works_web.dart';

import 'common/blog.dart';
import 'mobile/about_mobile.dart';
import 'mobile/works_mobile.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => LayoutBuilder(builder: (context, constraints) {
            if (constraints.maxWidth > 800) {
              return LandingPageWeb();
            } else {
              return LandingPageMobile();
            }
          }),
        );
      case '/contact':
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => LayoutBuilder(builder: (context, constraints) {
            if (constraints.maxWidth > 800) {
              return ContactWeb();
            } else {
              return ContactMobile();
            }
          }),
        );
      case '/about':
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => LayoutBuilder(builder: (context, constraints) {
            if (constraints.maxWidth > 800) {
              return AboutWeb();
            } else {
              return AboutMobile();
            }
          }),
        );
      case '/blog':
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => Blog(),
        );
      case '/works':
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => LayoutBuilder(builder: (context, constraints) {
            if (constraints.maxWidth > 800) {
              return WorksWeb();
            } else {
              return WorksMobile();
            }
          }),
        );
      default:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => LayoutBuilder(builder: (context, constraints) {
            if (constraints.maxWidth > 800) {
              return LandingPageWeb();
            } else {
              return LandingPageMobile();
            }
          }),
        );
    }
  }
}
