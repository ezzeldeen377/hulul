import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_cubit.dart';

class SelectLocationScreen extends StatefulWidget {
  final LatLng? initialLatLng; // <--- Accept nullable LatLng
  final Function(LatLng)? onTap;
  const SelectLocationScreen({super.key, this.initialLatLng, this.onTap});

  @override
  State<SelectLocationScreen> createState() => _SelectLocationScreenState();
}

class _SelectLocationScreenState extends State<SelectLocationScreen> {
  LatLng? _selectedLatLng;
  late LatLng _initialPosition;
  bool _isLoading = true;
  GoogleMapController? _mapController;

  @override
  void initState() {
    super.initState();
    if (widget.initialLatLng != null) {
      _initialPosition = widget.initialLatLng!;
      _selectedLatLng = widget.initialLatLng;
      _isLoading = false;
    } else {
      _initialPosition = const LatLng(30.0444, 31.2357); // Default to Cairo
      _getCurrentLocation();
    }
  }

  Future<void> _getCurrentLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showSnack("تم رفض الوصول للموقع");
          setState(() => _isLoading = false);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showSnack("صلاحيات الموقع مرفوضة بشكل دائم");
        setState(() => _isLoading = false);
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      if (!mounted) return;
      setState(() {
        _initialPosition = LatLng(position.latitude, position.longitude);
        _isLoading = false;
      });

      _mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(_initialPosition, 12),
      );
    } catch (e) {
      _showSnack("حدث خطأ أثناء تحديد الموقع: $e");
      setState(() => _isLoading = false);
    }
  }

  void _showSnack(String message) {
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _initialPosition,
              zoom: 12,
            ),
            onMapCreated: (controller) {
              _mapController = controller;
              if (!_isLoading) {
                controller.animateCamera(
                  CameraUpdate.newLatLngZoom(_initialPosition, 12),
                );
              }
              controller.setMapStyle(isDark ? AppStrings.darkMapStyle : null);
            },
            onTap: (latLng) {
              if (widget.onTap != null) {
                widget.onTap!(latLng);
                setState(() => _selectedLatLng = latLng);
              }
            },
            markers:
                _selectedLatLng != null
                    ? {
                      Marker(
                        markerId: const MarkerId('selected'),
                        position: _selectedLatLng!,
                        infoWindow: const InfoWindow(title: "موقعك"),
                      ),
                    }
                    : {},
                    
            myLocationEnabled: widget.onTap != null,
            myLocationButtonEnabled: widget.onTap != null,
            zoomControlsEnabled: widget.onTap != null,
            compassEnabled: widget.onTap != null,
                    zoomGesturesEnabled: widget.onTap != null,
                    rotateGesturesEnabled: widget.onTap != null,
                    scrollGesturesEnabled: widget.onTap != null,
                    tiltGesturesEnabled: widget.onTap != null,
          ),
          if (_isLoading) const Center(child: CircularProgressIndicator()),
        ],
      ),
      // floatingActionButton:
      //     _selectedLatLng != null
      //         ? FloatingActionButton.extended(
      //           onPressed: () => Navigator.of(context).pop(_selectedLatLng),
      //           foregroundColor: AppColors.white,
      //           backgroundColor: AppColors.gradientOrangeDark,
      //           label: const Text("حفظ الموقع"),
      //           icon: const Icon(Icons.check),
      //         )
      //         : null,
    );
  }
}
