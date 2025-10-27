import 'package:double_v_partners_cjdiez/src/data/models/Address.dart';
import 'package:double_v_partners_cjdiez/src/data/models/User.dart';
import 'package:double_v_partners_cjdiez/src/utils/UiUtils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:geocoding/geocoding.dart';
import 'package:url_launcher/url_launcher.dart';

/// Displays detailed information about a SampleItem.
class UserDetailsScreen extends StatefulWidget {
  final User user;
  const UserDetailsScreen({super.key, required this.user});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  final Map<int, Location?> _locations = {};

  @override
  void initState() {
    super.initState();
    _geocodeAddresses();
  }

  Future<void> _geocodeAddresses() async {
    if (widget.user.addresses == null) return;

    for (var i = 0; i < widget.user.addresses!.length; i++) {
      Address address = widget.user.addresses![i];
      print('address: ${address.address}, ${address.city}, ${address.department}, ${address.country}');
      try {
        final addressParts = [
          address.address,
          address.city,
          address.department,
          address.country
        ];
        addressParts.removeWhere((part) => part == null || part.isEmpty);
        final addressString = addressParts.join(', ');
        print('addressString: $addressString');
        if (addressString.isEmpty) {
          if (mounted) {
            setState(() {
              _locations[i] = null;
            });
          }
          continue;
        }

        final locations = await locationFromAddress(addressString);
        print('locations: ${locations}');
        if (mounted) {
          setState(() => 
            locations.isNotEmpty ? _locations[i] = locations.first
            : _locations[i] = null
          );
        }
      } catch (e) {
        if (mounted) {
          setState(() => _locations[i] = null);
        }
      }
    }
  }

  Future<void> _launchMapUrl(Location location) async {
    final Uri url = Uri.parse(
        'https://www.google.com/maps/place/${location.latitude},${location.longitude}');
    if (!await launchUrl(url)) {
      if (mounted) {
        showErrorMessage(context, AppLocalizations.of(context)!.couldNotLaunchUrl);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.userDetailsScreenTitle)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "${AppLocalizations.of(context)!.name}: ",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                  ),
                  TextSpan(
                    text: ' ${widget.user.name} ${widget.user.lastName}',
                    style: const TextStyle(fontSize: 16)
                  )
                ]
              )
            ),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "${AppLocalizations.of(context)!.birthDate}: ",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                  ),
                  TextSpan(
                    text: ' ${widget.user.birthDate}',
                    style: const TextStyle(fontSize: 16)
                  )
                ]
              )
            ),
            const SizedBox(height: 20),
            Text('${AppLocalizations.of(context)!.addresses}:',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
            ),
            Expanded(
              child: ListView.builder(
                itemCount: widget.user.addresses?.length ?? 0,
                itemBuilder: (context, index) {
                  final address = widget.user.addresses![index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            leading: const Icon(Icons.location_on),
                            subtitle: Text(
                              '${AppLocalizations.of(context)!.country}: ${address.country}\n${AppLocalizations.of(context)!.state}: ${address.department}\n${AppLocalizations.of(context)!.city}: ${address.city}'
                            ),
                            title: Text(
                              '${AppLocalizations.of(context)!.address}: ${address.address ?? ''}'
                            )
                          ),
                          const SizedBox(height: 10),
                          if (_locations[index] != null)
                            Center(
                              child: ElevatedButton(
                                onPressed: () => _launchMapUrl(_locations[index]!),
                                child: Text(AppLocalizations.of(context)!.openMap),
                              )
                            )
                        ]
                      )
                    )
                  );
                }
              )
            )
          ]
        )
      )
    );
  }
}
