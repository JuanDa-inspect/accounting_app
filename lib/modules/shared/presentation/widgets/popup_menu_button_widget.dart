import 'package:flutter/material.dart';

typedef ItemType = ({
  void Function()? onTap,
  String label,
  IconData? icon,
});

class PopupMenuButtonWidget extends StatelessWidget {
  final List<ItemType> items;

  const PopupMenuButtonWidget({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert_sharp),
      constraints: BoxConstraints(
        minWidth: MediaQuery.of(context).size.width * 0.4,
      ),
      itemBuilder: (context) {
        return items
            .map((item) => _Item(
                  onTap: item.onTap,
                  label: item.label,
                  icon: item.icon,
                ))
            .toList();
      },
    );
  }
}

class _Item extends PopupMenuItem<String> {
  _Item({
    required super.onTap,
    required String label,
    IconData? icon,
  }) : super(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label),
              Icon(icon),
            ],
          ),
        );
}
