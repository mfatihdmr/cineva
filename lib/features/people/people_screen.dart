import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/navigation.dart';
import '../../app/providers.dart';
import '../../app/widgets/common.dart';
import '../../data/local/local_store.dart';

class PeopleScreen extends ConsumerWidget {
  const PeopleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = ref.watch(l10nProvider);
    ref.watch(followTickProvider);
    final followed = ref.watch(followedPeopleProvider).valueOrNull ?? const [];
    return Scaffold(
      appBar: AppBar(title: Text(l.people)),
      body: followed.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.person_search_rounded,
                        size: 56, color: Theme.of(context).colorScheme.outline),
                    const SizedBox(height: 14),
                    Text(
                      l.noFollowedPeople,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              children: [
                SectionTitle(l.followPeople),
                SizedBox(
                  height: 148,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: followed.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (_, i) => _FollowedTile(person: followed[i]),
                  ),
                ),
              ],
            ),
    );
  }
}

class _FollowedTile extends ConsumerWidget {
  const _FollowedTile({required this.person});

  final SavedPerson person;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    return GestureDetector(
      onTap: () => Nav.person(context, person.id),
      child: SizedBox(
        width: 90,
        child: Column(
          children: [
            _Avatar(url: repo.profile(person.profilePath, large: true), size: 78),
            const SizedBox(height: 6),
            Text(
              person.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, height: 1.2),
            ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.url, required this.size});

  final String url;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ClipOval(
      child: Container(
        width: size,
        height: size,
        color: scheme.surfaceContainerHighest,
        child: url.isEmpty
            ? Icon(Icons.person_rounded, size: size * 0.45, color: scheme.onSurfaceVariant)
            : RemoteImage(url: url, placeholder: const SizedBox.shrink()),
      ),
    );
  }
}
