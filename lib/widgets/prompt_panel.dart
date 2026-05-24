import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/calendar_provider.dart';
import '../../core/theme/app_theme.dart';
import 'glass_container.dart';

class PromptPanel extends StatefulWidget {
  const PromptPanel({super.key});

  @override
  State<PromptPanel> createState() => _PromptPanelState();
}

class _PromptPanelState extends State<PromptPanel> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        _focusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CalendarProvider>();
    
    if (provider.mode == CalendarMode.promptSubmitted || 
        provider.mode == CalendarMode.processing) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: GlassContainer(
          borderRadius: 24.0,
          color: const Color(0xFF0F172A).withOpacity(0.8), // Dark blue gradient base
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome, color: AppTheme.cyanGlow),
                const SizedBox(width: 12.0),
                Expanded(
                  child: Text(
                    provider.promptText,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16.0,
                    ),
                  ),
                ),
                if (provider.mode == CalendarMode.processing)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(AppTheme.cyanGlow),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GlassContainer(
        borderRadius: 24.0,
        color: const Color(0xFF0F172A).withOpacity(0.8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                maxLines: 3,
                minLines: 1,
                style: const TextStyle(color: Colors.white, fontSize: 16.0),
                decoration: InputDecoration(
                  hintText: 'Enter prompt here to make changes...',
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(16.0),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  if (_controller.text.isNotEmpty) {
                    provider.submitPrompt(_controller.text);
                  }
                },
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [AppTheme.cyanGlow, AppTheme.blueGlow],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: const Icon(Icons.arrow_upward, color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
