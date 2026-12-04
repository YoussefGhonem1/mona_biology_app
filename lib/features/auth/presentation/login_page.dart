import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mona_biology_app/core/router/app_routes.dart';
import 'package:mona_biology_app/core/theme/app_palette.dart';
import 'package:mona_biology_app/core/theme/app_spacing.dart';
import 'package:mona_biology_app/core/widgets/widgets.dart';
import 'package:mona_biology_app/features/auth/auth_strings.dart';
import 'package:mona_biology_app/features/auth/presentation/login_cubit.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _mobile = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _mobile.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    unawaited(
      context.read<LoginCubit>().submit(
        mobile: _mobile.text,
        password: _password.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final p = context.palette;
    const gap = SizedBox(height: AppSpacing.lg);

    return BlocConsumer<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == LoginStatus.success,
      listener: (context, state) => context.go(AppRoutes.home),
      builder: (context, state) {
        final submitting = state.status == LoginStatus.submitting;
        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.pageMargin),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: AppSpacing.xl),
                  const Align(child: AppLogo()),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    AuthStrings.loginTitle,
                    style: text.displayMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    AuthStrings.loginSubtitle,
                    style: text.bodyMedium?.copyWith(color: p.textSecondary),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  if (state.failure case final failure?) ...[
                    AppBanner(message: failure.message, tone: AppTone.danger),
                    gap,
                  ],
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AppTextField(
                          label: AuthStrings.mobileLabel,
                          hint: AuthStrings.mobileHint,
                          controller: _mobile,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                          textDirection: TextDirection.ltr,
                          errorText: state.mobileError,
                          enabled: !submitting,
                        ),
                        gap,
                        AppTextField(
                          label: AuthStrings.passwordLabel,
                          controller: _password,
                          obscureText: true,
                          textInputAction: TextInputAction.done,
                          errorText: state.passwordError,
                          enabled: !submitting,
                        ),
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: AppButton(
                            label: AuthStrings.forgotPassword,
                            variant: AppButtonVariant.text,
                            expand: false,
                            onPressed: submitting
                                ? null
                                : () => context.push(AppRoutes.forgotPassword),
                          ),
                        ),
                        AppButton(
                          label: AuthStrings.loginButton,
                          isLoading: submitting,
                          onPressed: _submit,
                        ),
                      ],
                    ),
                  ),
                  gap,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AuthStrings.noAccount,
                        style: text.bodyMedium?.copyWith(
                          color: p.textSecondary,
                        ),
                      ),
                      AppButton(
                        label: AuthStrings.createAccount,
                        variant: AppButtonVariant.text,
                        expand: false,
                        onPressed: submitting
                            ? null
                            : () => context.push(AppRoutes.register),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
