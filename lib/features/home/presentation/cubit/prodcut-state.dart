import 'package:store_app/features/home/data/models/product-model.dart';

abstract class ProductStates{}
class ProductInitial extends ProductStates{}
class ProductLoadingState extends ProductStates{}
class ProductFaildState extends ProductStates{
  final String errMsg;
  ProductFaildState({required this.errMsg});
}
class ProductSuccessState extends ProductStates{
  List<ProductModel>products=[];
  ProductSuccessState({required this.products});

}