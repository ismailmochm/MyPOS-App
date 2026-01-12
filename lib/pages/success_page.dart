import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mypos/app/app_routing.dart';
import 'package:mypos/app/app_size.dart';
import 'package:mypos/helpers/extension_helper.dart';

class SuccessPage extends StatefulWidget {
  const SuccessPage({super.key});

  @override
  State<SuccessPage> createState() => _SuccessPageState();
}

class _SuccessPageState extends State<SuccessPage> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        context.pushAndRemoveUntil(AppRouting.home);
      },
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSize.size30.h,
            children: [
              Text(
                'Transaction Successful!',
                style: context.textSemiBold.copyWith(
                  fontSize: AppSize.textSize19,
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  context.pushAndRemoveUntil(AppRouting.home);
                },
                child: Text(
                  'Back to Home',
                  style: context.textRegular.copyWith(
                    fontSize: AppSize.textSize16,
                    color: Colors.white,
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
