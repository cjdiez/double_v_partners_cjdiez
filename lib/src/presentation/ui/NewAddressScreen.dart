
import 'package:country_state_city_pro/country_state_city_pro.dart';
import 'package:double_v_partners_cjdiez/src/data/models/Address.dart';
import 'package:double_v_partners_cjdiez/src/utils/UiUtils.dart';
import 'package:flutter/material.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class NewAddressScreen extends StatefulWidget {
  const NewAddressScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _NewAddressScreenState createState() => _NewAddressScreenState();
}

class _NewAddressScreenState extends State<NewAddressScreen> {

  String? mainDocFile, arlFile, legalFile, mainDocFileBas64, arlFileB64, legalFileB64;
  double inputHeight = 70, maxPdfSize = 5.0;
  late TextEditingController addressController, countryController, stateController, cityController;

  @override
  void initState() {
    super.initState();
    addressController = TextEditingController();
    countryController = TextEditingController();
    stateController = TextEditingController();
    cityController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    final Function onClick = ModalRoute.of(context)!.settings.arguments as Function;
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.addAddress),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: inputHeight,
              child: TextFormField(
                controller: addressController,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(border: const OutlineInputBorder(), 
                labelText: AppLocalizations.of(context)!.address),
                maxLength: 40,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    //return AppLocalizations.of(context)!.enterValidDescription;
                  }
                  return null;
                }
              )
            ),
            const Text(""),

            CountryStateCityPicker(
              country: countryController,
              state: stateController,
              city: cityController,
              dialogColor: Colors.grey.shade200,
              textFieldDecoration: InputDecoration(border: const OutlineInputBorder()),
            ),
            const Text(""),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
              child: Text(AppLocalizations.of(context)!.add, style: const TextStyle(color: Colors.white),),
              onPressed: () {
                if (addressController.text.isNotEmpty && countryController.text.isNotEmpty && stateController.text.isNotEmpty && cityController.text.isNotEmpty) {
                  Navigator.pop(context);
                  var addressInfo = Address.fromJson(
                    { 
                      Address.getAddressParam():      addressController.text,
                      Address.getCountryParam():      countryController.text,
                      Address.getDepartmentParam():   stateController.text,
                      Address.getCityParam():         cityController.text
                    }
                  );
                  onClick.call(addressInfo);
                  addressController.text = "";
                  countryController.text = "";
                  stateController.text = "";
                  cityController.text = "";
                } else {
                  showErrorMessage(context, AppLocalizations.of(context)!.typeAddressAndChooseCity);
                }
              }
            ),
            const Text("")
          ]
        )
      )
    );
  }
}