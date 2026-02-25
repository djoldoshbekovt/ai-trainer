import 'package:ai_trainer/i18n/strings.g.dart';
import 'package:ai_trainer/src/common/ui/config/radiuses.dart';
import 'package:ai_trainer/src/common/ui/theme/theme_data.dart';
import 'package:flutter/material.dart';

class SubjectCard extends StatelessWidget {
  final Function() onTap;
  final String title;
  const SubjectCard({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: context.themeColors.extraWhite,
      borderRadius: BorderRadius.circular(Radiuses.base.value),
      border: Border.all(color: context.themeColors.divider),
    ),
    child: ListTile(
      leading: Icon(Icons.school, color: context.themeColors.primary, size: 32),
      title: Text(
        title,
        style: context.theme.style((t) => t.body.copyWith(fontWeight: FontWeight.w500), (c) => c.black),
      ),
      subtitle: Text(context.t.subjects.cardSubtitle),
      onTap: onTap,
      trailing: Icon(Icons.arrow_forward_ios, color: context.themeColors.grey, size: 18),
    ),
  );
}
