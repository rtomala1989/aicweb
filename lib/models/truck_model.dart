class TruckModel {
  final int id;
  final String sucursal;
  final String marca;
  final String modelo;
  final String placa;
  final String color;
  final String tipo;
  final String estado;
  final String razonSocial;
  final String tipoIdentificacion;
  final String identificacion;

  TruckModel({
    required this.id,
    required this.sucursal,
    required this.marca,
    required this.modelo,
    required this.placa,
    required this.color,
    required this.tipo,
    required this.estado,
    required this.razonSocial,
    required this.tipoIdentificacion,
    required this.identificacion,
  });

  factory TruckModel.fromJson(Map<String, dynamic> json) => TruckModel(
    id: json['id'],
    sucursal: json['sucursal'],
    marca: json['marca'],
    modelo: json['modelo'],
    placa: json['placa'],
    color: json['color'],
    tipo: json['tipo'],
    estado: json['estado'],
    razonSocial: json['razon_social'],
    tipoIdentificacion: json['tipo_ident'],
    identificacion: json['identificacion'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'sucursal': sucursal,
    'marca': marca,
    'modelo': modelo,
    'placa': placa,
    'color': color,
    'tipo': tipo,
    'estado': estado,
    'razon_social': razonSocial,
    'tipo_ident': tipoIdentificacion,
    'identificacion': identificacion,
  };
}
