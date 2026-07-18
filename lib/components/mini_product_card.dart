import 'package:flutter/material.dart';

class MiniProductCard extends StatelessWidget {
  final String name;
  final String tagline;
  final String price;
  final String imageUrl;
  final VoidCallback? onRemove;

  const MiniProductCard({
    super.key,
    required this.name,
    required this.tagline,
    required this.price,
    required this.imageUrl,
    this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow( 
                color: Colors.black26,
                blurRadius: 10,
                offset: const Offset(0, 6), // changes position of shadow
              ),
            ],
        ),

          child: Row(children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(imageUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              
                Text(
                  tagline,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.normal,
                  ),
                ),

                Text(
                  price,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4F5D75),
                  ),
                ),
              
              
              ],
              
              ),
            ),

            IconButton(
              icon: Icon(Icons.highlight_remove), 
              color: Color(0xFF4F5D75),
              onPressed: onRemove,
            ),


          ],)

        )
      );
  }
}