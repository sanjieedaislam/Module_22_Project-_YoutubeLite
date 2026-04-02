// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter_application_10/core/constants/app_colors.dart';

class FullScreenLoadingOverlay extends StatelessWidget {
  const FullScreenLoadingOverlay({super.key, required this.isLoading, required this.child, this.LoadingWidget});

  final bool isLoading;
  final Widget child;
  final Widget? LoadingWidget;

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      child,
      if (isLoading)
      Container(
        height: .infinity,
        width: .infinity,
        color:AppColors.surfaceDark,
        child:Center(child:LoadingWidget ?? CircularProgressIndicator())
      )
    ]);
  }
}