import 'package:flutter/material.dart';

class CurrConvMaterialPage extends StatefulWidget {
  const CurrConvMaterialPage({super.key});

  @override
  State<CurrConvMaterialPage> createState() =>
      _CurrConvMaterialPageState();
}

class _CurrConvMaterialPageState
    extends State<CurrConvMaterialPage> {

  final TextEditingController controller =
      TextEditingController();

  double result = 0;

  void convert() {
    if (controller.text.isNotEmpty) {
      final usd = double.tryParse(controller.text);
      if (usd != null) {
        setState(() {
          result = usd * 83;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF141E30),
              Color(0xFF243B55),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              elevation: 15,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    const Text(
                      "USD → INR",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      child: Text(
                        result.toStringAsFixed(2),
                        key: ValueKey(result),
                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w800,
                          color: Colors.green,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      controller: controller,
                      keyboardType:
                          const TextInputType.numberWithOptions(
                              decimal: true),
                      decoration: InputDecoration(
                        labelText: "Enter USD",
                        prefixIcon:
                            const Icon(Icons.attach_money),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(15),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: convert,
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(15),
                          ),
                          backgroundColor:
                              const Color(0xFF243B55),
                        ),
                        child: const Text(
                          "Convert",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}