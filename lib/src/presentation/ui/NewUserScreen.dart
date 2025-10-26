import 'package:double_v_partners_cjdiez/src/app.dart';
import 'package:double_v_partners_cjdiez/src/data/models/Address.dart';
import 'package:double_v_partners_cjdiez/src/data/models/User.dart';
import 'package:double_v_partners_cjdiez/src/presentation/viewmodels/UserViewModel.dart';
import 'package:double_v_partners_cjdiez/src/utils/UiUtils.dart';
import 'package:double_v_partners_cjdiez/src/utils/StringUtils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';


/// Displays detailed information about a SampleItem.
class NewUserScreen extends StatefulWidget {

  const NewUserScreen({super.key});

  @override
  State<NewUserScreen> createState() => _NewUserScreenState();
}

enum AddressAddSteps { name, address }

class _NewUserScreenState extends State<NewUserScreen> {

  int currentStep = AddressAddSteps.name.index;
  int totalSteps = AddressAddSteps.values.length;
  final StepperType _stepperType = StepperType.vertical;
  bool isProcessing = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? _selectedBirthDate;

  final TextEditingController birthDateController = TextEditingController(), addressController = TextEditingController(), lastNameController = TextEditingController(), nameController = TextEditingController();

  List<Address> addressList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.addUserScreenTitle),
      ),
      body: Column(
        children: [
          Form(
            key: _formKey,
            child: Expanded(
              child: Stepper(
                type: _stepperType,
                physics: const ScrollPhysics(),
                currentStep: currentStep,
                onStepTapped: (step) => _tapped(step),
                onStepContinue: currentStep < totalSteps - 1 ? _continued : null,
                onStepCancel: currentStep != 0 ? _cancel : null,
                controlsBuilder: (context, ControlsDetails details) {
                  return Column(
                    children: [
                      const Text(""),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          currentStep > 0 ?
                            ElevatedButton(
                              onPressed: details.onStepCancel,
                              child: Text(AppLocalizations.of(context)!.previous)
                            ) 
                          : Container(),
                          currentStep < totalSteps - 1 ?
                            ElevatedButton(
                              onPressed: details.onStepContinue,
                              child: Text(AppLocalizations.of(context)!.next)
                            )
                          : Container()
                        ]
                      )
                    ]
                  );
                },
                
                steps: [
                  // step 1
                  Step(
                    isActive: currentStep >= AddressAddSteps.address.index,
                    title: Text(AppLocalizations.of(context)!.nameBirthDate),
                    content: Column(
                      children: [
                        getTextFormField(
                          AppLocalizations.of(context)!.name,
                          "",
                          nameController, false,
                          null, null, 1
                        ),
                        getTextFormField(
                          AppLocalizations.of(context)!.lastName,
                          "",
                          lastNameController, false,
                          null, null, 1
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: birthDateController,
                                decoration: InputDecoration( 
                                  icon: const Text("🗓️", style: TextStyle(fontSize: 14)),
                                  labelText: AppLocalizations.of(context)!.birthDate
                                ),
                                readOnly: true,  // when true user cannot edit text 
                                onTap: () {
                                  customShowDatePicker(
                                    context, _selectedBirthDate, true, false,
                                    (pickedDate) {
                                      setState(() => _selectedBirthDate = pickedDate);
                                      setState(() => birthDateController.text = pickedDate.toString().toDateFormat());
                                    }
                                  );
                                }
                              )
                            )
                          ]
                        ),
                        Container(height: 10)
                      ]
                    )
                  ),

                  // step 2
                  Step(
                    isActive: currentStep >= AddressAddSteps.address.index,
                    title: Text(AppLocalizations.of(context)!.addresses),
                    state: currentStep >= AddressAddSteps.address.index ? StepState.complete : StepState.disabled,
                    content: Column(
                      children: [
                        ElevatedButton(
                          child: Text(AppLocalizations.of(context)!.addAddress),
                          onPressed: () {
                            Navigator.pushNamed(context, MyApp.newAddressRoute,
                                arguments: (data) =>
                                    setState(() => addressList.add(data)));
                          }
                        ),

                        const Text(""),

                        ...addressList.map((address) =>
                          ListTile(
                            title: Text(address.address!),
                            dense: false,
                            leading: const Icon(Icons.location_on),
                            subtitle: Text("${address.country}\n${address.department}\n${address.city}"),
                            trailing: IconButton(
                              onPressed: () => setState(() => addressList.remove(address)),
                              icon: const Icon(Icons.delete)
                            )
                          )                          
                        ),
                        const Text("")
                      ]
                    )
                  ),
                ]
              )
            )
          )
        ]
      ),
      
      floatingActionButton: FloatingActionButton(
        onPressed: !isProcessing ? _saveData : null,
        backgroundColor: isProcessing ? Colors.blueGrey : null,
        child: Text(isProcessing ? "⏳" : "💾", style: const TextStyle(fontSize: 20))
      )
    );
  }

  void _tapped(int step){
    setState(() => currentStep = step);
  }

  void _continued() {
    currentStep < totalSteps - 1 ? _tapped(currentStep + 1) : null;
  }

  void _cancel() {
    currentStep != 0 ? _tapped(currentStep - 1) : null;
  }

  void _saveData() async {
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    setState(() => isProcessing = true);
    
    var user = User(
      name: nameController.text,
      lastName: lastNameController.text,
      birthDate: _selectedBirthDate,
      addresses: addressList
    );

    try {
      await Provider.of<UserViewModel>(context, listen: false).saveUser(user);
      if (!mounted) return;
      showSuccessMessage(context, AppLocalizations.of(context)!.userSavedSuccessfully);
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      showSuccessMessage(context, AppLocalizations.of(context)!.errorSavingUser);
    } finally {
      if (mounted) {
        setState(() => isProcessing = false);
      }
    }
  }
}