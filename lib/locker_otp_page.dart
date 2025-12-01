import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LockerOtpPage extends StatefulWidget {
  const LockerOtpPage({super.key});

  @override
  State<LockerOtpPage> createState() => _LockerOtpPageState();
}

class _LockerOtpPageState extends State<LockerOtpPage> {
  final TextEditingController _otp1 = TextEditingController();
  final TextEditingController _otp2 = TextEditingController();
  final TextEditingController _otp3 = TextEditingController();
  final TextEditingController _otp4 = TextEditingController();

  final FocusNode _fn1 = FocusNode();
  final FocusNode _fn2 = FocusNode();
  final FocusNode _fn3 = FocusNode();
  final FocusNode _fn4 = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Hi, Ram",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Welcome",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),

                  CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.blue,
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                ],
              ),
              const Text(
                "Enter the 4-digit OTP",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  otpBox(_otp1, _fn1, _fn2),
                  otpBox(_otp2, _fn2, _fn3),
                  otpBox(_otp3, _fn3, _fn4),
                  otpBox(_otp4, _fn4, null),
                ],
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    String otp =
                        _otp1.text + _otp2.text + _otp3.text + _otp4.text;
                    print("OTP Entered: $otp");
                    Navigator.pushNamed(context, '/thankyou');
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Text("Verify OTP", style: TextStyle(fontSize: 18)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget otpBox(
    TextEditingController controller,
    FocusNode current,
    FocusNode? next,
  ) {
    return SizedBox(
      height: 60,
      width: 55,
      child: TextField(
        controller: controller,
        focusNode: current,
        autofocus: true,
        maxLength: 1,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: "",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),

        onChanged: (value) {
          if (value.length == 1 && next != null) {
            FocusScope.of(context).requestFocus(next);
          }

          if (value.isEmpty && current != _fn1) {
            FocusScope.of(context).previousFocus();
          }
        },
      ),
    );
  }
}
