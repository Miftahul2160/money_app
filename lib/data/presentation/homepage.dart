import 'package:flutter/material.dart';
import 'package:money_app/data/model/category.dart';
import 'package:money_app/data/usecase/response/get_category_response.dart';
import 'package:money_app/data/repository/category_repository.dart';
import 'package:money_app/data/service/httpservice.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  GetCategoryResponse? listcategory;
  final categoryRepo = CategoryRepository(HttpService());
  Future <void> loadcategory() async {
    final reponse = await categoryRepo.getAllCategories();
    setState(() {
      listcategory = reponse;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: 
        Column(children: [
          Text('DaftarCategory'),
          Expanded(child: 
          ListView.builder(
            itemCount: listcategory!.data.length,
            itemBuilder: (context, index) {
              return Text(listcategory!.data[index].name);
            }))
        ],)),
    );
  }
}