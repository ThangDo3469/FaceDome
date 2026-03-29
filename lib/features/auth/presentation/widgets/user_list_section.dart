import 'package:face/features/auth/models/app_user.dart';
import 'package:face/features/auth/presentation/screens/user_registration_screen.dart';
import 'package:face/features/auth/providers/user_providers.dart';
import 'package:face/features/face/presentation/screens/face_enrollment_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class UserListSection extends ConsumerWidget {
  const UserListSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usersState = ref.watch(usersControllerProvider);

    return RefreshIndicator(
      onRefresh: () => ref.read(usersControllerProvider.notifier).reload(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  'Danh sách nhân sự',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              FilledButton.icon(
                onPressed: () {
                  context.push(UserRegistrationScreen.routePath);
                },
                icon: const Icon(Icons.person_add_alt_1),
                label: const Text('Tạo user'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          usersState.when(
            data: (users) {
              if (users.isEmpty) {
                return const _EmptyUsersView();
              }

              return Column(
                children: users
                    .map(
                      (u) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _UserCard(user: u),
                      ),
                    )
                    .toList(),
              );
            },
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (error, stackTrace) {
              return Card(
                color: Theme.of(context).colorScheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text('Không tải được danh sách user: $error'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  const _UserCard({required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) {
    final formatter = DateFormat('dd/MM/yyyy HH:mm');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    user.fullName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Chip(
                  avatar: Icon(
                    user.faceEnrolled
                        ? Icons.verified_user
                        : Icons.warning_amber_rounded,
                    size: 16,
                  ),
                  label: Text(
                    user.faceEnrolled
                        ? 'Đã đăng ký khuôn mặt'
                        : 'Chưa đăng ký khuôn mặt',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Mã nhân sự: ${user.employeeCode}'),
            Text('Subject: ${user.subjectId}'),
            Text('Tạo lúc: ${formatter.format(user.createdAt)}'),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () async {
                final enrolled = await context.push<bool>(
                  '${FaceEnrollmentScreen.routePath}/${user.id}',
                );
                if (!context.mounted || enrolled != true) {
                  return;
                }

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Đăng ký khuôn mặt thành công.'),
                  ),
                );
              },
              icon: const Icon(Icons.face_retouching_natural),
              label: Text(
                user.faceEnrolled
                    ? 'Đăng ký lại khuôn mặt'
                    : 'Đăng ký khuôn mặt',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyUsersView extends StatelessWidget {
  const _EmptyUsersView();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: <Widget>[
            Icon(
              Icons.groups_2_outlined,
              size: 42,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              'Chưa có user nào',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Hãy tạo user mới và đăng ký khuôn mặt trước khi chấm công.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
