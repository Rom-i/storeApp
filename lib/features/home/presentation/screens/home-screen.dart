import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/home/presentation/cubit/prodcut-state.dart';
import 'package:store_app/features/home/presentation/cubit/product-cubit.dart';
import 'package:store_app/features/home/presentation/screens/widgets/product-item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
       create: (context) {
        return ProductCubit(Dio())..getProducts();
        },
      child: BlocConsumer<ProductCubit, ProductStates>(
        listener: (context, state) {},
        builder: (context, state) {
          //final cubit = BlocProvider.of<ProductCubit>(context);
          return Scaffold(
            body: SafeArea(

              child: 

              state is ProductLoadingState  ? Center(child: CircularProgressIndicator())
            :  
            state is ProductFaildState ? Center(child: Text(state.errMsg))
            :
            state is ProductSuccessState ? 
            state.products.isEmpty? Center(child: Text('No products'))
            :

              
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Expanded(
                      child: GridView.builder(
                        itemCount:state.products.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount
                      (crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 15,
                      mainAxisExtent: 350,
                      
                      ),
                       itemBuilder: (context, index){
                        return ProductItem(
                          thumbnail: state.products[index].thumbnail ?? 'https://encrypted-tbn0.gstatic.com/shopping?q=tbn:ANd9GcSGd52gfYqIaBUnaoIfh9qYEVkT94yTgXyVcaLLV-RYCvbHbTXAhpYlKirpH4x8DkTAZJMCBo0e5PFFMAlmAeHbxr6lq2blTEzP3jomqR_BL4ioewB8WbaHMreDaMepZV4FVuKXWUs&usqp=CAc',
                          title: state.products[index].title??'No title', 
                          description: state.products[index].description??'No description', 
                          price: state.products[index].price?? 0.0,
                          id: state.products[index].id?? 0,
                          );
                       },
                       ),
                    ),
                  ],
                ),
              ):SizedBox()
            ),
        );
        },
      ),
    );
  }
}