import 'package:double_v_partners_cjdiez/src/data/db/DbPersistence.dart';
import 'package:double_v_partners_cjdiez/src/data/models/User.dart';
import 'package:double_v_partners_cjdiez/src/data/repositories/UserDataRepository.dart';
import 'package:double_v_partners_cjdiez/src/domain/usecases/get_users_use_case.dart';
import 'package:double_v_partners_cjdiez/src/domain/usecases/save_user_use_case.dart';
import 'package:double_v_partners_cjdiez/src/presentation/ui/NewAddressScreen.dart';
import 'package:double_v_partners_cjdiez/src/presentation/ui/NewUserScreen.dart';
import 'package:double_v_partners_cjdiez/src/presentation/ui/HomeScreen.dart';
import 'package:double_v_partners_cjdiez/src/presentation/ui/UserDetailsScreen.dart';
import 'package:double_v_partners_cjdiez/src/presentation/viewmodels/UserViewModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

/// The Widget that configures your application.
class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  static const String homeRoute = '/';
  static const String newUserRoute = '/add_user';
  static const String userDetailsRoute = '/user_details';
  static const String newAddressRoute = '/add_address';

  // Add this for testing purposes
  static const localizationsDelegates = [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static const supportedLocales = [
    Locale('en', ''), // English, no country code
  ];


  @override
  Widget build(BuildContext context) {
    
    final dbPersistence = DbPersistence();
    final userDataRepository = UserDataRepository(dbPersistence);
    final getUsersUseCase = GetUsersUseCase(userDataRepository);
    final saveUserUseCase = SaveUserUseCase(userDataRepository);

    return ChangeNotifierProvider(
      create: (context) => UserViewModel(
        getUsersUseCase: getUsersUseCase,
        saveUserUseCase: saveUserUseCase,
      ),
      child: MaterialApp(
        // Providing a restorationScopeId allows the Navigator built by the
        // MaterialApp to restore the navigation stack when a user leaves and
        // returns to the app after it has been killed while running in the
        // background.
        restorationScopeId: 'app',

        // Provide the generated AppLocalizations to the MaterialApp. This
        // allows descendant Widgets to display the correct translations
        // depending on the user's locale.
        localizationsDelegates: localizationsDelegates,
        supportedLocales: supportedLocales,

        // Use AppLocalizations to configure the correct application title
        // depending on the user's locale.
        onGenerateTitle: (BuildContext context) =>
            AppLocalizations.of(context)!.appTitle,

        theme: ThemeData(),
        darkTheme: ThemeData.dark(),
        
        // Flutter web url navigation and deep linking.
        onGenerateRoute: (RouteSettings routeSettings) {
          return MaterialPageRoute<void>(
            settings: routeSettings,
            builder: (BuildContext context) {
              switch (routeSettings.name) {
                case newUserRoute:
                  return const NewUserScreen();
                case userDetailsRoute:
                  return UserDetailsScreen(user: routeSettings.arguments as User);
                case newAddressRoute:
                  return const NewAddressScreen();
                case homeRoute:
                default:
                  return const HomeScreen();
              }
            },
          );
        },
      ),
    );
  }
}
