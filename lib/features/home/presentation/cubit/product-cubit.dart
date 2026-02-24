import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/home/data/models/product-model.dart';
import 'package:store_app/features/home/presentation/cubit/prodcut-state.dart';

class ProductCubit extends Cubit<ProductStates>{
  ProductCubit(this.dio) : super(ProductInitial());
  final Dio dio;
  List <ProductModel>products=[];

  Future<void>getProducts() async{
    emit(ProductLoadingState());
    try{
      final res = await dio.get('https://dummyjson.com/products');

      if(res.statusCode == 200){
        products=[];
      for (var product in res.data['products']){
      products.add(ProductModel.fromJson(product));
    }
    emit(ProductSuccessState(products:products));
      }
      else{
        emit(ProductFaildState(errMsg:'error'));
      }
  }
  catch(e){
    emit(ProductFaildState(errMsg:e.toString()));
  }

  }

}