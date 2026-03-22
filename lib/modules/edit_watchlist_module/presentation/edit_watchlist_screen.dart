import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditWatchlistScreen extends StatefulWidget {
  const EditWatchlistScreen({super.key});

  @override
  State<EditWatchlistScreen> createState() => _EditWatchlistScreenState();
}

class _EditWatchlistScreenState extends State<EditWatchlistScreen> {
  final TextEditingController titleController = TextEditingController();
  bool isFieldEditable = false;
  List<String> myList = [
    "Item 1",
    "Item 2",
    "Item 3",
    "Item 4",
    "Item 5",
    "Item 1",
    "Item 2",
    "Item 3",
    "Item 4",
    "Item 5",
    "Item 1",
    "Item 2",
    "Item 3",
    "Item 4",
    "Item 5",
    "Item 1",
    "Item 2",
    "Item 3",
    "Item 4",
    "Item 5",
  ];

  @override
  void initState() {
    super.initState();
    titleController.text = "Watch List 1";
    WidgetsBinding.instance.addPostFrameCallback((_) {});
  }

  @override
  void dispose() {
    super.dispose();
    titleController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Edit Watchlist 1"),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              SizedBox(height: 10.0),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(200),
                  borderRadius: BorderRadius.circular(15.r),
                  boxShadow: [
                    BoxShadow(blurRadius: 5.r, color: Colors.black26),
                  ],
                ),
                child: TextField(
                  controller: titleController,
                  style: TextStyle(color: Colors.black, fontSize: 16.sp),
                  decoration: InputDecoration(
                    suffixIcon: Icon(Icons.edit, color: Colors.grey),
                  ),
                ),
              ),
              SizedBox(height: 10.0),
              Expanded(
                child: ReorderableListView(
                  shrinkWrap: true,
                  onReorder: (oldIndex, newIndex) {
                    final String draggedItem = myList.removeAt(oldIndex);
                    myList.insert(newIndex, draggedItem);

                    setState(() {});
                  },
                  children: myList.map((item) {
                    return Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.grey.shade400,
                            width: 2,
                          ),
                        ),
                      ),
                      key: Key(DateTime.now().toIso8601String()),
                      child: ListTile(
                        leading: Icon(Icons.menu),
                        title: Text(item),
                        trailing: GestureDetector(
                          onTap: () {},
                          child: Icon(Icons.delete),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              SizedBox(height: 10.0.h),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: OutlinedButton(
                  onPressed: () {},
                  child: Text("Edit other watchlist"),
                ),
              ),
              SizedBox(height: 10.0.h),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text("Save Watchlist"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
