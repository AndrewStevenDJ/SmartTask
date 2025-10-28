import 'package:flutter/material.dart';

/// Page for displaying task details
class TaskDetailsPage extends StatelessWidget {
  const TaskDetailsPage({required this.taskId, super.key});

  final String taskId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Details'),
      ),
      body: Center(
        child: Text('TODO: Display task details for ID: $taskId'),
      ),
    );
  }
}
