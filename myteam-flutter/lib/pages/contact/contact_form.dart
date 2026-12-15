import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/validators.dart';

/// Contact form. Name, email and message are required; the email must be
/// well formed. Errors use the wording from the design brief.
class ContactForm extends StatefulWidget {
  const ContactForm({super.key});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _company = TextEditingController();
  final _title = TextEditingController();
  final _message = TextEditingController();

  @override
  void dispose() {
    for (final c in [_name, _email, _company, _title, _message]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    final form = _formKey.currentState!;
    if (!form.validate()) return;
    form.reset();
    for (final c in [_name, _email, _company, _title, _message]) {
      c.clear();
    }
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Thanks! We’ll be in touch soon.')));
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteractionIfError,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Field(label: 'Name', controller: _name, validator: Validators.required),
          _Field(
            label: 'Email Address',
            controller: _email,
            validator: Validators.email,
            keyboardType: TextInputType.emailAddress,
          ),
          _Field(label: 'Company Name', controller: _company),
          _Field(label: 'Title', controller: _title),
          _Field(
            label: 'Message',
            controller: _message,
            validator: Validators.required,
            keyboardType: TextInputType.multiline,
            maxLines: 4,
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _submit,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.midnightGreen,
              minimumSize: const Size(123, 48),
              shape: const StadiumBorder(),
              textStyle: AppTextStyles.body1,
            ),
            child: const Text('submit'),
          ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({required this.label, required this.controller, this.validator, this.keyboardType, this.maxLines = 1});

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final int maxLines;

  static const _line = UnderlineInputBorder(borderSide: BorderSide(color: AppColors.white));
  static const _focusLine = UnderlineInputBorder(borderSide: BorderSide(color: AppColors.rapturesBlue, width: 2));
  static const _errorLine = UnderlineInputBorder(borderSide: BorderSide(color: AppColors.coral, width: 2));

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboardType,
        maxLines: maxLines,
        minLines: 1,
        cursorColor: AppColors.white,
        style: AppTextStyles.body2,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: AppTextStyles.body2.copyWith(color: AppColors.faded),
          floatingLabelStyle: AppTextStyles.body2.copyWith(color: AppColors.rapturesBlue),
          errorStyle: AppTextStyles.body2.copyWith(
            color: AppColors.coral,
            fontSize: 10,
            fontStyle: FontStyle.italic,
            height: 1.2,
          ),
          enabledBorder: _line,
          focusedBorder: _focusLine,
          errorBorder: _errorLine,
          focusedErrorBorder: _errorLine,
          contentPadding: const EdgeInsets.only(bottom: 8),
        ),
      ),
    );
  }
}
