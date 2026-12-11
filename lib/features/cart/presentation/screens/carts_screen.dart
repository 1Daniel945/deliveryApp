import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/presentation/widgets/button_widget1.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartsScreen extends ConsumerWidget {
  const CartsScreen({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Color(0xFF141315),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'Mis carritos',
              style: TextStyle(
                fontSize: 18,
                fontWeight: .bold,
              ),
            ),
            Text(
              'Tienes 3 carritos activos',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
          ],
        ),
        elevation: 0.5,
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: .max,
          children: [
            Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: .circular(12),
                border: Border.all(color: AppColors.border),
                color: Color(0xFF1B1A1D),
              ),
              child: Row(
                spacing: 16,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: AppColors.optional,
                  ),
                  Flexible(
                    child: Text(
                      'Solo puedes procesar el pago de un restaurante a la vez.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: .circular(12),
                border: Border.all(color: AppColors.border),
                color: Color(0xFF1B1A1D),
                boxShadow: [
                  
                ],
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Row(
                    mainAxisAlignment: .start,
                    spacing: 10,
                    children: [
                      ClipOval(
                        child: Image.network(
                          'https://i.ibb.co/Dfxk0hJx/Logo-Ditotinos.png',
                          width: 60,
                          height: 60,
                          fit: .cover,
                          cacheHeight: 180,
                          cacheWidth: 180,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 60,
                              height: 60,
                              color: const Color(0xFF1E1E1E),
                              alignment: .center,
                              child: const Icon(Icons.storefront, color: Colors.amberAccent,),
                            );
                          },
                        ),
                      ),
                      Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'DiTotinos Restaurant',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: .bold,
                            ),
                            maxLines: 1,
                            overflow: .ellipsis,
                          ),
                          Row(
                            spacing: 4,
                            children: [
                              Icon(
                                Icons.access_time_rounded, 
                                color: Colors.white70,
                              ),
                              Text(
                                'Entrega estimada: 25 - 35 min',
                                style: TextStyle(
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),                     
                      IconButton(
                        splashRadius: 2.0,
                        highlightColor: Colors.red,
                        onPressed: (){

                        }, 
                        icon: Icon(Icons.delete_outline_rounded)
                      ),
                    ],
                  ),
                  const SizedBox(height: 8,),
                  Text(
                    '• Listo para ordenar',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: .bold,
                    ),
                    textAlign: .start,
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Divider(
                    color: Color(0xFF2B2A2D),
                  ),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        'N productos • Subtotal', 
                        style: TextStyle(
                          fontSize: 16, 
                          fontWeight: .bold,
                        ),
                      ),
                      Text(
                        '\$42.50MXN',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: .bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8,),
                  ButtonWidget1(
                    title: 'Continuar con el pedido', 
                    icon: Icon(Icons.arrow_forward), 
                    color: AppColors.primary, 
                    colorIcon: Colors.black, 
                    onTap: () {

                    }
                  ),
                  const SizedBox(height: 8,),
                  IconButton(
                    highlightColor: const Color(0xFFFFE082),
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Color(0xFF262930),),
                      iconColor: WidgetStatePropertyAll(Colors.white70,),
                      shape: WidgetStatePropertyAll(ContinuousRectangleBorder(borderRadius: .circular(12))),
                      padding: WidgetStatePropertyAll(.all(15)),
                    ),
                    onPressed: () {

                    },
                    icon: Row(
                      spacing: 4,
                      mainAxisAlignment: .center,
                      children: [
                        Icon(Icons.arrow_back),
                        Text(
                          'Ver restaurante',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                            fontWeight: .bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}