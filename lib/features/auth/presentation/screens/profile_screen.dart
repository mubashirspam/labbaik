import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_path.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../providers/auth_provider.dart';
import '../providers/profile_provider.dart';

class ProfileScreen extends ConsumerWidget {
  final bool showAppBar;
  const ProfileScreen({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);
    final currentUser = ref.watch(profileNotifierProvider).currentUser;

    ref.listen(authNotifierProvider.select((s) => s.logoutResponse), (
      previous,
      next,
    ) {
      if (next.isCompleted && !(previous?.isCompleted ?? false)) {
        context.go(RoutePath.login);
      } else if (next.isError && !(previous?.isError ?? false)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error?.message ?? 'Logout failed'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: showAppBar ? AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text('Profile', style: AppTextStyles.heading2),
        centerTitle: true,
      ) : null,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.screenH),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Info Section
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(24.r),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('User Information', style: AppTextStyles.heading3),
                    SizedBox(height: 16.h),
                    if (currentUser != null) ...[
                      _buildInfoRow('Email', currentUser.email),
                      SizedBox(height: 12.h),
                      if (currentUser.name?.isNotEmpty == true)
                        _buildInfoRow('Name', currentUser.name!),
                      if (currentUser.phone?.isNotEmpty == true)
                        _buildInfoRow('Phone', currentUser.phone!),
                    
                    ] else ...[
                      Text(
                        'No user data available',
                        style: AppTextStyles.bodyLarge,
                      ),
                    ],
                  ],
                ),
              ),

              SizedBox(height: 32.h),

              // Logout Button
              AppButton(
                variant: AppButtonVariant.outline,
                label: 'Logout',
                onPressed: () => _handleLogout(ref),
                isLoading: authState.logoutResponse.isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80.w,
          child: Text(
            '$label:',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textBody,
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(child: Text(value, style: AppTextStyles.bodyMedium)),
      ],
    );
  }

  Future<void> _handleLogout(WidgetRef ref) async {
    await ref.read(authNotifierProvider.notifier).logout();
  }
}
