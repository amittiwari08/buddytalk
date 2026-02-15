import 'package:flutter/material.dart';
import 'user_info_screen.dart';

class OTPScreen extends StatefulWidget {
  const OTPScreen({super.key});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {

  final int otpLength = 6;
  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;
  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();

    controllers =
        List.generate(otpLength, (_) => TextEditingController());

    focusNodes =
        List.generate(otpLength, (_) => FocusNode());

    Future.delayed(const Duration(milliseconds: 300), () {
      focusNodes[0].requestFocus();
    });
  }

  void validateOTP() {
    String otp = controllers.map((e) => e.text).join();
    setState(() => isButtonEnabled = otp.length == otpLength);
  }

  @override
  Widget build(BuildContext context) {

    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: const Text("Verify OTP")),

      body: Center(
        child: Container(
          width: width > 500 ? 400 : double.infinity,
          padding: const EdgeInsets.all(25),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Text("Enter OTP 🔐",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:
                    List.generate(otpLength, (index) => otpBox(index)),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: isButtonEnabled
                      ? () {
                          /// ✅ DEV MODE → SKIP VERIFICATION
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const UserInfoScreen(),
                            ),
                          );
                        }
                      : null,
                  child: const Text("Verify OTP"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget otpBox(int index) {
    return SizedBox(
      width: 45,
      child: TextField(
        controller: controllers[index],
        focusNode: focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,

        onChanged: (value) {

          if (value.isNotEmpty && index < otpLength - 1) {
            focusNodes[index + 1].requestFocus();
          }

          if (value.isEmpty && index > 0) {
            focusNodes[index - 1].requestFocus();
          }

          validateOTP();
        },

        decoration: const InputDecoration(
          counterText: "",
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}
