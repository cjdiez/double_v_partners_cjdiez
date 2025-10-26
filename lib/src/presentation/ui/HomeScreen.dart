import 'package:double_v_partners_cjdiez/src/app.dart';
import 'package:double_v_partners_cjdiez/src/presentation/ui/NewUserScreen.dart';
import 'package:double_v_partners_cjdiez/src/presentation/ui/UserDetailsScreen.dart';
import 'package:double_v_partners_cjdiez/src/presentation/viewmodels/UserViewModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

/// Displays a list of SampleItems.
class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<UserViewModel>(context, listen: false).getUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(AppLocalizations.of(context)!.homeScreenTitle),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(20, 30),
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pushNamed(
                context,
                MyApp.newUserRoute,
              );
            },
            child: const Text('+'),
          ),
          const SizedBox(width: 10)
        ]
      ),

      body: const _UserListContent(),
    );
  }
}

class _UserListContent extends StatelessWidget {
  const _UserListContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserViewModel>(
      builder: (context, viewModel, child) {
        if (viewModel.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (viewModel.users.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(AppLocalizations.of(context)!.noUsersFound),
                const Text(""),
                Image.asset(
                  'assets/images/empty-inbox-icon.png',
                  width: 100, height: 100,
                  fit: BoxFit.cover
                )
              ]
            )
          );
        }
        
        return ListView.builder(
          restorationId: 'homeScreen',
          itemCount: viewModel.users.length,
          itemBuilder: (BuildContext context, int index) {
            final user = viewModel.users[index];

            return ListTile(
              title: Text('${AppLocalizations.of(context)!.user}: ${user.name ?? ''} ${user.lastName ?? ''}'),
              leading: const CircleAvatar(
                foregroundImage: AssetImage('assets/images/flutter_logo.png'),
              ),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  MyApp.userDetailsRoute,
                  arguments: user,
                );
              }
            );
          },
        );
      }
    );
  }
}
