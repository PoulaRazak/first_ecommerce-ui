import 'package:flutter/material.dart';
import 'package:testfluter/core/resources/app_colors.dart';
class Switcher extends StatefulWidget {
  const Switcher({
    super.key,
  });

  @override
  State<Switcher> createState() => _SwitcherState();
}

class _SwitcherState extends State<Switcher> {
  bool light=true;

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 0.9,
      child: Switch(
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        value: light,
          activeColor: AppColor.myColor,
          onChanged:(value) {
            setState(() {
              light=value;
            });
          },
      ),
    );
  }
}