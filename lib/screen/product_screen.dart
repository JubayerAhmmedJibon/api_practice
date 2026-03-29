import 'dart:convert';

import 'package:api_practice/model/prodduct_model.dart';
import 'package:api_practice/screen/product_details.dart';
import 'package:api_practice/services/api_services.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  // List<ProductModel> productList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Products')),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  // getData();
                });
              },
              child: Text('get data'),
            ),
            Expanded(
              child: FutureBuilder<List<ProductModel>>(
                future: ApiServices.getData(),
                builder: (context, asyncSnapshot) {

                  /// 1️⃣ Loading State (first build)
                  if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }

                  /// 2️⃣ Error State
                  if (asyncSnapshot.hasError) {
                    return Center(child: Text("Something went wrong"));
                  }

                  /// 3️⃣ No Data / Empty Data
                  if (!asyncSnapshot.hasData || asyncSnapshot.data!.isEmpty) {
                    return Center(child: Text("No Data Found"));
                  }

                  /// 4️⃣ Safe to use data now
                  final productList = asyncSnapshot.data!;

                  return ListView.builder(
                    itemCount: productList.length,
                    itemBuilder: (context, index) {
                      final product = productList[index];

                      return ListTile(
                        onTap: () {
                          Navigator.push(context,MaterialPageRoute(builder: (context) => ProductDetails(id: product.id.toString()),));
                        },
                        // Leading image (optional)
                        leading: SizedBox(
                          width: 45,
                          height: 45,
                          child: FadeInImage.assetNetwork(
                            placeholder: 'assets/images/placeholder.png',
                            image: product.images[0],
                            fit: BoxFit.cover,
                          ),
                        ),

                        title: Text(product.title),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text('Category: ${product.category.slug}')
                          ],
                        )
                      );
                    },
                  );
                },
              ),

            ),
          ],
        ),
      ),
    );
  }
}
