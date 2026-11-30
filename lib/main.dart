import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import 'core/config/env.dart';
import 'core/remote_config.dart';
import 'core/remote_config_source.dart';
import 'features/session_gate.dart';
import 'ui/theme.dart';

void main() {
  Env.assertHttpsInRelease();
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ProviderScope(
    child: UpdateGate(
      load: fetchRemoteConfig,
      buildNumber: buildNumberOf(Env.appVersion),
      title: 'Mise à jour nécessaire',
      message: "Cette version n'est plus prise en charge. Installez la nouvelle version pour continuer.",
      button: 'Mettre à jour',
      theme: fideliaTheme(),
      openUrl: (url) => launchUrl(url, mode: LaunchMode.externalApplication),
      child: const FideliaAdminApp(),
    ),
  ));
}

class FideliaAdminApp extends StatelessWidget {
  const FideliaAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fidelia Admin',
      debugShowCheckedModeBanner: false,
      theme: fideliaTheme(),
      home: const SessionGate(),
    );
  }
}
