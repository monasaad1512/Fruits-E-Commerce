import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_e_commerce/Features/auth/domain/repos/auth_repo.dart';
import 'package:fruits_e_commerce/Features/auth/presentation/cubits/signin_cubit/signin_cubit.dart';
import 'package:fruits_e_commerce/Features/auth/presentation/views/widgets/signin_view_body.dart';
import 'package:fruits_e_commerce/Features/home/presentation/views/home_view.dart';
import 'package:fruits_e_commerce/core/helper_functions/build_error_bar.dart';
import 'package:fruits_e_commerce/core/services/get_it_service.dart';
import 'package:fruits_e_commerce/core/widgets/custome_app_bar.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SigninView extends StatelessWidget {
  const SigninView({super.key});

  static const routeName = 'login';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SigninCubit(getIt.get<AuthRepo>()),
      child: Scaffold(
        appBar: buildAppBar(context, title: 'تسجيل دخول'),
        body: Builder(
          builder: (context) {
            return BlocConsumer<SigninCubit, SigninState>(
              listener: (context, state) {
                if (state is SigninSuccess) {
                  Navigator.pushNamed(context, HomeView.routeName);
                }
                if (state is SigninFailure) {
                  buildErrorBar(context, state.message);
                }
              },
              builder: (context, state) {
                return ModalProgressHUD(
                  inAsyncCall: state is SigninLoading ? true : false,
                  child: SigninViewBody(),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
