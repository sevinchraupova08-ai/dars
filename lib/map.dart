import 'package:flutter/material.dart';

class MapDars extends StatefulWidget {
  const MapDars({super.key});

  @override
  State<MapDars> createState() => _MapDarsState();
}

class _MapDarsState extends State<MapDars> {
  List<Map> categories = [
    {"label": "All", "icon": Icons.abc},
    {"label": "All", "icon": Icons.abc},
    {"label": "All", "icon": Icons.abc},
    {"label": "All", "icon": Icons.abc},
  ];
  int selectedCategory = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          height: 300,
          child: ListView.separated(
            itemCount: categories.length,
            padding: EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            separatorBuilder: (context, index) => SizedBox(width: 10),
            itemBuilder: (context, index) {
              return _buildCategoryItem(
                label: categories[index]["label"],
                icon: categories[index]["icon"],
                isSelected: selectedCategory == index,
                onTap: () {
                  setState(() {
                    selectedCategory = index;
                  });
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryItem({
    required String label,
    required IconData icon,
    required bool isSelected,
    required Function onTap,
  }) {
    return Column(
      spacing: 10,
      children: [
        SizedBox.shrink(),
        InkWell(
          onTap: () {
            onTap();
          },
          borderRadius: BorderRadius.circular(100),
          child: Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              color: isSelected ? Colors.amber : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? Colors.amber : Colors.grey,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: -3),
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      ),
                    ]
                  : null,
            ),
            alignment: Alignment.center,
            child: Icon(icon),
          ),
        ),
        Text("label"),
      ],
    );
  }
}
