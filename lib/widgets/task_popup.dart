import 'package:flutter/material.dart';
import '../models/task_box.dart';
import '../constants/app_text_styles.dart';
import '../constants/app_colors.dart';

class TaskPopup extends StatelessWidget {
  final TaskBox task;
  final VoidCallback onConfirm;

  const TaskPopup({
    Key? key,
    required this.task,
    required this.onConfirm,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: AppColors.pepsiGradient,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: Text(
                task.icon,
                style: const TextStyle(fontSize: 48),
              ),
            ),
            const SizedBox(height: 16),
            
            // Title
            Text(
              task.title,
              style: AppTextStyles.taskTitle.copyWith(color: Colors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            
            // Description
            Text(
              task.description,
              style: AppTextStyles.taskDescription.copyWith(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            
            // OK Button
            ElevatedButton(
              onPressed: onConfirm,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.pepsiBlue,
                padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                'OK',
                style: AppTextStyles.button.copyWith(color: AppColors.pepsiBlue),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Future<void> show(BuildContext context, TaskBox task, VoidCallback onConfirm) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => TaskPopup(task: task, onConfirm: onConfirm),
    );
  }
}
