import 'package:accounting_app/modules/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:accounting_app/modules/expenses/presentation/widgets/first_fortnight_widget.dart';
import 'package:accounting_app/modules/expenses/presentation/widgets/last_fortnight_widget.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/tab_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

List<Widget> filterChildren(int numberFortnight) {
  if (numberFortnight == 1) return [const FirstFortnightWidget()];

  return [
    const FirstFortnightWidget(),
    const LastFortnightWidget(),
  ];
}

List<TabType> filterTabs(int numberFortnight) {
  if (numberFortnight == 1) {
    return [(text: 'Mensualmente', icon: Icons.today, onPressed: (context) {})];
  }

  return [
    (text: 'Primer quincena', icon: Icons.today, onPressed: (context) {}),
    (text: 'Ultima quincena', icon: Icons.event, onPressed: (context) {}),
  ];
}

class FortnightScreen extends StatefulWidget {
  static const String name = 'fortnight-screen';

  const FortnightScreen({super.key});

  @override
  State<FortnightScreen> createState() => _FortnightScreenState();
}

class _FortnightScreenState extends State<FortnightScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(
      length: context.read<AuthCubit>().state.numberFortnight,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthCubit>().state;

    return Column(
      children: [
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: filterChildren(authState.numberFortnight),
          ),
        ),
        TabBarWidget(
          tabController: _tabController,
          tabs: filterTabs(authState.numberFortnight),
        ),
      ],
    );
  }
}
