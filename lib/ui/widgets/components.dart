import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/ui/widgets/SansBold.dart';
import 'package:url_launcher/url_launcher.dart';

IconButton urlLauncher(String imgPath, String url) {
  return IconButton(
    icon: SvgPicture.asset(
      imgPath,
      colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn),
      width: 35.0,
    ),
    onPressed: () async {
      await launchUrl(Uri.parse(url));
    },
  );
}

Container tealContainer(String text) {
  return Container(
    decoration: BoxDecoration(
      border: Border.all(
        color: Colors.tealAccent,
        style: BorderStyle.solid,
        width: 2.0,
      ),
      borderRadius: BorderRadius.circular(5.0),
    ),
    padding: EdgeInsets.all(7.0),
    child: Text(text, style: GoogleFonts.openSans(fontSize: 15.0)),
  );
}

dialogError(BuildContext context, String title) {
  return showDialog(
    context: context,
    builder:
        (BuildContext context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          title: SansBold(text: title, size: 20.0),
        ),
  );
}

class Field {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  final formKey = GlobalKey<FormState>();
}
