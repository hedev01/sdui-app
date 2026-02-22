import 'package:server_driven_ui/features/login/domain/entities/login_screen_entity.dart';

class LoginScreenModel extends LoginScreenEntity {
  LoginScreenModel({required super.screenId, required super.components});

  factory LoginScreenModel.fromJson(Map<String, dynamic> json) {
    return LoginScreenModel(
      screenId: json['screenId'],
      components: (json['components'] as List)
          .map((e) => ComponentModel.fromJson(e))
          .toList(),
    );
  }
}

class ComponentModel extends Component {
  ComponentModel({required super.type, super.value, super.title, super.action,super.size,super.color,super.fontFamily,super.align,super.prefixIcon,super.suffixIcon});

  factory ComponentModel.fromJson(Map<String, dynamic> json) {
    return ComponentModel(
      type: json['type'],
      value: json['value'],
      title: json['title'],
      action: json['action'],
      size: json['size'],
      color: json['color'],
      fontFamily: json['fontFamily'],
      align: json['align'],
      prefixIcon: json['prefixIcon'],
      suffixIcon: json['suffixIcon']
    );
  }
}
