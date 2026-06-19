import 'package:dars_7_info/model/car_model.dart';
import 'package:dars_7_info/service/car_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late TextEditingController _searchController;

  List<String> categories = ["All", "Combos", "Sliders", "Classic"];

  int selectedIndex = 0;

  bool isSelected = false;

  @override
  void initState() {
    super.initState();

    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 28),
          child: Column(
            children: [
              ListTile(
                title: const Text(
                  "Foodgo",
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.w400),
                ),
                subtitle: const Text(
                  "Order your favourite food!",
                  style: TextStyle(
                    color: Color(0xFF6A6A6A),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                trailing: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: SizedBox(
                    width: 60,
                    height: 60,
                    child: Image.asset("assets/image copy.png"),
                  ),
                ),
              ),

              const SizedBox(height: 45),

              Row(
                children: [
                  Container(
                    width: 319,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(
                            0.06,
                          ), // Juda och qora rang
                          blurRadius: 15, // Soyani tarqatish (yumshoqligi)
                          offset: const Offset(
                            4,
                            4,
                          ), // Soyani ozgina pastga tushirish (x: 0, y: 4)
                        ),
                      ],
                    ),
                    child: TextFormField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 20,
                        ),
                        hintText: "Search",
                        hintStyle: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                        border: OutlineInputBorder(borderSide: BorderSide.none),
                        prefixIcon: const Icon(
                          Icons.search,
                          size: 26,
                          color: Color(0xFF000000),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 13),

                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Color(0xFFEF2A39),
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Center(
                      child: Icon(
                        Icons.settings,
                        size: 26,
                        color: Color(0xFFFFFFFF),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ...List.generate(categories.length, (index) {
                      bool isSelected = selectedIndex == index;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 15,
                            horizontal: 28,
                          ),
                          margin: const EdgeInsets.only(right: 14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: isSelected
                                ? const Color(0xFFEF2A39)
                                : const Color(0xFFF3F4F6),
                          ),
                          child: Text(
                            categories[index],
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF6A6A6A),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              Expanded(
                child: FutureBuilder(
                  future: ServiceFood.getCars(),
                  builder: (context, AsyncSnapshot<List<CarModel>?> snap) {
                    if (snap.connectionState == ConnectionState.waiting) {
                      return CupertinoActivityIndicator();
                    }

                    if (snap.hasError) {
                      return Text(
                        "Xatolik",
                        style: TextStyle(color: Colors.redAccent),
                      );
                    }

                    return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 31,
                        crossAxisSpacing: 22,
                        childAspectRatio: 0.71,
                      ),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, "/detail", arguments: snap.data![index]);
                            },
                            child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Color(0xFFFFFFFF),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(
                                    0.06,
                                  ), // Juda och qora rang
                                  blurRadius:
                                      15, // Soyani tarqatish (yumshoqligi)
                                  offset: const Offset(
                                    4,
                                    4,
                                  ), // Soyani ozgina pastga tushirish (x: 0, y: 4)
                                ),
                              ],
                            ),

                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.network(
                                  snap.data![index].image,
                                  width: double.infinity,
                                  height: 120,
                                  fit: BoxFit.cover,
                                ),

                                const SizedBox(height: 10),

                                Text(
                                  snap.data![index].name,
                                  textAlign: TextAlign.start,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight(600),
                                    color: Color(0xFF3C2F2F),
                                  ),
                                ),

                                const SizedBox(height: 4),

                                Text(
                                  snap.data![index].subtitle,
                                  textAlign: TextAlign.start,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight(400),
                                    color: Color(0xFF3C2F2F),
                                  ),
                                ),

                                const SizedBox(height: 9),

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      snap.data![index].rating.toString(),
                                      style: TextStyle(
                                        color: Color(0xFF3C2F2F),
                                        fontSize: 16,
                                        fontWeight: FontWeight(500)
                                      ),
                                    ),

                                    IconButton(
                                      onPressed: () {
                                        setState(() {
                                          isSelected = !isSelected;
                                        });
                                      }, 
                                      icon: Icon(isSelected ? Icons.favorite : Icons.favorite_border,)
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                          );
                      },
                      itemCount: snap.data!.length,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
