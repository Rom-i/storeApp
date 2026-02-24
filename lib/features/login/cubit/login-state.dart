abstract class LoginStates {}

class InitialState extends LoginStates {}
class LoginLoadingState extends LoginStates{}
class LoginSuccessState extends LoginStates{
  final String token;
  LoginSuccessState({required this.token});

}
class LoginFaildState extends LoginStates{
  final String errMsg;
  LoginFaildState({required this.errMsg});
}
