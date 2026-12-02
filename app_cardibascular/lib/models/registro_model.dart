/// Una variable que influyó en el resultado (SHAP).
class FactorModel {
  final String variable;
  final String etiqueta;
  final String direccion; // aumenta | disminuye
  final double impacto;

  FactorModel({
    required this.variable,
    required this.etiqueta,
    required this.direccion,
    required this.impacto,
  });

  static const nombres = {
    'age': 'Edad',
    'sex': 'Sexo',
    'cp': 'Dolor torácico',
    'trestbps': 'Presión en reposo',
    'chol': 'Colesterol',
    'fbs': 'Glucosa en ayunas',
    'thalach': 'Frecuencia cardíaca máx.',
    'exang': 'Angina por ejercicio',
  };

  bool get aumenta => direccion == 'aumenta';

  Map<String, dynamic> paraConsejos() => {'variable': variable, 'direccion': direccion};

  factory FactorModel.fromJson(Map<String, dynamic> j) => FactorModel(
        variable: '${j['variable']}',
        etiqueta: '${j['etiqueta'] ?? nombres[j['variable']] ?? j['variable']}',
        direccion: '${j['direccion']}',
        impacto: ((j['impacto'] ?? j['valor_shap'] ?? 0) as num).toDouble(),
      );
}

/// Una evaluación (chequeo + resultado).
class RegistroModel {
  final String id;
  final DateTime fecha;
  final double probabilidad; // 0..1
  final String categoria; // bajo | moderado | elevado
  final List<FactorModel> factores;

  RegistroModel({
    required this.id,
    required this.fecha,
    required this.probabilidad,
    required this.categoria,
    required this.factores,
  });

  int get porcentaje => (probabilidad * 100).round();

  factory RegistroModel.fromJson(Map<String, dynamic> raw) {
    final j = raw['evaluacion'] is Map ? Map<String, dynamic>.from(raw['evaluacion']) : raw;
    return RegistroModel(
      id: '${j['id'] ?? ''}',
      fecha: DateTime.tryParse('${j['creado_en'] ?? j['fecha'] ?? ''}')?.toLocal() ??
          DateTime.now(),
      probabilidad: ((j['probabilidad'] ?? j['probability'] ?? 0) as num).toDouble(),
      categoria: '${j['categoria'] ?? ''}',
      factores: ((j['factores'] as List?) ?? [])
          .map((e) => FactorModel.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }
}

class ConsejoModel {
  final String area;
  final String texto;
  ConsejoModel(this.area, this.texto);
}
