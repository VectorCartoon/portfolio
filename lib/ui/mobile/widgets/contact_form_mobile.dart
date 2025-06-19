import 'package:flutter/material.dart';
import 'package:portfolio/provider/contact_form_notifier.dart';
import 'package:portfolio/ui/widgets/SansBold.dart';
import 'package:portfolio/ui/widgets/text_form.dart';
import 'package:provider/provider.dart';

class ContactFormMobile extends StatelessWidget {
  const ContactFormMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final contactFormNotifier = context.watch<ContactFormNotifier>();
    var widthDevice = MediaQuery.of(context).size.width;
    return Form(
      key: contactFormNotifier.formKey,
      child: Wrap(
        runSpacing: 20.0,
        spacing: 30.0,
        alignment: WrapAlignment.center,
        children: [
          SansBold(text: "Contact me", size: 35.0),
          TextForm(
            text: "First Name",
            containerWidth: widthDevice / 1.4,
            hintText: "Please enter your first name",
            controller: contactFormNotifier.firstNameController,
            validator:
                (text) =>
                    contactFormNotifier.validateRequired(text, "First Name"),
          ),
          TextForm(
            text: "Last Name",
            containerWidth: widthDevice / 1.4,
            hintText: "Please enter your last name",
            controller: contactFormNotifier.lastNameController,
            validator:
                (text) =>
                    contactFormNotifier.validateRequired(text, "Last Name"),
          ),
          TextForm(
            text: "Email",
            containerWidth: widthDevice / 1.4,
            hintText: "Please enter your email address",
            controller: contactFormNotifier.emailController,
            validator: (text) => contactFormNotifier.validateEmail(text),
          ),
          TextForm(
            text: "Phone number",
            containerWidth: widthDevice / 1.4,
            hintText: "Please enter your phone number",
            controller: contactFormNotifier.phoneController,
            validator:
                (text) =>
                    contactFormNotifier.validateRequired(text, "Phone number"),
          ),
          TextForm(
            text: "Message",
            containerWidth: widthDevice / 1.4,
            hintText: "Please type your message",
            maxLines: 10,
            controller: contactFormNotifier.messageController,
            validator:
                (text) => contactFormNotifier.validateRequired(text, "Message"),
          ),
          contactFormNotifier.isLoading
              ? const CircularProgressIndicator()
              : MaterialButton(
                elevation: 20.0,
                height: 60.0,
                minWidth: widthDevice / 2.2,
                color: Colors.tealAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                onPressed: () async {
                  // Call the submit method on the provider instance
                  await contactFormNotifier.submitForm(context);
                },
                child: const SansBold(text: "Submit", size: 20.0),
              ),
        ],
      ),
    );
  }
}
