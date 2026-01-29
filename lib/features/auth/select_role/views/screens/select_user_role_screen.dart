import 'package:dive_connect/features/auth/select_role/views/widgets/choose_type_screen_body.dart';
import 'package:flutter/material.dart';

class SelectUserRoleScreen extends StatelessWidget {
  const SelectUserRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SelectUserRoleBody(),
    );
  }
}
