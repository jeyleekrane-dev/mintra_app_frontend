import 'package:flutter/material.dart';
import 'package:wiseme/foundation/text_buttton_used_in_the_footer/text_button_used_in_the_footer.dart';
class ProfileFooterContent extends StatelessWidget {
  const ProfileFooterContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextButtonUsedInTheFooter(text: "FAQs",),
        TextButtonUsedInTheFooter(text: "ABOUT US",),
        TextButtonUsedInTheFooter(text: "TERMS OF USE",),
        TextButtonUsedInTheFooter(text: "PRIVACY POLICY",),

      ],
    );
  }
}
