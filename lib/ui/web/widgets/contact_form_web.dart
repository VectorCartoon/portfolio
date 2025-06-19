import 'package:flutter/material.dart';
import 'package:portfolio/provider/contact_form_notifier.dart';
import 'package:portfolio/ui/widgets/SansBold.dart';
import 'package:portfolio/ui/widgets/text_form.dart';
import 'package:provider/provider.dart';

class ContactFormWeb extends StatelessWidget {
  const ContactFormWeb({super.key});

  @override
  Widget build(BuildContext context) {
    final contactFormNotifier = context.watch<ContactFormNotifier>();
    var widthDevice = MediaQuery.of(context).size.width;
    // var heightDevice = MediaQuery.of(context).size.height;
    return Form(
      key: contactFormNotifier.formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SansBold(text: "Contact me", size: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  TextForm(
                    text: "First Name",
                    containerWidth: 350,
                    hintText: "Please enter your first name",
                    controller: contactFormNotifier.firstNameController,
                    validator:
                        (text) => contactFormNotifier.validateRequired(
                          text,
                          "First Name",
                        ),
                  ),
                  SizedBox(height: 15.0),
                  TextForm(
                    text: "Email",
                    containerWidth: 350,
                    hintText: "Please enter your email address",
                    controller: contactFormNotifier.emailController,
                    validator:
                        (text) => contactFormNotifier.validateEmail(text),
                  ),
                ],
              ),
              Column(
                children: [
                  TextForm(
                    text: "Last Name",
                    containerWidth: 350,
                    hintText: "Please enter your last name",
                    controller: contactFormNotifier.lastNameController,
                    validator:
                        (text) => contactFormNotifier.validateRequired(
                          text,
                          "Last Name",
                        ),
                  ),
                  SizedBox(height: 15.0),
                  TextForm(
                    text: "Phone number",
                    containerWidth: 350,
                    hintText: "Please enter your phone number",
                    controller: contactFormNotifier.phoneController,
                    validator:
                        (text) => contactFormNotifier.validateRequired(
                          text,
                          "Phone Number",
                        ),
                  ),
                ],
              ),
            ],
          ),
          TextForm(
            text: "Message",
            containerWidth: widthDevice / 1.5,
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
                minWidth: 200.0,
                color: Colors.tealAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                onPressed: () async {
                  await contactFormNotifier.submitForm(context);
                },
                child: SansBold(text: "Submit", size: 20.0),
              ),
          SizedBox(height: 20.0),
        ],
      ),
    );
  }
}