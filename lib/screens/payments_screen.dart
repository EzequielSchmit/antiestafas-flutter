import 'package:antiestafas_client/model/payment.dart';
import 'package:antiestafas_client/services/api_service.dart';
import 'package:antiestafas_client/widgets/payment_card.dart';
import 'package:flutter/material.dart';

class PaymentsScreen extends StatefulWidget {
  const PaymentsScreen({super.key,});


  @override
  State<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends State<PaymentsScreen> {

  final _textController = TextEditingController();
  bool _cargando = false;
  List<Payment> _pagos = [];

  void _handleUpdateButtonPressed() async {
    
    setState(() {
      _cargando = true;
    });
    try {
      final nuevosPagos = await ApiService().getUltimosPagos();

      setState(() {
        _pagos = nuevosPagos;
        _cargando = false;
      });

    } catch (e) {
      setState(() {
        _cargando = false;
      });
      
      if (!mounted){
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error al actualizar."))
      );
    }
  }

  void _handleCloseButtonPressed() async {
    
    setState(() {
      _pagos = [];
    });

    Navigator.pushReplacementNamed(context, '/');

  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.secondary,
      appBar: AppBar(
        backgroundColor: colors.primary,
        surfaceTintColor: colors.secondary,
        toolbarHeight: 90,
        title: Text("Ultimos pagos", style: TextStyle(color: colors.onPrimary, fontWeight: FontWeight.bold, fontSize: 28),),
        actions: [
          IconButton(
            onPressed: _handleCloseButtonPressed,
            icon: Icon(Icons.logout, color: colors.onPrimary,),
          ),
          SizedBox(width: 15,)
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: _handleUpdateButtonPressed,
              child: _cargando
                ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                : Text("Actualizar")
            ),
            SizedBox(height: 20,),
            for (Payment pago in _pagos)
              PaymentCard(pago: pago)
            
          ],
        ),
      ),
    );
  }
}