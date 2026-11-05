import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:spotify_clone/Presentation/chosse_mode/bloc/theme_cubic.dart';
import 'package:spotify_clone/Presentation/page/splash/splash.dart';
import 'package:spotify_clone/core/config/theme/app-theme.dart';
import 'package:spotify_clone/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );
  await Firebase.initializeApp(
    options:DefaultFirebaseOptions.currentPlatform
  );
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => Themebloc())
      ],
      child: BlocBuilder<Themebloc,ThemeMode> (
       builder: (context, mode) => MaterialApp(
          theme: apptheme.lighttheme,
          darkTheme: apptheme.darktheme,
          themeMode: mode,
          debugShowCheckedModeBanner: false,
          home:const Splashpage() ,
        ),
      ),
    );}}