import "package:intl/intl.dart";

class Payment {

  final String id;
  final double monto;
  final DateTime fecha;
  final String tipoOperacion;
  final String infoDePagador;
  final String referenciaComprobante;
  final bool esMovimientoSaliente;

  Payment({required this.id, required this.monto, required this.fecha, required this.tipoOperacion, required this.infoDePagador, required this.referenciaComprobante, required this.esMovimientoSaliente});

  factory Payment.fromJson(Map<String,dynamic> json) {
    DateTime fecha = DateTime.parse(json["fecha"].toString()).toLocal();
    return Payment(
      id: json["id"].toString(),
      monto: json["monto"].toDouble(),
      fecha: fecha,
      tipoOperacion: json["tipoOperacion"].toString(), 
      infoDePagador: json["infoDePagador"].toString(), 
      referenciaComprobante: json["referenciaComprobante"].toString(),
      esMovimientoSaliente: json["esMovimientoSaliente"] == "true",
    );
  }

  String getFechaString() {
    DateFormat formateadorCorto = DateFormat("dd/MM/yyyy");
    return formateadorCorto.format(fecha);
  }

  String getMontoString() {
    String signo = esMovimientoSaliente ? "-" : "+";
    
    return "$signo \$ ${NumberFormat('#,##0.00', 'es_ES').format(monto)}";
  }
}