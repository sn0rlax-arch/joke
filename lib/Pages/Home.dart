import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:joke/Services/JokeService.dart';
import 'package:translator/translator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? joke;
  String? jokeId;
  bool loading = false;
  String lang = "en"; // default bahasa
  String category = "Any"; // default kategori

  final jokeService = JokeService();
  final translator = GoogleTranslator();

  void getJoke() async {
    setState(() => loading = true);
    try {
      final data = await jokeService.fetchJoke(lang, category);

      var text = '';

      if (data['type'] == 'single') {
        text = data['joke'];
      } else {
        text = "${data['setup']}\n\n${data['delivery']}";
      }
      var translation = await translator.translate(text, to: 'id');
      setState(() {
        joke = text;
        jokeId = translation.text;
      });
    } catch (e) {
      setState(() {
        joke = tr('failed');
      });
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    getJoke();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[100],
      appBar: AppBar(
        title: Text(tr('app_title'),style: GoogleFonts.chewy(
                color: const Color.fromARGB(255, 85, 154, 207),

        ),),
        actions: [
          PopupMenuButton<String>(
            padding: EdgeInsets.all(0),
            onSelected: (value) {
              setState(() => lang = value);
              context.setLocale(Locale(value));
              getJoke();
            },
            itemBuilder:
                (context) => [
                  PopupMenuItem(value: "en", child: Text("🇬🇧 English")),
                  PopupMenuItem(value: "cs", child: Text("🇨🇿 Čeština")),
                  PopupMenuItem(value: "de", child: Text("🇩🇪 Deutsch")),
                  PopupMenuItem(value: "es", child: Text("🇪🇸 Español")),
                  PopupMenuItem(value: "fr", child: Text("🇫🇷 Français")),
                  PopupMenuItem(value: "pt", child: Text("🇵🇹 Português")),
                ],
            icon: const Icon(Icons.language),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child:
              loading
                  ? const CircularProgressIndicator()
                  : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            joke ?? "No joke yet",
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 20,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(
                          jokeId ?? 'Tidak ada tawa',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color.fromARGB(137, 112, 112, 112),
                            fontSize: 18,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color.fromARGB(255, 21, 6, 1),
        onPressed: getJoke,
        label: Text(tr('next_joke'), style: TextStyle(color: Colors.white)),
        icon: const Icon(Icons.refresh, color: Colors.white),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 12, right: 12, bottom: 30),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: category,
                isExpanded: true,
                items: [
                  DropdownMenuItem(
                    value: "Any",
                    child: Text("😂 ${tr('any')}"),
                  ),
                  DropdownMenuItem(
                    value: "Programming",
                    child: Text("💻 ${tr('programming')}"),
                  ),
                  DropdownMenuItem(
                    value: "Misc",
                    child: Text("🎲 ${tr('misc')}"),
                  ),
                  DropdownMenuItem(
                    value: "Dark",
                    child: Text("🌑 ${tr('dark')}"),
                  ),
                  DropdownMenuItem(
                    value: "Pun",
                    child: Text("😆 ${tr('pun')}"),
                  ),
                  DropdownMenuItem(
                    value: "Spooky",
                    child: Text("🎃 ${tr('spooky')}"),
                  ),
                  DropdownMenuItem(
                    value: "Christmas",
                    child: Text("🎄 ${tr('christmas')}"),
                  ),
                ],
                onChanged: (val) {
                  setState(() => category = val!);
                  getJoke();
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
