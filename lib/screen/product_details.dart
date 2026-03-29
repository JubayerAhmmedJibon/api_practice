import 'package:api_practice/services/api_endpoint.dart';
import 'package:api_practice/services/api_services.dart';
import 'package:flutter/material.dart';

class ProductDetails extends StatelessWidget {
  final String id;
  const ProductDetails({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product details'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: FutureBuilder(
          future: ApiServices.getSingleProduct(id),
          builder: (context, asyncSnapshot) {
            if(asyncSnapshot.connectionState == ConnectionState.waiting){
              return Center(child: CircularProgressIndicator(),);
            }
            /// 2️⃣ Error State
            if (asyncSnapshot.hasError) {
              return Center(child: Text("Something went wrong"));
            }

            /// 3️⃣ No Data / Empty Data
            if (!asyncSnapshot.hasData ) {
              return Center(child: Text("No Data Found"));
            }
              print(asyncSnapshot.data);
              final product = asyncSnapshot.data!;
              return Column(
                children: [
                  Image.network(product.images[0]),
                  Text(product.title,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                  Text(product.description),
                  Text(product.category.name)
                ],
              );
            }
        ),
      ),
    );
  }
}
