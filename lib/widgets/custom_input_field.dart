import 'package:flutter/material.dart';

class CustomInputField extends StatelessWidget {
  final String? label;
  final String? hint;
  final IconData? prefixIcon;
  final Widget? prefixWidget;
  final Widget? trailing;
  final int maxLines;
  final double height;
  final TextEditingController? controller;
  final bool readOnly;
  final VoidCallback? onTap;

  const CustomInputField({
    super.key,
    this.label,
    this.hint,
    this.prefixIcon,
    this.prefixWidget,
    this.trailing,
    this.maxLines = 1,
    this.height = 48.0,
    this.controller,
    this.readOnly = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14.0,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8.0),
        ],
        Container(
          constraints: BoxConstraints(
            minHeight: height,
            maxHeight: maxLines > 1 ? double.infinity : height,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 0.0),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(10.0),
            border: Border.all(
              color: Colors.white.withOpacity(0.15),
              width: 1.0,
            ),
          ),
          alignment: maxLines > 1 ? Alignment.topLeft : Alignment.centerLeft,
          child: Row(
            crossAxisAlignment: maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
            children: [
              if (prefixIcon != null) ...[
                Padding(
                  padding: EdgeInsets.only(top: maxLines > 1 ? 12.0 : 0.0),
                  child: Icon(prefixIcon, color: Colors.white54, size: 20.0),
                ),
                const SizedBox(width: 12.0),
              ],
              if (prefixWidget != null) ...[
                Padding(
                  padding: EdgeInsets.only(top: maxLines > 1 ? 12.0 : 0.0),
                  child: prefixWidget!,
                ),
                const SizedBox(width: 12.0),
              ],
              Expanded(
                child: TextField(
                  controller: controller,
                  maxLines: maxLines,
                  readOnly: readOnly,
                  onTap: onTap,
                  style: const TextStyle(color: Colors.white, fontSize: 14.0),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: hint,
                    hintStyle: const TextStyle(color: Colors.white54, fontSize: 14.0),
                    contentPadding: maxLines > 1 
                        ? const EdgeInsets.symmetric(vertical: 12.0) 
                        : const EdgeInsets.symmetric(vertical: 14.0),
                    isDense: true,
                  ),
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 12.0),
                trailing!,
              ],
            ],
          ),
        ),
      ],
    );
  }
}
