import 'package:antiestafas_client/model/payment.dart';
import 'package:flutter/material.dart';

class PaymentCard extends StatelessWidget {
  final Payment pago;
  const PaymentCard({super.key, required this.pago});

  @override
  Widget build(BuildContext context) {
    final colors = ColorScheme.of(context);
    // return Text("${pago.referenciaComprobante} ${pago.getFechaString()} - ${pago.monto}");
    final String ref = pago.referenciaComprobante;
    return Padding(
      // width: double.infinity,
      // height: 30,
      padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(pago.getFechaString()),
              Text(pago.getMontoString()),
            ],
          ),
          Text(
            "Referencia de comprobante: ${ref != "Sin referencia" ? "..." : ""}$ref",
            style: TextStyle(
              color: colors.onSecondary.withAlpha(120),
            ),
          ),
        ],
      ),
    );
  }
}