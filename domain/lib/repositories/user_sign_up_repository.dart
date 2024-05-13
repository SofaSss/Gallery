//в domain слое определяем фунции, которые будем реализовывать в дата слое
part of '../domain.dart';

abstract class UserSignUpRepository{
  Future<UserSignUpModel> signUp();


}