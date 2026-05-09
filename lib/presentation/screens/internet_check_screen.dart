import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shose_store/presentation/widgets/custom_elevated_button.dart';

class InternetCheckScreen extends StatefulWidget {
  const InternetCheckScreen({super.key});

  @override
  State<InternetCheckScreen> createState() => _InternetCheckScreenState();
}

class _InternetCheckScreenState extends State<InternetCheckScreen> {
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Center(
          child: Column(
            spacing: 24,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("No Internet Connection", style: TextStyle(fontSize: 24.sp)),

              CustomElevatedButton(
                onPressed: () async {
                  setState(() => _loading = true);
                  await Future.delayed(const Duration(seconds: 1));
                  setState(() => _loading = false);
                },
                isLoading: _loading,
                buttonName: "Retry",
                width: 120.w,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
