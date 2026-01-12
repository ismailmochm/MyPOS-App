import 'package:flutter/material.dart';
import 'package:mypos/app/app_size.dart';
import 'package:mypos/helpers/extension_helper.dart';

class DrawerData {
  DrawerData({required this.id, required this.title, required this.widget});

  final int? id;
  final String? title;
  final Widget widget;
}

class AppDrawer extends StatelessWidget {
  final List<DrawerData> widgets;
  final Function(int id) onTap;
  const AppDrawer({super.key, required this.widgets, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: Text(
              'Header',
              style: context.textBold.copyWith(
                color: Colors.white,
                fontSize: AppSize.textSize18,
              ),
            ),
          ),

          ...widgets.map((value) {
            return ListTile(
              title: Text(value.title ?? ''),
              onTap: () {
                onTap(value.id ?? 0);
              },
            );
          }),
        ],
      ),
    );
  }
}
