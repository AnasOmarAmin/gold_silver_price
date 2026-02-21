import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../data/repo/silver_repo.dart';
import '../cubit/silver_cubit.dart';
import '../cubit/silver_states.dart';

class SilverScreen extends StatelessWidget {
  const SilverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SilverCubit(SilverRepo()),
      child: const _SilverView(),
    );
  }
}

class _SilverView extends StatefulWidget {
  const _SilverView();

  @override
  State<_SilverView> createState() => _SilverViewState();
}

class _SilverViewState extends State<_SilverView> {
  @override
  void initState() {
    super.initState();
    context.read<SilverCubit>().fetchSilverPrice();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: Colors.grey,
        title: const Text('Silver', style: TextStyle(color: Colors.grey)),
      ),
      body: BlocBuilder<SilverCubit, SilverState>(
        builder: (context, state) {
          if (state is SilverLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is SilverError) {
            return Center(child: Text(state.message));
          }
          if (state is SilverSuccess) {
            final m = state.model;
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(m.name, style: const TextStyle(color: Colors.grey)),
                  Text('${m.price}', style: const TextStyle(color: Colors.grey)),
                  Text(m.symbol, style: const TextStyle(color: Colors.grey)),
                  Text(m.updatedAtReadable, style: const TextStyle(color: Colors.grey)),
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
