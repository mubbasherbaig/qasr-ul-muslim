import 'package:flutter/material.dart';
import '../Widgets/hive_listener_builder.dart';
import '../hive_data/dua_item.dart';

class DuaListScreen extends StatelessWidget {
  final String categoryName;

  const DuaListScreen({Key? key, required this.categoryName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromARGB(255, 252, 214, 150),
            Color.fromARGB(255, 100, 56, 10),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            // Header
            Container(
              width: size.width,
              color: Colors.transparent,
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.fromLTRB(8, 20, 8, 0),
                    height: size.height * 0.13,
                    width: size.width,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          categoryName,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: size.width * 0.055,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Dua List
            Expanded(
              child: Container(
                width: size.width,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(20),
                    topLeft: Radius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  child: HiveListenerBuilder<DuaItem>(
                    boxName: 'dua_list',
                    builder: (context, box) {
                      // Filter duas by category
                      final allDuas = box.values.toList();
                      final categoryDuas = allDuas
                          .where((dua) => dua.category == categoryName)
                          .toList();

                      if (categoryDuas.isEmpty) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      return ListView.separated(
                        physics: const BouncingScrollPhysics(),
                        itemCount: categoryDuas.length,
                        itemBuilder: (context, index) {
                          final dua = categoryDuas[index];

                          return Card(
                            color: Colors.white,
                            clipBehavior: Clip.antiAliasWithSaveLayer,
                            elevation: 4,
                            shadowColor: Colors.grey.withOpacity(0.5),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                children: [
                                  SizedBox(
                                    width: size.width,
                                    child: Text(
                                      dua.arabic,
                                      style: TextStyle(
                                        color: Colors.orange.shade700,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Noor e Hina',
                                        fontSize: 24,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  SizedBox(
                                    width: size.width,
                                    child: Text(
                                      dua.urdu,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 18,
                                      ),
                                      textAlign: TextAlign.right,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    width: size.width,
                                    child: Text(
                                      dua.englishTranslation,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 18,
                                      ),
                                      textAlign: TextAlign.left,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return const SizedBox(height: 14);
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}