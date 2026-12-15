/// Form validators for the contact form, with the messages the design asks for.
abstract final class Validators {
  static const requiredMessage = 'This field is required';
  static const invalidEmailMessage = 'Please use a valid email address';

  static final _email = RegExp(
    r"^[\w.!#$%&'*+/=?^`{|}~-]+@[A-Za-z0-9](?:[A-Za-z0-9-]*[A-Za-z0-9])?(?:\.[A-Za-z0-9](?:[A-Za-z0-9-]*[A-Za-z0-9])?)*\.[A-Za-z]{2,}$",
  );

  static String? required(String? value) => (value == null || value.trim().isEmpty) ? requiredMessage : null;

  static String? email(String? value) {
    final missing = required(value);
    if (missing != null) return missing;
    return _email.hasMatch(value!.trim()) ? null : invalidEmailMessage;
  }
}
