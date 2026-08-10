import 'package:flutter/material.dart';

class CustomElevated extends StatefulWidget {
  final Widget? child;
  final Color? foregroundColor;
  final Color? backgroundColor;
  final Function()? onPressed;
  final BorderSide? side;
  final String? text;
  final double? borderRadius;
  final double? height;
  final double? width;
  final EdgeInsetsGeometry? padding;

  const CustomElevated({
    super.key,
    this.child,
    required this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.side,
    this.text,
    this.borderRadius,
    this.height,
    this.width,
    this.padding,
  });

  @override
  State<CustomElevated> createState() => _CustomElevatedState();
}

class _CustomElevatedState extends State<CustomElevated> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: SizedBox(
        height: widget.height ?? 55,
        width: widget.width ?? MediaQuery.of(context).size.width,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: widget.padding,
            side: widget.side ?? BorderSide(color: Colors.blue),
            shadowColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
            ),
            backgroundColor: widget.backgroundColor ?? Colors.amber,
            foregroundColor: widget.foregroundColor ?? Colors.red,
          ),
          onPressed: widget.onPressed,
          child: widget.child ?? Text(widget.text ?? ''),
        ),
      ),
    );
  }
}
