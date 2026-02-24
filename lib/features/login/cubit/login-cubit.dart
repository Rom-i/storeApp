import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store_app/features/login/cubit/login-state.dart';

class LoginCubit extends Cubit<LoginStates>{
  LoginCubit(this.dio) : super(InitialState());
  final Dio dio;
  Future<void> login(

    {required String username, required String password}
    ) 
    async {
      emit(LoginLoadingState());
    try {
      final res = await dio.post(
        'https://dummyjson.com/auth/login',
      data: {
        'username': username,
        'password': password,
      },
      options :Options(
          headers: {'Content-Type': 'application/json',}
        ),
      );
      if (res.statusCode == 200) {
        final prefs = await SharedPreferences.getInstance();
        emit(LoginSuccessState(token: res.data['accessToken']));
        //await prefs.setString('token', res.data['accessToken']);
        //emit(LoginSuccessState()); 
      }else{
        emit(LoginFaildState(errMsg:'error'));
      }
    }
    catch (e) {
    emit(LoginFaildState(errMsg:e.toString()));
    }
    }
}