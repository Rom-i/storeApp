import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key,
  required this.thumbnail,
  required this.title,
  required this.description,
  required this.price,
  required this.id,
  });
  final String thumbnail;
  final String title;
  final String description;
  final double price ;
  final int id;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
          color: Color.fromARGB(255, 233, 133, 191),
          blurRadius: 6,
          offset: Offset(0, 4)
        )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          Text('$id'),
          ClipRect(
            child: Image.network(
              thumbnail,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 10,bottom: 10),
            child: Text(title,
            maxLines: 2,
            style: TextStyle(
              fontSize: 14,
              color: Colors.purple,
              fontWeight: FontWeight.bold,
              overflow: TextOverflow.ellipsis,
            )
            ),
          ),

          Text(description,
          maxLines: 2,
          style: TextStyle(
            fontSize: 12,
            color: Colors.black54,
            overflow: TextOverflow.ellipsis,
          )
          ),

          Padding(
            padding: const EdgeInsets.only(top: 10,bottom: 10),
            child: Text(
              '\$$price',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            )
            ),
          ),
        ],
      ),
    );
  }
}