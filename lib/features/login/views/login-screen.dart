import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store_app/core/routing/routes.dart';
import 'package:store_app/features/login/cubit/login-cubit.dart';
import 'package:store_app/features/login/cubit/login-state.dart';
import 'package:store_app/features/login/widgets/custom-button.dart';
import 'package:store_app/features/login/widgets/customformfield.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final loginformKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).unfocus();
      },
      child: BlocProvider(
        create: (context) { 
          return LoginCubit(Dio());
          },
        child: BlocConsumer<LoginCubit, LoginStates>(
          listener: (context, state) async {
            if (state is LoginSuccessState){
              print('success');
              Navigator.pushNamed(context,Routes.homescreen);
              final pref = await SharedPreferences.getInstance();
              await pref.setString('token', state.token);
            }
            if (state is LoginFaildState){
              print(state.errMsg.toString());
            }
          },
          builder: (context, state) {
            return Scaffold(
            body: Padding(
              padding: const EdgeInsets.only(right:15.0,left: 15.0),
              child: Form(
                key: loginformKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 100,
                      width: 100,
                      child: Image.asset('assets/images/logostore.png',)
                      ), 
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20,top: 20),
                      child: const Text('Login',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple,
                      ),
                      ),
                    ),
                    CustomTextFormField(
                      controller:usernameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your username';
                        }
                        return null;
                      },
                      label: const Text('Username'),
                      //prefixIcon: const Icon(Icons.email),
                      //keyboardType: TextInputType.emailAddress,
                      ),
                    const SizedBox(
                      height: 20,
                    ),
                    CustomTextFormField(
                      controller: passwordController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                      label: const Text('Password'),
                      prefixIcon: const Icon(Icons.password),
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: true,
                      ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20,bottom: 20),
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: const Text('Forget your password?',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 15,
                        ),
                        )
                        ),
                    ),

                    state is LoginLoadingState ?
                    Center(child: CircularProgressIndicator(),)
                       
                    : CustomButton(
                      text: 'Login',
                      onPressed: (){
                        if(loginformKey.currentState!.validate()){
                          context.read<LoginCubit>().login(
                            username: usernameController.text,
                            password: passwordController.text,);
                      }
                      }
                    ),
                    const SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                      const Text('Didn\'t have an account?',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      ),
                      const SizedBox(width: 10,),
                      TextButton(onPressed: (){},
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                      ),
                      child: const Text('Sign up',
                      style: TextStyle(
                        //fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple,
                      )
                      ),
                      ),
                    ],
                    ),
                  ],
                ),
              ),
            ),
          );
          }

        ),
      ),
    );
  }
}