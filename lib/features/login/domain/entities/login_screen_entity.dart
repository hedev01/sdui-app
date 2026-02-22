class LoginScreenEntity {
  final String screenId;
  final List<Component> components;
  LoginScreenEntity({required this.screenId,required this.components});
}

class Component {
  final String type;
  final String? value;
  final String? title;
  final String? action;
  final num? size;
  final String? color;
  final String? fontFamily;
  final String? align;
  final String? prefixIcon;
  final String? suffixIcon;

  Component({
    required this.type,
    this.value,
    this.title,
    this.action,
    this.size,
    this.color,
    this.fontFamily,
    this.align,
    this.prefixIcon,
    this.suffixIcon
  });
}