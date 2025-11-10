import 'package:flutter/material.dart';

class CircleCheckbox extends StatefulWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final Color activeColor;
  final Color inactiveColor;
  final Color checkColor;

  const CircleCheckbox({
    Key? key,
    required this.value,
    required this.onChanged,
    this.activeColor = Colors.blue,
    this.inactiveColor = Colors.grey,
    this.checkColor = Colors.white,
  }) : super(key: key);

  @override
  _CircleCheckboxState createState() => _CircleCheckboxState();
}

class _CircleCheckboxState extends State<CircleCheckbox> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onChanged(!widget.value);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width: 24.0,
        height: 24.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.value ? widget.activeColor : widget.inactiveColor,
          border: Border.all(
            color: widget.value ? widget.activeColor : widget.inactiveColor,
            width: 2.0,
          ),
        ),
        child: widget.value
            ? Icon(
                Icons.check,
                size: 16.0,
                color: widget.checkColor,
              )
            : null,
      ),
    );
  }
}
