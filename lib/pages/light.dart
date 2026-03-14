import 'package:flutter/material.dart';
import 'package:torch_light/torch_light.dart';


class FlashLight extends StatefulWidget {
  @override
  _FlashLightState createState() => _FlashLightState();

}

class _FlashLightState extends State<FlashLight> {
  bool isOn = false;

  Future<void> ToggleFlashLight() async {
    try {
      if(isOn) {
        await TorchLight.disableTorch();
      }
      else
      {
        await TorchLight.enableTorch();
      }
      setState(() {
        isOn = !isOn;
      });
    }
      catch (j) {
        print('error: $j');
      }
    }

    @override
    Widget build(BuildContext context) {
      return ElevatedButton(
        onPressed: ToggleFlashLight,
        child: Text(isOn ? 'turn off' : 'turn on'),
        );
    }



  }






