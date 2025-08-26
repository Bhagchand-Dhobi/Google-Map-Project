import 'package:flutter/material.dart';
import 'package:google_map/api_service.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'model/address_model.dart';

class GoogleMapScreen extends StatefulWidget {
  final double lat1,lng2;
  const GoogleMapScreen({super.key, required this.lat1, required this.lng2});

  @override
  State<GoogleMapScreen> createState() => _GoogleMapState();
}

class _GoogleMapState extends State<GoogleMapScreen> {
  double lat = 26.9124;
  double lng = 75.7873;
  AddressModel addressModel = AddressModel();
  @override
  void initState() {
    lat = widget.lat1;
    lng = widget.lng2;
    super.initState();
    ApiService.getAddress(widget.lat1,widget.lng2).then((value){
      if(value != null){
        addressModel = value;
      }
setState(() {
});
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomSheet: Container(
        color: Colors.blue.shade500,
        width: double.infinity,
        padding: EdgeInsets.only(left: 20,right: 20,bottom: 40,top: 10),
        child: Text((addressModel.results?.firstOrNull?.formattedAddress ?? "loading")),
      ),
      body: Stack(
        children: [
          GoogleMap(
              mapType: MapType.normal,
              onCameraIdle: (){
                ApiService.getAddress(lat,lng).then((value){
                  if(value != null){
                    addressModel = value;
                  }
                  setState(() {
                  });
                });
              },
              onCameraMove: (position){
                setState(() {
                  lat = position.target.latitude;
                  lng = position.target.longitude;
                });
              },
              initialCameraPosition: CameraPosition(
            target: LatLng(lat,lng),
            zoom: 14.4746,
          )),
          Center(child: Icon(Icons.location_on,size: 51,color: Colors.red),)
        ],
      ),
    );
  }
}
