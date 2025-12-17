import 'package:flutter/material.dart';

class Categories extends StatelessWidget {
  final produits = [
    {
      "name": "Velo trycicle pour enfant ",
      "price": "10 000 FCFA",
      "image": "assets/images/b.jpg",
    },
    {
      "name": "Velo trycicle pour enfant ",
      "price": "15 500 FCFA",
      "image": "assets/images/b.jpg",
    },
    {
      "name": "Velo trycicle pour enfant ",
      "price": "22 000 FCFA",
      "image": "assets/images/b.jpg",
    },
    {
      "name": "Velo trycicle pour enfant ",
      "price": "8 900 FCFA",
      "image": "assets/images/b.jpg",
    },
    {
      "name": "Velo trycicle pour enfant ",
      "price": "10 000 FCFA",
      "image": "assets/images/b.jpg",
    },
    {
      "name": "Velo trycicle pour enfant ",
      "price": "10 000 FCFA",
      "image": "assets/images/b.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5), // ✔ Fond gris clair comme Jumia

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),

        title: Container(
          height: 40,
          child: TextField(
            decoration: InputDecoration(
              hintText: "Recherche sur Jumia",
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Color(0xFFE0E0E0),
              contentPadding: EdgeInsets.symmetric(vertical: 0),
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10.0),

        child: GridView.builder(
          itemCount: produits.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,

            /// ✔ Ratio parfait comme Jumia
            childAspectRatio: 0.68,
          ),
          itemBuilder: (context, index) {
            final produit = produits[index];
            
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ---------- IMAGE REDIMENSIONNÉE CORRECTEMENT ------------
                  SizedBox(
                    height: 120, // ✔ taille maîtrisée comme Jumia
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                      child: Image.asset(produit["image"]!, fit: BoxFit.contain),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      produit["name"]!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      produit["price"]!,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                  ),

                  SizedBox(height: 8),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
