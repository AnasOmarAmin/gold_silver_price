import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../data/repo/gold_repo.dart';
import '../cubit/gold_cubit.dart';
import '../cubit/gold_states.dart';

class GoldScreen extends StatelessWidget {
  const GoldScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GoldCubit(GoldRepo()),
      child: const _GoldView(),
    );
  }
}

class _GoldView extends StatefulWidget {
  const _GoldView();

  @override
  State<_GoldView> createState() => _GoldViewState();
}

class _GoldViewState extends State<_GoldView> {
  @override
  void initState() {
    super.initState();
    context.read<GoldCubit>().fetchGoldPrice();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
        title: const Text('Gold', style: TextStyle(color: AppColors.primary)),
      ),
      body: BlocBuilder<GoldCubit, GoldState>(
        builder: (context, state) {
          if (state is GoldLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is GoldError) {
            return Center(child: Text(state.message));
          }
          if (state is GoldSuccess) {
            final m = state.model;
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(m.name, style: const TextStyle(color: AppColors.primary)),
                  Text('${m.price}', style: const TextStyle(color: AppColors.primary)),
                  Text(m.symbol, style: const TextStyle(color: AppColors.primary)),
                  Text(m.updatedAtReadable, style: const TextStyle(color: AppColors.primary)),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
