import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'otp_screen.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController phoneController = TextEditingController();
  final FocusNode focusNode = FocusNode();

  bool isButtonEnabled = false;

  void validatePhone(String value) {
    setState(() {
      isButtonEnabled = value.length == 10;
    });
  }

  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(

        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [Colors.black, Colors.deepPurple]
                : [const Color(0xffE9E4F7), const Color(0xffD3CCE3)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            child: Container(
              width: 400,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[900] : Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 25,
                    color: Colors.black.withOpacity(.15),
                    offset: const Offset(0, 10),
                  )
                ],
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  const Text(
                    "BuddyTalk 💬",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  const Text("Login with mobile number"),

                  const SizedBox(height: 30),

                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: focusNode.hasFocus
                          ? [
                              BoxShadow(
                                color: Colors.deepPurple.withOpacity(.4),
                                blurRadius: 15,
                              )
                            ]
                          : [],
                    ),

                    child: TextField(
                      controller: phoneController,
                      focusNode: focusNode,
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                      onChanged: validatePhone,

                      decoration: InputDecoration(
                        counterText: "",
                        filled: true,
                        fillColor:
                            isDark ? Colors.black : const Color(0xffF3F3F3),

                        prefixIcon: CountryCodePicker(
                          onChanged: (code) {},
                          initialSelection: 'IN',
                          favorite: const ['+91', 'IN'],
                        ),

                        hintText: "Enter mobile number",

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: isButtonEnabled
                          ? () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const OTPScreen(),
                                ),
                              );
                            }
                          : null,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),

                      child: const Text(
                        "Send OTP",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
