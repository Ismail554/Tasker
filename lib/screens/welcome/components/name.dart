import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo/constants/colors.dart';
import 'package:todo/controllers/main-controller.dart';

class WelcomeName extends StatefulWidget {
  final bool isDark;
  WelcomeName({required this.isDark});
  @override
  _WelcomeNameState createState() => _WelcomeNameState();
}

class _WelcomeNameState extends State<WelcomeName> {
  late bool isDark;
  late Duration _animationSpeed;
  late double _opacity;

  @override
  void initState() {
    super.initState();
    isDark = widget.isDark;
    _opacity = 0.0;
    _animationSpeed = Duration(milliseconds: 666);

    animationController();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _opacity,
      duration: _animationSpeed,
      child: Container(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 10,
        ),
        width: MediaQuery.of(context).size.width - 80,
        height: 80,
        decoration: BoxDecoration(
          color: (isDark
              ? kBackgroundColor
              : kSecondaryColor)
              .withOpacity(0.75),
          borderRadius: BorderRadius.circular(17.5),
          boxShadow: [
            BoxShadow(
              color: (isDark
                  ? kBackgroundColor
                  : kSecondaryColor)
                  .withOpacity(0.4),
              blurRadius: 10,
              spreadRadius: 5,
            ),
          ],
        ),
        child: TextField(
            textAlign: TextAlign.center,
            maxLength: 25,
            style: GoogleFonts.ubuntu(
              color: isDark ? kDarkBackgroundColor : Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w700,
              decorationColor: isDark ? kDarkBackgroundColor : Colors.white,
            ),
            cursorColor: isDark ? kDarkBackgroundColor : Colors.white,
            cursorHeight: 35,
            decoration: InputDecoration(
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              counterText: '',
              hintStyle: GoogleFonts.ubuntu(
                  color: (isDark
                      ? kDarkBackgroundColor
                      : Colors.white)
                      .withOpacity(0.75),
                  fontSize: 21.0),
              hintText: "Your nickname...",
            ),
            onChanged: (value) {
              Get.find<MainController>().updateMainStete(newUserName: value);
            },
            onTap: () {}),
      ),
    );
  }

  animationController() async {
    await Future.delayed(Duration(milliseconds: 2500));
    if (mounted) {
      setState(() {
        _opacity = 1.0;
      });
    }
  }
}
