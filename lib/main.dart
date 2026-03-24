import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const FlashcardsScreen(),
    );
  }
}

class FlashcardsScreen extends StatelessWidget {
  const FlashcardsScreen({super.key});

  final List<Map<String, dynamic>> items = const [
    {"titulo": "Libros", "subtitulo": "Estudia diversos libros", "estrellas": 5, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/Captura3.PNG"},
    {"titulo": "Letras", "subtitulo": "Estudio del abecedario", "estrellas": 3, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/Captura4.PNG"},
    {"titulo": "Verbos", "subtitulo": "Estudia verbos", "estrellas": 4, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/Captura5.PNG"},
    {"titulo": "Oraciones", "subtitulo": "Diversas oraciones", "estrellas": 5, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/Captura6.PNG"},
    {"titulo": "Elementos", "subtitulo": "Cosas cotidianas", "estrellas": 2, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/bag.PNG"},
    {"titulo": "Carros", "subtitulo": "Para estudiar los carros", "estrellas": 5, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/car.PNG"},
    {"titulo": "Geografía", "subtitulo": "Para examenes de geografía", "estrellas": 5, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/earth.PNG"},
    {"titulo": "Verduras", "subtitulo": "Estudio nutrición", "estrellas": 3, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/verduras.PNG"},
    {"titulo": "Drinks", "subtitulo": "Pedir en inglés", "estrellas": 3, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/drink.PNG"},
    {"titulo": "Fruits", "subtitulo": "Estudia frutas inglés", "estrellas": 3, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/manzana.PNG"},
    {"titulo": "Quimica", "subtitulo": "Para estudiar quimica", "estrellas": 5, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/qu.PNG"},
    {"titulo": "Animals", "subtitulo": "Animales en inglés", "estrellas": 5, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/pato.PNG"},
    {"titulo": "Furniture", "subtitulo": "Muebles en inglés", "estrellas": 4, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/fu.PNG"},
    {"titulo": "Spiderman", "subtitulo": "Fans de Spiderman", "estrellas": 5, "img": "https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/spiterman.PNG"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Flashcards Estudio",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF333333),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          // 0.6 da espacio suficiente para textos de 25 y 20 sin errores
          childAspectRatio: 1.8, 
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                  child: Image.network(
                    items[index]['img'],
                    height: 120,
                    width: double.infinity,
                    // CAMBIO AQUÍ: 'contain' muestra la imagen completa
                    fit: BoxFit.contain, 
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        items[index]['titulo'],
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        items[index]['subtitulo'],
                        style: const TextStyle(color: Colors.grey, fontSize: 20),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: List.generate(5, (starIndex) {
                          return Icon(
                            Icons.star,
                            size: 24,
                            color: starIndex < items[index]['estrellas']
                                ? Colors.amber
                                : Colors.grey.shade300,
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}