import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';
import 'package:website/data/content.dart';
import 'package:website/sections/requestViewing_section/widgets/requestViewing_form.dart';
import 'package:website/sections/requestViewing_section/widgets/requestViewing_image.dart';
import 'package:website/sections/requestViewing_section/helpers/google_sheets_service.dart';
import '../../global_widgets/section_shell.dart';
import 'helpers/requestViewing_data.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final ContactFormData data = ContactFormData();

  @override
  void dispose() {
    data.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (data.formKey.currentState!.validate() && data.agreed) {
      GoogleSheetsService.submitFormData(
        context: context,
        name: data.nameController.text,
        email: data.emailController.text,
        mobile: data.mobileController.text,
        agreed: data.agreed,
      );
    } else if (!data.agreed) {
      _showSnack(ContactInformation.checkBoxCheckSnackbar);
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFEFF4FF), Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Request A Viewing',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700,color: AppConst.primaryColor,fontSize: 30.0),
          ),
          const SizedBox(height: 8),
          Text(
            ContactInformation.viewingSubheading,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.6,
                  color: AppConst.primaryColor,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),

          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 800) {
                return Column(
                  children: [
                    ContactForm(
                      data: data,
                      onAgreedChanged: (val) =>
                          setState(() => data.agreed = val),
                      onSubmit: _submitForm,
                    ),
                    const SizedBox(height: 30),
                    const ContactImage(),
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 5,
                    child: ContactForm(
                      data: data,
                      onAgreedChanged: (val) =>
                          setState(() => data.agreed = val),
                      onSubmit: _submitForm,
                    ),
                  ),
                  const SizedBox(width: 40),
                  const Expanded(flex: 5, child: ContactImage()),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
