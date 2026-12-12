import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef TabType = ({
  String text,
  IconData icon,
  void Function(BuildContext context) onPressed,
});

class TabBarWidget extends StatefulWidget {
  final TabController? tabController;
  final List<TabType> tabs;

  const TabBarWidget({super.key, this.tabController, required this.tabs});

  @override
  State<TabBarWidget> createState() => _TabBarWidgetState();
}

class _TabBarWidgetState extends State<TabBarWidget>
    with SingleTickerProviderStateMixin {
  TabController? _ownController;

  TabController get _tabController => widget.tabController ?? _ownController!;

  @override
  void initState() {
    super.initState();
    if (widget.tabController == null) {
      _ownController = TabController(
        length: widget.tabs.length,
        vsync: this,
      );
    }
  }

  @override
  void dispose() {
    _ownController?.dispose(); // solo si lo creó este widget
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();

    return TabBar(
      controller: _tabController,
      labelColor: themeCubit.primaryColor,
      indicatorColor: themeCubit.tertiaryColor,
      unselectedLabelColor: Colors.grey,
      dividerHeight: 0,
      tabs: [
        ...widget.tabs.map(
          (value) => Tab(
            text: value.text,
            icon: Icon(value.icon),
          ),
        ),
      ],
    );
  }
}
