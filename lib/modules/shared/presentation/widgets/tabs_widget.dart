import 'package:flutter/material.dart';

typedef TabsType = ({
  String label,
  Widget? icon,
  Widget screen,
});

class TabsWidget extends StatelessWidget {
  final List<TabsType> tabs;

  const TabsWidget({super.key, required this.tabs});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Column(
        children: [
          TabBar(
            dividerColor: Colors.transparent,
            tabs: tabs
                .map((tab) => Tab(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (tab.icon != null) tab.icon!,
                          const SizedBox(width: 10),
                          Text(tab.label),
                        ],
                      ),
                    ))
                .toList(),
          ),
          Expanded(
            child: TabBarView(
              children: tabs.map((tab) => tab.screen).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
