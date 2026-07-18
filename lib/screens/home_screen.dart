import 'package:store_app/components/product_card.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/screens/cart_screen.dart';
import 'package:store_app/screens/product_detail_screen.dart';
import 'package:store_app/services/api_service.dart';
import 'package:store_app/services/local_storage_service.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final LocalStorageService lsService = LocalStorageService();
  String name = "";
  final ApiService apiService = ApiService();
  List<Data> allProducts = [];
  bool isLoading = false;
  String errorMessage = "";
  Set<int> cartIds = {};

  Future<void> loadUserName() async {
    final data = await lsService.getData();
    setState(() {
      name = data;
    });
  }

  Future<void> loadProducts() async {
    try {
      setState(() {
        isLoading = true;
      });
      
      final productData = await apiService.fetchProducts();

      setState(() {
        allProducts = productData.data ?? [];
      });
    } catch (e) {
      errorMessage = "Something went wrong.";
    } finally {
      isLoading = false;
    }
  }

  @override
  void initState() {
    loadUserName();
    loadProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF0F8FF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Welcome, $name",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),),

                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (context) => CartScreen(
                          products: allProducts, 
                          cartIds: cartIds),
                          )
                        );
                    }, 
                    icon: Icon(Icons.shopping_bag_outlined),
                    iconSize: 32,)
                ],
              ),

              Text("Discover products you'll love ♡︎",
              style: TextStyle(fontSize: 16, color: Colors.grey.shade500),),

              SizedBox(height: 16,),

              TextField(
                decoration: InputDecoration(
                  hintText: "Search products",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  prefixIcon: Icon(Icons.search),
                ),
              ),

              SizedBox(height: 16,),

              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(12),
                child: Image.network(
                  "https://cdn.scenesku.com/resources/holiday_general_ecommerce_hero_banner_beauty_fashion_tech.webp?w=2000",
                  width: double.infinity,
                  height: 120,
                  fit: BoxFit.fitWidth,
                  ),
              ),

              SizedBox(height: 16,),

              if(isLoading == true)
                Center(child: CircularProgressIndicator(),)
              else if (errorMessage.isNotEmpty)
                Center(child: Text(errorMessage),)
              else
                Expanded(
                  child: GridView.builder(
                    itemCount: allProducts.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.7,
                    ), 
                    itemBuilder: (context, index) {
                      final product = allProducts[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context, 
                            MaterialPageRoute(
                              builder: (context) => ProductDetailScreen(
                                product: product, 
                                cartIds: cartIds
                              ),
                            )
                          );
                        },
                        child: ProductCard(product: product),
                        );  
                    },
                  ),
                ),





            ],
          ),
        ),
      )
    );
  }
}