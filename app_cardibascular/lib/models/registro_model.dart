class RegistroModel {
  final String id;
  final String nombre;
  final double monto;
  final DateTime fecha;
  final bool cumplido;

  RegistroModel({
    required this.id,
    required this.nombre,
    required this.monto,
    required this.fecha,
    this.cumplido = true,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'nombre': nombre,
        'monto': monto,
        'fecha': fecha.toIso8601String(),
        'cumplido': cumplido,
      };

  factory RegistroModel.fromJson(Map<String, dynamic> j) => RegistroModel(
        id: j['id'],
        nombre: j['nombre'],
        monto: (j['monto'] as num).toDouble(),
        fecha: DateTime.parse(j['fecha']),
        cumplido: j['cumplido'] ?? true,
      );
}
