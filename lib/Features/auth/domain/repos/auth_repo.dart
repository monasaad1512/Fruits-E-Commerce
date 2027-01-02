import 'package:dartz/dartz.dart';
import 'package:fruits_e_commerce/Features/auth/domain/entites/user_entity.dart';
import 'package:fruits_e_commerce/core/errors/failures.dart';

abstract class AuthRepo {
  Future<Either<Failure, UserEntity>> createUserWithEmailAndPassword(
    String email,
    String password,
    String name,
  );
  Future<Either<Failure, UserEntity>> signinUserWithEmailAndPassword(
    String email,
    String password,
  );

  Future<Either<Failure, UserEntity>> signinWithGoogle();

  Future<Either<Failure, UserEntity>> signinWithFacebook();
  Future addUserData({required UserEntity user});
  Future<UserEntity> getUserData({required String uid});
}
