import 'package:flutter/material.dart';
import '../main.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    double width = MediaQuery.of(context).size.width;

    return Scaffold(

      appBar: AppBar(
        title: const Text("BuddyTalk 💬"),

        actions: [

          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),

          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),

          /// 🌗 THEME TOGGLE (FIXED)
          ValueListenableBuilder(
            valueListenable: themeNotifier,
            builder: (context, ThemeMode mode, _) {

              bool isDark = mode == ThemeMode.dark;

              return IconButton(
                icon: Icon(
                  isDark ? Icons.dark_mode : Icons.light_mode,
                ),
                onPressed: () {
                  themeNotifier.value =
                      isDark ? ThemeMode.light : ThemeMode.dark;
                },
              );
            },
          ),

          const Padding(
            padding: EdgeInsets.only(right: 10),
            child: CircleAvatar(
              radius: 16,
              child: Icon(Icons.person, size: 18),
            ),
          ),
        ],
      ),

      /// 💬 RESPONSIVE BODY
      body: width > 700

          /// 🖥 DESKTOP / WEB VIEW
          ? Row(
              children: [

                Expanded(
                  flex: 2,
                  child: contactList(),
                ),

                const Expanded(
                  flex: 5,
                  child: Center(
                    child: Text("Select a chat"),
                  ),
                ),
              ],
            )

          /// 📱 MOBILE VIEW
          : contactList(),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.chat),
      ),
    );
  }

  /// 💬 CONTACT LIST
  Widget contactList() {

    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) {

        return Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: 10, vertical: 5),

          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Theme.of(context).cardColor,
            ),

            child: ListTile(

              leading: const CircleAvatar(
                radius: 25,
                backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/150?img=3"),
              ),

              title: const Text(
                "Amit Kumar",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: const Text(
                "Hey! How are you?",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text("2:30 PM"),
                  SizedBox(height: 5),
                  CircleAvatar(
                    radius: 10,
                    child: Text("2",
                        style: TextStyle(fontSize: 12)),
                  )
                ],
              ),

              onTap: () {},
            ),
          ),
        );
      },
    );
  }
}
