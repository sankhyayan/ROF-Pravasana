import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';
import 'package:website/data/content.dart';
import 'package:website/sections/requestViewing_section/helpers/requestViewing_data.dart';

class ContactForm extends StatelessWidget {
  final ContactFormData data;
  final VoidCallback onSubmit;
  final ValueChanged<bool> onAgreedChanged;

  const ContactForm({
    super.key,
    required this.data,
    required this.onSubmit,
    required this.onAgreedChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: data.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextField(
            controller: data.nameController,
            label: "Name",
            validator: data.validateName,
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: data.emailController,
            label: "Email",
            validator: data.validateEmail,
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: data.mobileController,
            label: "Mobile Number",
            keyboardType: TextInputType.phone,
            validator: data.validateMobile,
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Checkbox(
                activeColor: AppConst.primaryColor,
                value: data.agreed,
                onChanged: (val) => onAgreedChanged(val ?? false),
              ),
              Expanded(
                child: Text(
                  ContactInformation.checkBoxData,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: Colors.black87),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onSubmit,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConst.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "Submit",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      validator: validator,
      keyboardType: keyboardType,
    );
  }
}
