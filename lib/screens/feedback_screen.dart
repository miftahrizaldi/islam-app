import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../widgets/gradient_background.dart';
import '../controllers/theme_controller.dart';
import '../services/feedback_service.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final titleController = TextEditingController();
  final messageController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  File? selectedImage;

  bool isSending = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;
    final muted =
        theme.textTheme.bodySmall?.color ?? Colors.grey;

    final enableAnim =
        context.watch<ThemeController>().enableAnimation;

    final animDuration = enableAnim
        ? const Duration(milliseconds: 300)
        : Duration.zero;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: accent),
        title: Text("Feedback", style: TextStyle(color: textColor)),
      ),
      body: GradientBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            _animated(animDuration, Text("Judul", style: TextStyle(color: textColor))),
            const SizedBox(height: 6),

            _animated(
              animDuration,
              TextField(
                controller: titleController,
                decoration: _input(context, "Judul feedback"),
                style: TextStyle(color: textColor),
              ),
            ),

            const SizedBox(height: 20),

            _animated(animDuration, Text("Deskripsi", style: TextStyle(color: textColor))),
            const SizedBox(height: 6),

            _animated(
              animDuration,
              TextField(
                controller: messageController,
                maxLines: 5,
                decoration: _input(context, "Tulis pesan"),
                style: TextStyle(color: textColor),
              ),
            ),

            const SizedBox(height: 20),

            _animated(
              animDuration,
              OutlinedButton.icon(
                icon: Icon(Icons.image, color: accent),
                label: Text(
                  selectedImage == null
                      ? "Pilih Screenshot"
                      : "Screenshot dipilih",
                  style: TextStyle(color: textColor),
                ),
                onPressed: _pickImage,
              ),
            ),

            if (selectedImage != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Image.file(selectedImage!, height: 120),
              ),

            const SizedBox(height: 28),

            _animated(
              animDuration,
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: isSending ? null : _submit,
                  child: isSending
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Kirim"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= ACTIONS =================

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image != null) {
        setState(() {
          selectedImage = File(image.path);
        });
      }
    } catch (e) {
      _toast("Gagal membuka galei");
    }
  }

  Future<void> _submit() async {
    if (titleController.text.trim().isEmpty ||
        messageController.text.trim().isEmpty) {
      _toast("Judul & pesan wajib diisi");
      return;
    }

    setState(() => isSending = true);

    try {
      await FeedbackService.sendFeedback(
        title: titleController.text.trim(),
        message: messageController.text.trim(),
        image: selectedImage,
      );

      if (!mounted) return;
      _toast("Feedback berhasil dikirim 🙏");
      Navigator.pop(context);
    } catch (e) {
      _toast("Gagal mengirim feedback");
    } finally {
      if (mounted) {
        setState(() => isSending = false);
      }
    }
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ================= UI HELPERS =================

  InputDecoration _input(BuildContext context, String hint) {
    final accent = Theme.of(context).colorScheme.primary;
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: accent.withOpacity(0.08),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget _animated(Duration d, Widget child) {
    if (d == Duration.zero) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: d,
      builder: (_, v, __) => Opacity(
        opacity: v,
        child: Transform.translate(
          offset: Offset(0, (1 - v) * 12),
          child: child,
        ),
      ),
    );
  }
}
