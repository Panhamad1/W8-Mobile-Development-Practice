import 'package:flutter/material.dart';

import 'ui_ex3/screens/profile.dart';
import 'data_ex3/profile_data.dart';
 
void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ProfileApp(profile: ronanProfile),
  ));
}
