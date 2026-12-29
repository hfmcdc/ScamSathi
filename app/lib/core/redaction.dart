/// Hides personal details on the phone, before a message is sent anywhere.
/// It cannot catch everything, such as names and addresses.
String redact(String text) {
  return text
      // Drop the part of a link after ? or #, which can hold private tokens.
      .replaceAllMapped(
          RegExp(r'((?:https?://|www\.)[^\s?#]+)[?#]\S*'), (m) => m[1]!)
      // Email addresses and UPI IDs.
      .replaceAll(RegExp(r'[\w.+-]+@[\w.-]+'), '[id]')
      // OTPs, phone, account and card numbers: 4 or more digits.
      .replaceAll(RegExp(r'\d(?:[ -]?\d){3,}'), '[number]');
}
