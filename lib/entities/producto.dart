// entities/producto.dart
class Product {
  List<String> nombres;
  List<String> descripciones;
  List<double> precios;

  Product({
    required this.nombres,
    required this.descripciones,
    required this.precios,
  });

  List<double> analizarProductos() {
    if (precios.isEmpty) return [0.0, 0.0, 0.0];
    double suma = 0;
    double caro = precios.first;
    double barato = precios.first;

    for (var p in precios) {
      suma += p;
      if (p > caro) caro = p;
      if (p < barato) barato = p;
    }
    double promedio = suma / precios.length;
    return [barato, caro, promedio];
  }
}
