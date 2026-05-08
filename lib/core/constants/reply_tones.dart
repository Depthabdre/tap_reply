enum ReplyTone {
  professional,
  friendly,
  crush,
  normal
}

extension ReplyToneExtension on ReplyTone {
  String get nameString {
    switch (this) {
      case ReplyTone.professional:
        return 'Professional';
      case ReplyTone.friendly:
        return 'Friendly';
      case ReplyTone.crush:
        return 'Flirty/Crush';
      case ReplyTone.normal:
        return 'Normal';
    }
  }
}
