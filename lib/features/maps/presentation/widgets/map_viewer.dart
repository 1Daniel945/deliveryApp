import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

class Mapviewer extends ConsumerStatefulWidget {
  const Mapviewer({super.key});

  @override
  ConsumerState<Mapviewer> createState() => _MapviewerState();
}

class _MapviewerState extends ConsumerState<Mapviewer> {
  MapboxMap? _mapboxMap;
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final sheetHeight = screenHeight * 0.44; 
    return Scaffold(
      body: Stack(
        children: [
          MapWidget(
            key: const ValueKey('mapWidget'),
            styleUri: 'mapbox://styles/daniel945/cmwlwvfhs00dj01s3hker75ia',
            onMapCreated: (MapboxMap controller) async {
              _mapboxMap = controller;
              await controller.logo.updateSettings(
                LogoSettings(
                  enabled: true,
                  position: OrnamentPosition.BOTTOM_LEFT,
                  marginLeft: 16,
                  marginBottom: sheetHeight,
                ),
              );
              _moverCameraInitial();
            },
          ),
        ],
      ),
    );
  }

  Future<void> _moverCameraInitial() async {
    await _mapboxMap?.setCamera(
      CameraOptions(
        center: Point(
          coordinates: Position(20.13767, -101.16588),
        ),
        zoom: 20.0,
        pitch: 0,
        bearing: 0,
      ),
    );
  }
}