import 'package:flutter/material.dart';
import 'package:store_app/components/mini_product_card.dart';
import 'package:store_app/models/product_model.dart';

class CartScreen extends StatefulWidget {
  final List<Data> products;
  final Set<int> cartIds;

  const CartScreen({
    super.key,
    required this.products,
    required this.cartIds,});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final cartProducts = widget.products.where(
      (element) => widget.cartIds.contains(element.id)
      ).toList();


    return Scaffold(
      backgroundColor: Color(0xFFF0F8FF),
      appBar: AppBar(
        title: Text("Cart"),
        backgroundColor: Color(0xFFF0F8FF),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: cartProducts.isEmpty ? 

              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.shopping_bag_outlined, size: 64, color: Color(0xFF4F5D75)),

                    SizedBox(height: 20,),

                    Text("Your cart is empty.", style: TextStyle(fontSize: 16, color: Color(0xFF4F5D75)),),

                    SizedBox(height: 10,),

                    Text("Add items to start shopping.", style: TextStyle(fontSize: 12, color: Color(0xFF4F5D75)),)
                  ],
                ),
              )


            :  ListView.builder(
                itemCount: cartProducts.length,
                itemBuilder: (context, index) {
                  final product = cartProducts[index];

                  return MiniProductCard(
                    name: product.name ?? "", 
                    tagline: product.tagline ?? "", 
                    price: product.price ?? "", 
                    imageUrl: product.image ?? "",
                    onRemove: () {
                      setState(() {
                        widget.cartIds.remove(product.id);
                      });
                    },
                    );
                },
              )
            ),

            SizedBox(height: 20,),

            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(0xFFE6EEF5),
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline,color: Colors.grey.shade500,),

                  SizedBox(width: 8,),

                  Expanded(
                    child: Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Cras commodo vitae risus a porta. Nunc condimentum nisi eros, ac congue est varius nec.",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20,),

            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF4F5D75),
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(99),
                )
              ), 
              child: Text(
                "Checkout",
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              )
            )
          ],
        ),
      )


    );
  }
}