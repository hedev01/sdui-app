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

  Component({
    required this.type,
    this.value,
    this.title,
    this.action,
  });
}