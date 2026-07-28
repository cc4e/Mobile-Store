import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'di/injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://uwqpvrpbzsbatvilpvpg.supabase.co',
    publishableKey: 'sb_publishable_TZeBn9-cg20a9VSPJi7qrg__pGuVfGK',
  );

  await initDependencies();

  runApp(const App());
}
