import 'package:flutter/material.dart';
import '../../widgets/category_filter.dart';
import '../../widgets/dishes.dart';
import '../../widgets/rewiew_wrapper.dart';
import '../../widgets/search_recipee.dart';
import '../../widgets/welcome.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Welcome(),
            SearchRecipee(),
            CategoryFilter(),
            Dishes(),
            ReviewWrapper(),
          ],
        ),
      ),
    );
  }
}
