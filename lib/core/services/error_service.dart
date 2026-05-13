import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../errors/app_error.dart';

class ErrorService {
  static void show(BuildContext context, AppError error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(error.message),
        action: SnackBarAction(
          label: "Details",
          onPressed: () {
            _showDetails(context, error);
          },
        ),
      ),
    );
  }

  static void _showDetails(BuildContext context, AppError error) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Error Details",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Text(error.details ?? "No details"),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  Clipboard.setData(
                    ClipboardData(text: error.details ?? ""),
                  );
                },
                child: const Text("Copy"),
              )
            ],
          ),
        );
      },
    );
  }
}