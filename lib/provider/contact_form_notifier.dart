import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:portfolio/datasource/firestore_service.dart';

class ContactFormNotifier with ChangeNotifier {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  TextEditingController get firstNameController => _firstNameController;
  TextEditingController get lastNameController => _lastNameController;
  TextEditingController get emailController => _emailController;
  TextEditingController get phoneController => _phoneController;
  TextEditingController get messageController => _messageController;

  final Logger _logger = Logger();
  final FirestoreService _firestoreService = FirestoreService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _submissionMessage;
  String? get submissionMessage => _submissionMessage;

  // --- Validation Methods ---
  String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required.';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required.';
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  Future<void> submitForm(BuildContext context) async {
    _submissionMessage = null;
    notifyListeners();

    if (formKey.currentState!.validate()) {
      _setLoading(true);

      _logger.d(
        'Submitting form with data: '
        'First Name: ${_firstNameController.text}, '
        'Last Name: ${_lastNameController.text}, '
        'Email: ${_emailController.text}, '
        'Phone: ${_phoneController.text}, '
        'Message: ${_messageController.text}',
      );

      try {
        bool success = await _firestoreService.addResponse(
          _firstNameController.text,
          _lastNameController.text,
          _emailController.text,
          _phoneController.text,
          _messageController.text,
        );

        if (success) {
          _submissionMessage = "Message was sent successfully!";
          _logger.i("Form submitted successfully!");
          formKey.currentState!.reset();
          _clearControllers();
        } else {
          _submissionMessage = "Failed to send message. Please try again.";
          _logger.e("Form submission failed!");
        }
      } catch (e) {
        _submissionMessage = "An unexpected error occurred: $e";
        _logger.e("Error during form submission: $e");
      } finally {
        _setLoading(false);
        notifyListeners();
        if (context.mounted && _submissionMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(_submissionMessage!)));
        }
      }
    } else {
      _logger.w("Form validation failed.");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please correct the errors in the form."),
          ),
        );
      }
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _clearControllers() {
    _firstNameController.clear();
    _lastNameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _messageController.clear();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
    super.dispose();
  }
}
