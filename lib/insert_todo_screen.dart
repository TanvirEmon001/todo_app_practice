import 'package:flutter/material.dart';
import 'package:todo_app/todo.dart';

class InsertTodoScreen extends StatefulWidget {
  const InsertTodoScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _InsertTodoScreenState();
  }
}

class _InsertTodoScreenState extends State<InsertTodoScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final fromDateController = TextEditingController();
  final endDateController = TextEditingController();
  final titleController = TextEditingController();
  final subtitleController = TextEditingController();
  final statusController = TextEditingController();


  @override
  void dispose() {
    fromDateController.dispose();
    endDateController.dispose();
    titleController.dispose();
    subtitleController.dispose();
    statusController.dispose();

    super.dispose();
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String validationMessage,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return validationMessage;
        }
        return null;
      },
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final fromDate = fromDateController.text.trim();
      final endDate = endDateController.text.trim();
      final title = titleController.text.trim();
      final subtitle = subtitleController.text.trim();
      final status = statusController.text.trim();


      debugPrint("From Date: $fromDate");
      debugPrint("End Date: $endDate");
      debugPrint("Title: $title");
      debugPrint("Subtitle: $subtitle");
      debugPrint("Status: $status");


      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Form Submitted Successfully")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Insert Todo")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(
                label: "From Date",
                controller: fromDateController,
                validationMessage: "Please enter from date",
              ),
              const SizedBox(height: 12),
              _buildTextField(
                label: "End Date",
                controller: endDateController,
                validationMessage: "Please enter end date",
              ),
              const SizedBox(height: 12),
              _buildTextField(
                label: "Title",
                controller: titleController,
                validationMessage: "Please enter title",
              ),
              const SizedBox(height: 12),
              _buildTextField(
                label: "Subtitle",
                controller: subtitleController,
                validationMessage: "Please enter subtitle",
              ),
              const SizedBox(height: 12),
              _buildTextField(
                label: "Status",
                controller: statusController,
                validationMessage: "Please enter status",
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Todo todo = Todo(
                    fromDate: fromDateController.text.trim(),
                    endDate: endDateController.text.trim(),
                    title: titleController.text.trim(),
                    subtitle: subtitleController.text.trim(),
                    status: statusController.text.trim(),
                    createdDate: "4:00pm",
                  );
                  Navigator.pop(context, todo);
                },
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
