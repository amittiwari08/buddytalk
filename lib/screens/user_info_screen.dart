import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:intl/intl.dart';
import 'home_screen.dart';

class UserInfoScreen extends StatefulWidget {
  const UserInfoScreen({super.key});

  @override
  State<UserInfoScreen> createState() => _UserInfoScreenState();
}

class _UserInfoScreenState extends State<UserInfoScreen> {

  File? image;
  final picker = ImagePicker();

  final nameController = TextEditingController();

  String? gender;
  DateTime? dob;
  int? age;
  String country = "Detecting...";

  @override
  void initState() {
    super.initState();
    detectCountry();
  }

  /// 📸 PICK IMAGE
  Future pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        image = File(picked.path);
      });
    }
  }

  /// 🌍 DETECT COUNTRY
  Future detectCountry() async {

    LocationPermission permission = await Geolocator.requestPermission();

    Position position = await Geolocator.getCurrentPosition();

    List<Placemark> placemarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);

    setState(() {
      country = placemarks.first.country ?? "";
    });
  }

  /// 🎂 DOB
  pickDOB() async {

    DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      initialDate: DateTime(2005),
    );

    if (picked != null) {
      setState(() {
        dob = picked;
        age = calculateAge(picked);
      });
    }
  }

  int calculateAge(DateTime dob) {
    final today = DateTime.now();
    int years = today.year - dob.year;

    if (today.month < dob.month ||
        (today.month == dob.month && today.day < dob.day)) {
      years--;
    }
    return years;
  }

  /// 👤 AUTO AVATAR
  Widget buildAvatar() {

    if (image != null) {
      return CircleAvatar(radius: 50, backgroundImage: FileImage(image!));
    }

    if (gender == "Male") {
      return const CircleAvatar(
        radius: 50,
        backgroundImage: AssetImage("assets/male.png"),
      );
    }

    if (gender == "Female") {
      return const CircleAvatar(
        radius: 50,
        backgroundImage: AssetImage("assets/female.png"),
      );
    }

    return const CircleAvatar(
      radius: 50,
      child: Icon(Icons.person, size: 50),
    );
  }

  @override
  Widget build(BuildContext context) {

    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile Info")),

      body: Center(
        child: Container(
          width: width > 500 ? 400 : double.infinity,
          padding: const EdgeInsets.all(25),

          child: SingleChildScrollView(
            child: Column(
              children: [

                GestureDetector(
                  onTap: pickImage,
                  child: buildAvatar(),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: nameController,
                  decoration: input("Full Name"),
                ),

                const SizedBox(height: 20),

                DropdownButtonFormField(
                  value: gender,
                  items: ["Male", "Female", "Other"]
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          ))
                      .toList(),
                  onChanged: (val) => setState(() => gender = val),
                  decoration: input("Gender"),
                ),

                const SizedBox(height: 20),

                GestureDetector(
                  onTap: pickDOB,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    decoration: box(),
                    child: Text(
                      dob == null
                          ? "Select DOB"
                          : DateFormat('dd MMM yyyy').format(dob!),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                if (age != null)
                  Text("Age: $age years"),

                const SizedBox(height: 10),

                Row(
                  children: [
                    const Icon(Icons.location_on),
                    Text(country),
                  ],
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HomeScreen(),
                        ),
                      );
                    },
                    child: const Text("Continue"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration input(String text) => InputDecoration(
        labelText: text,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      );

  BoxDecoration box() => BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(15),
      );
}
