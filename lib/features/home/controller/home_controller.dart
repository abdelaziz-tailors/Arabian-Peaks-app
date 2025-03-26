import  'package:flutter/material.dart';

import '../domain/domain/home_repo_interface.dart';

class HomeController with ChangeNotifier{
  HomeRepositoryInterface homeRepoInterface ;
  HomeController({required this.homeRepoInterface});
}