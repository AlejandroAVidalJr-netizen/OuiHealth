import 'package:flutter/material.dart';

final List<String> sex = ['Male', 'Female', 'Prefer not to say'];
final List<String> bloodType = [
  'A+',
  'A-',
  'B+',
  'B-',
  'AB+',
  'AB-',
  'O+',
  'O-',
];
final Set<String> conditionOptions = {
  "Hypertension",
  "Diabetes",
  "Asthma",
  "Heart Disease",
  "Kidney Disease",
  "Allergies",
  "Previous Surgery",
  "None",
};
final Map<String, bool> conditions = {
  'Hypertension': false,
  'Diabetes': false,
  'Asthma': false,
  'Heart Disease': false,
  'Kidney Disease': false,
  'Allergies': false,
  'Previous Surgery': false,
  'None': false,
};

// Shared colors so both screens stay visually consistent
const Color kBlue = Color.fromARGB(255, 74, 144, 226);
const Color kGreen = Color.fromARGB(255, 76, 175, 125);
const Color kRed = Color.fromARGB(255, 232, 97, 91);
const Color kDarkText = Color.fromARGB(255, 44, 51, 51);
const Color kGrayText = Color.fromARGB(255, 107, 123, 123);
const Color kBackground = Color.fromARGB(255, 247, 250, 250);

void main() {
  runApp(const HomePage());
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        inputDecorationTheme: InputDecorationTheme(
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.grey, width: 1.5),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: kBlue, width: 2),
          ),
        ),
      ),
      home: PatientFormScreen(),
    );
  }
}

PreferredSizeWidget buildAppBar() {
  return AppBar(
    backgroundColor: kBlue,
    title: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.health_and_safety_outlined, color: kRed, size: 50),
        Text('OuiHealth', style: TextStyle(color: kRed, fontSize: 35)),
      ],
    ),
  );
}

//patient form
class PatientFormScreen extends StatefulWidget {
  const PatientFormScreen({super.key});

  @override
  State<PatientFormScreen> createState() => _PatientFormScreenState();
}

class _PatientFormScreenState extends State<PatientFormScreen> {
  bool? isChecked = false;
  String currentOption = sex[0];
  String? selectedBloodType;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();

  final TextEditingController _otherConditions = TextEditingController();
  final TextEditingController _currentMedications = TextEditingController();
  final TextEditingController _knownAllergies = TextEditingController();

  void _validateAndSubmit() {
    // Validate Name
    if (_nameController.text.isEmpty) {
      _showAlertDialog('Please enter the patient\'s name.');
      return;
    }

    // Validate Age
    if (_ageController.text.isEmpty) {
      _showAlertDialog('Please enter the patient\'s age.');
      return;
    }

    // Validate Gender
    if (currentOption.isEmpty) {
      _showAlertDialog('Please select the patient\'s gender.');
      return;
    }

    // Validate Blood Type
    if (selectedBloodType == null || selectedBloodType!.isEmpty) {
      _showAlertDialog('Please select the patient\'s blood type.');
      return;
    }

    // All validations passed - show success message
    final snackBar = SnackBar(
      backgroundColor: kGreen,
      behavior: SnackBarBehavior.floating,
      duration: Duration(seconds: 2),
      content: const Text('Data Submitted Successfully!'),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);

    // Navigate to the summary screen, passing along a snapshot of the data
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PatientSummaryScreen(
          name: _nameController.text,
          age: _ageController.text,
          address: _addressController.text,
          contact: _contactController.text,
          gender: currentOption,
          bloodType: selectedBloodType!,
          conditions: Map<String, bool>.from(conditions),
          otherConditions: _otherConditions.text,
          currentMedications: _currentMedications.text,
          knownAllergies: _knownAllergies.text,
        ),
      ),
    );
  }

  void _showAlertDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: kRed,
          title: Text('Error', style: TextStyle(color: Colors.white)),
          content: Text(message, style: TextStyle(color: Colors.white)),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: buildAppBar(),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            children: [
              Center(
                child: Text(
                  'Patient Health Information',
                  style: TextStyle(color: kDarkText, fontSize: 25),
                ),
              ),
              TextField(
                controller: _nameController,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  labelText: 'Enter Full Name',
                  labelStyle: TextStyle(color: kGrayText),
                ),
              ),
              TextField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Enter Age',
                  labelStyle: TextStyle(color: kGrayText),
                ),
              ),
              TextField(
                controller: _addressController,
                keyboardType: TextInputType.streetAddress,
                decoration: InputDecoration(
                  labelText: 'Enter Home Address',
                  labelStyle: TextStyle(color: kGrayText),
                ),
              ),
              TextField(
                controller: _contactController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Enter Contact Number',
                  labelStyle: TextStyle(color: kGrayText),
                ),
              ),

              Padding(
                padding: EdgeInsets.only(top: 20),
                child: Column(
                  children: [
                    Text(
                      'Gender',
                      style: TextStyle(fontSize: 20, color: kDarkText),
                    ),
                    Column(
                      children: [
                        ListTile(
                          title: Text(
                            'Male',
                            style: TextStyle(color: kGrayText),
                          ),
                          leading: Radio<String>(
                            activeColor: Color.fromARGB(255, 76, 175, 125),
                            value: sex[0],
                            groupValue: currentOption,
                            onChanged: (value) {
                              setState(() {
                                currentOption = value!;
                              });
                            },
                          ),
                        ),
                        ListTile(
                          title: Text(
                            'Female',
                            style: TextStyle(color: kGrayText),
                          ),
                          leading: Radio<String>(
                            activeColor: Color.fromARGB(255, 76, 175, 125),
                            value: sex[1],
                            groupValue: currentOption,
                            onChanged: (value) {
                              setState(() {
                                currentOption = value!;
                              });
                            },
                          ),
                        ),
                        ListTile(
                          title: Text(
                            'Prefer not to say',
                            style: TextStyle(color: kGrayText),
                          ),
                          leading: Radio<String>(
                            activeColor: Color.fromARGB(255, 76, 175, 125),
                            value: sex[2],
                            groupValue: currentOption,
                            onChanged: (value) {
                              setState(() {
                                currentOption = value!;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.only(top: 20),
                child: Column(
                  children: [
                    Text(
                      'Blood Type',
                      style: TextStyle(fontSize: 20, color: kDarkText),
                    ),
                    DropdownMenu<String>(
                      label: Text('Select Blood Type'),
                      initialSelection: selectedBloodType,
                      onSelected: (value) {
                        setState(() {
                          selectedBloodType = value;
                        });
                      },
                      dropdownMenuEntries: [
                        DropdownMenuEntry(value: bloodType[0], label: 'A+'),
                        DropdownMenuEntry(value: bloodType[1], label: 'A-'),
                        DropdownMenuEntry(value: bloodType[2], label: 'B+'),
                        DropdownMenuEntry(value: bloodType[3], label: 'B-'),
                        DropdownMenuEntry(value: bloodType[4], label: 'AB+'),
                        DropdownMenuEntry(value: bloodType[5], label: 'AB-'),
                        DropdownMenuEntry(value: bloodType[6], label: 'O+'),
                        DropdownMenuEntry(value: bloodType[7], label: 'O-'),
                      ],
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.only(top: 20),
                child: Column(
                  children: [
                    Text(
                      'Medical History',
                      style: TextStyle(fontSize: 20, color: kDarkText),
                    ),
                    ...conditionOptions.map((option) {
                      return CheckboxListTile(
                        activeColor: Color.fromARGB(255, 76, 175, 125),
                        title: Text(option),
                        value: conditions[option],
                        onChanged: (bool? newValue) {
                          setState(() {
                            conditions[option] = newValue ?? false;
                          });
                        },
                      );
                    }),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.only(top: 20),
                child: Column(
                  children: [
                    Center(
                      child: Text(
                        'Other Medical Condition:',
                        style: TextStyle(color: kDarkText, fontSize: 20),
                      ),
                    ),
                    TextField(
                      controller: _otherConditions,
                      keyboardType: TextInputType.text,
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.only(top: 20),
                child: Column(
                  children: [
                    Center(
                      child: Text(
                        'Current Medications:',
                        style: TextStyle(color: kDarkText, fontSize: 20),
                      ),
                    ),
                    TextField(
                      controller: _currentMedications,
                      keyboardType: TextInputType.text,
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.only(top: 20),
                child: Column(
                  children: [
                    Center(
                      child: Text(
                        'Known Allergies:',
                        style: TextStyle(color: kDarkText, fontSize: 20),
                      ),
                    ),
                    TextField(
                      controller: _knownAllergies,
                      keyboardType: TextInputType.text,
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.only(top: 20, bottom: 10),
                child: Column(
                  children: [
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: kRed),
                        onPressed: _validateAndSubmit,
                        child: Text(
                          'Submit',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _addressController.dispose();
    _contactController.dispose();
    _otherConditions.dispose();
    _currentMedications.dispose();
    _knownAllergies.dispose();
    super.dispose();
  }
}

//summary screen
class PatientSummaryScreen extends StatefulWidget {
  final String name;
  final String age;
  final String address;
  final String contact;
  final String gender;
  final String bloodType;
  final Map<String, bool> conditions;
  final String otherConditions;
  final String currentMedications;
  final String knownAllergies;

  const PatientSummaryScreen({
    super.key,
    required this.name,
    required this.age,
    required this.address,
    required this.contact,
    required this.gender,
    required this.bloodType,
    required this.conditions,
    required this.otherConditions,
    required this.currentMedications,
    required this.knownAllergies,
  });

  @override
  State<PatientSummaryScreen> createState() => _PatientSummaryScreenState();
}

class _PatientSummaryScreenState extends State<PatientSummaryScreen> {
  Widget _sectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(top: 20, bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: kDarkText,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 6),
            child: Divider(color: kBlue, thickness: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: kGrayText, fontSize: 14)),
          Padding(
            padding: EdgeInsets.only(top: 2),
            child: Text(
              value.isEmpty ? 'None' : value,
              style: TextStyle(color: kDarkText, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: buildAppBar(),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            children: [ 
              Center(
                child: 
                Text(
                  'Patient Information Summary',
                  style: TextStyle(color: kDarkText, fontSize: 25),
                ),
              ),
               Center(child: 
               Icon(Icons.person,
              size: 75,)),

              _sectionHeader('PATIENT INFORMATION'),
              _infoRow('Patient Name', widget.name),
              _infoRow('Age', widget.age),
              _infoRow('Address', widget.address),
              _infoRow('Contact Number', widget.contact),
              _infoRow('Gender', widget.gender),
              _infoRow('Blood Type', widget.bloodType),

              _sectionHeader('MEDICAL HISTORY'),
              ...conditionOptions.map((option) {
                final hasCondition = widget.conditions[option] ?? false;
                return _infoRow(option, hasCondition ? 'Yes' : 'No');
              }),

              _sectionHeader('ADDITIONAL DETAILS'),
              _infoRow('Other Medical Condition', widget.otherConditions),
              _infoRow('Current Medications', widget.currentMedications),
              _infoRow('Known Allergies', widget.knownAllergies),

              Padding(
                padding: EdgeInsets.only(top: 24, bottom: 10),
                child: Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: kGreen),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Back to Form',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
