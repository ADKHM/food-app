import 'package:dars_7_info/model/car_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  double _currentValue = 20;

  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final car = ModalRoute.of(context)!.settings.arguments as CarModel;
    int totalPrice = (int.tryParse(car.price.toString()) ?? 0) * quantity;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        actions: [Icon(Icons.search, size: 24)],
      ),

      body: Container(
        width: double.infinity,
        padding: EdgeInsets.only(top: 40, left: 20, right: 20, bottom: 35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              car.image,
              fit: BoxFit.cover,
              width: double.infinity,
              height: 350,
            ),

            const SizedBox(height: 50),

            Text(
              car.name,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight(600),
                color: Color(0xFF3C2F2F),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "${car.rating} - 26 mins",
              style: const TextStyle(
                color: Color(0xFF808080),
                fontSize: 16,
                fontWeight: FontWeight(500),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              car.desc,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight(400),
                color: Color(0xFF6A6A6A),
              ),
            ),

            const SizedBox(height: 29),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 200,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Spicy",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight(500),
                          color: Color(0xFF3C2F2F),
                        ),
                      ),

                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: const Color(
                            0xFFEF2A39,
                          ), // Chap tomondagi qizil chiziq
                          inactiveTrackColor: const Color(
                            0xFFF3F4F6,
                          ), // O'ng tomondagi och kulrang chiziq
                          trackHeight: 8.0, // Chiziqning qalinligi
                          thumbColor: const Color(
                            0xFFEF2A39,
                          ), // O'rtadagi dumaloq tugmacha ranggi
                          thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 12.0, // Tugmachaning kattaligi
                          ),
                          overlayColor: const Color(
                            0xFFEF2A39,
                          ).withOpacity(0.1), // Bosgandagi soya effekti
                        ),
                        child: Slider(
                          value: _currentValue,
                          max: 100,
                          onChanged: (double value) {
                            setState(() {
                              _currentValue = value;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 9),

                      Row(
                        children: [
                          const Text(
                            "Mild",
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF1CC019),
                              fontWeight: FontWeight(500),
                            ),
                          ),

                          const SizedBox(width: 120),

                          const Text(
                            "Hot",
                            style: TextStyle(
                              color: Color(0xFFEF2A39),
                              fontSize: 16,
                              fontWeight: FontWeight(500),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(
                  width: 150,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Portion",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight(500),
                          color: Color(0xFF3C2F2F),
                        ),
                      ),

                      const SizedBox(height: 5),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: const Color(0xFFEF2A39),
                            ),
                            child: Center(
                              child: TextButton(
                                onPressed: () {
                                  if (quantity > 0) {
                                    setState(() {
                                      quantity--;
                                    });
                                  }
                                },
                                child: const Text(
                                  "-",
                                  style: TextStyle(
                                    color: Color(0xFFFFFFFF),
                                    fontSize: 20,
                                    fontWeight: FontWeight(600),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Text(
                            quantity.toString(),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight(500),
                              color: Color(0xFF3C2F2F),
                            ),
                          ),

                          Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: const Color(0xFFEF2A39),
                            ),
                            child: Center(
                              child: TextButton(
                                onPressed: () {
                                  setState(() {
                                    quantity++;
                                  });
                                },
                                child: const Text(
                                  "+",
                                  style: TextStyle(
                                    color: Color(0xFFFFFFFF),
                                    fontSize: 20,
                                    fontWeight: FontWeight(600),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      bottomNavigationBar: Container(
  // Telefon pastki qismidagi datchik (notch) ga tegib qolmasligi uchun SafeArea ichida bo'lgani yaxshi
  padding: const EdgeInsets.only(left: 20, right: 20, bottom: 25, top: 10),
  decoration: const BoxDecoration(
    color: Colors.white,
  ),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      // 1. Narx ko'rsatuvchi chap tugma
      Container(
        height: 60, // Katta bo'lib ketmasligi uchun aniq balandlik
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: const Color(0xFFEF2A39),
        ),
        child: Center(
          child: Text(
            "\$$totalPrice",
            style: const TextStyle(
              color: Color(0xFFFFFFFF),
              fontWeight: FontWeight.w600, // To'g'rilandi: FontWeight.w600
              fontSize: 22,
            ),
          ),
        ),
      ),

      const SizedBox(width: 15), // Tugmalar orasidagi masofa

      // 2. ORDER NOW o'ng tugmasi (Expanded berdik, qolgan hamma bo'sh joyni chiroyli egallaydi)
      Expanded(
        child: Container(
          height: 60, // Narx tugmasi bilan bir xil balandlikda
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color(0xFF3C2F2F),
          ),
          child: const Center(
            child: Text(
              "ORDER NOW",
              style: TextStyle(
                color: Color(0xFFFFFFFF),
                fontWeight: FontWeight.w600, // To'g'rilandi: FontWeight.w600
                fontSize: 18, // Matn o'lchami moslashtirildi
              ),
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
