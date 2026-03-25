import 'package:flutter/material.dart';

class Dropdown2 extends StatefulWidget {
  const Dropdown2({super.key});

  @override
  State<Dropdown2> createState() => _Dropdown2State();
}

class _Dropdown2State extends State<Dropdown2> {
  final TextEditingController controller = TextEditingController();
  final List<String> currencies = ["узбекский сум", "доллар США", "евро"];
  String selectedCurrrency = "узбекский сум";
  @override
  void initState() {
    super.initState();
    controller.text = getCurrency;
    controller.selection = const TextSelection.collapsed(offset: 0);
  }

  String get getCurrency {
    switch (selectedCurrrency) {
      case "узбекский сум":
        return "som";
      case " доллар США":
        return "\$";
      case "евро":
        return "€";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        surfaceTintColor: Colors.black,
        leading: IconButton.filled(
          onPressed: () {},
          icon: Icon(Icons.keyboard_arrow_left, color: Colors.white),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          TextField(
            controller: controller,
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            cursorColor: Colors.deepOrange,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(15),
              ),
              fillColor: Colors.grey.shade900,
              filled: true,
            ),
            style: TextStyle(color: Colors.white),
            keyboardType: TextInputType.number,
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              separatorBuilder: (context, index) => SizedBox(width: 10),
              itemCount: currencies.length,
              itemBuilder: (context, index) {
                return CurrencyItem(
                  isSelected: selectedCurrrency == currencies[index],
                  title: currencies[index],
                  onTap: () {
                    setState(() {
                      selectedCurrrency = currencies[index];
                      final String number = controller.text.split(' ').first;
                      controller.text = "$number$getCurrency";
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
        
        },
      ),
    );
  }
}

class CurrencyItem extends StatelessWidget {
  final bool isSelected;
  final String title;
  final Function()? onTap;
  const CurrencyItem({
    super.key,
    required this.isSelected,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade900,
          borderRadius: BorderRadius.circular(10),
          border: isSelected ? Border.all(color: Colors.white) : null,
        ),
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: Center(
          child: Text(
            title,
            style: TextStyle(fontSize: 12, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
