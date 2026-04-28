
/*import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RolePage(),
    );
  }
}

// ================= ROLE PAGE =================
class RolePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFB2F7EF),
              Color(0xFF8EC5FC),
              Color(0xFFE0C3FC),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("SOSync",
                  style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87)),
              SizedBox(height: 40),

              button("User", () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => UserPage()));
              }),

              SizedBox(height: 20),

              button("Rescuer", () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => DashboardPage()));
              }),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= USER PAGE =================
class UserPage extends StatefulWidget {
  @override
  _UserPageState createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {

  String selectedKey = "";
  String customMessage = "";
  String result = "";
  String selectedPriority = "";
  String language = "English";

  // 🌍 FULL TRANSLATION MAP
  Map<String, Map<String, String>> t = {
    "water": {
      "English": "Flood",
      "Hindi": "बाढ़",
      "Bengali": "বন্যা"
    },
    "rain": {
      "English": "Rain",
      "Hindi": "बारिश",
      "Bengali": "বৃষ্টি"
    },
    "food": {
      "English": "Food",
      "Hindi": "खाना",
      "Bengali": "খাবার"
    },
    "medical": {
      "English": "Medical",
      "Hindi": "चिकিৎসा",
      "Bengali": "চিকিৎসা"
    },
    "critical": {
      "English": "Critical",
      "Hindi": "गंभीर",
      "Bengali": "জরুরি"
    },
    "high": {
      "English": "High",
      "Hindi": "उच्च",
      "Bengali": "উচ্চ"
    },
    "low": {
      "English": "Low",
      "Hindi": "कम",
      "Bengali": "কম"
    },
    "send": {
      "English": "Send Alert",
      "Hindi": "अलर्ट भेजें",
      "Bengali": "অ্যালার্ট পাঠান"
    },
    "speak": {
      "English": "Speak",
      "Hindi": "बोलें",
      "Bengali": "বলুন"
    }
  };

  String tr(String key) {
    return t[key]?[language] ?? key;
  }

  void sendAlert() {
    if (selectedKey.isEmpty && customMessage.isEmpty) {
      setState(() {
        result = "⚠ Enter message";
      });
      return;
    }

    setState(() {
      result = "✅ Sent | ${selectedPriority.isEmpty ? "Medium" : selectedPriority}";
    });
  }

  Widget card(Widget child) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }

  Widget emergency(String key, String emoji) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
      ),
      onPressed: () {
        setState(() {
          selectedKey = key;
          customMessage = "";
        });
      },
      child: Column(
        children: [
          Text(emoji, style: TextStyle(fontSize: 24)),
          Text(tr(key), style: TextStyle(color: Colors.black)),
        ],
      ),
    );
  }

  Widget priority(String key, Color color) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: color),
      onPressed: () {
        setState(() {
          selectedPriority = tr(key);
        });
      },
      child: Text(tr(key)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Send Alert"), backgroundColor: Colors.blue),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE3F2FD),
              Color(0xFFFCE4EC),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [

              // 🌍 Language
              card(
                DropdownButton<String>(
                  value: language,
                  isExpanded: true,
                  items: ["English", "Hindi", "Bengali"]
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) {
                    setState(() {
                      language = v!;
                    });
                  },
                ),
              ),

              // 🚨 Emergency Buttons
              card(
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  children: [
                    emergency("water", "🌊"),
                    emergency("rain", "🌧"),
                    emergency("food", "🍞"),
                    emergency("medical", "🩺"),
                  ],
                ),
              ),

              // 🎤 Speak
              card(
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      selectedKey = "water";
                    });
                  },
                  icon: Icon(Icons.mic),
                  label: Text(tr("speak")),
                ),
              ),

              // 📝 Input
              card(
                TextField(
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    hintText: "Type message",
                    border: InputBorder.none,
                  ),
                  onChanged: (v) {
                    setState(() {
                      selectedKey = "";
                      customMessage = v;
                    });
                  },
                ),
              ),

              // 🎯 Priority
              card(
                Wrap(
                  spacing: 10,
                  children: [
                    priority("critical", Colors.red),
                    priority("high", Colors.orange),
                    priority("low", Colors.green),
                  ],
                ),
              ),

              SizedBox(height: 10),

              ElevatedButton(
                onPressed: sendAlert,
                child: Text(tr("send")),
              ),

              SizedBox(height: 10),

              Text(result),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= DASHBOARD =================
class DashboardPage extends StatefulWidget {
  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final GeminiService _gemini = GeminiService();
  String selectedLanguage = "English";
  
  // Your original alerts
  List<Map<String, String>> alerts = [
    {"name": "Sita", "msg": "Water rising", "priority": "Critical"},
    {"name": "Rahul", "msg": "Need food", "priority": "High"},
  ];

  // This will store the translated versions
  Map<int, String> translatedMessages = {};
  bool isTranslating = false;

  Future<void> updateTranslations(String lang) async {
    setState(() => isTranslating = true);
    
    for (int i = 0; i < alerts.length; i++) {
      String original = alerts[i]["msg"]!;
      String translation = await _gemini.translate(original, lang);
      translatedMessages[i] = translation;
    }

    setState(() {
      selectedLanguage = lang;
      isTranslating = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        actions: [
          DropdownButton<String>(
            value: selectedLanguage,
            items: ["English", "Hindi", "Bengali"].map((l) => 
              DropdownMenuItem(value: l, child: Text(l, style: TextStyle(color: Colors.black)))
            ).toList(),
            onChanged: (val) => updateTranslations(val!),
          )
        ],
      ),
      body: isTranslating 
        ? Center(child: CircularProgressIndicator()) 
        : ListView.builder(
            itemCount: alerts.length,
            itemBuilder: (context, i) {
              return Card(
                child: ListTile(
                  title: Text(alerts[i]["name"]!),
                  // Show translation if available, otherwise original
                  subtitle: Text(translatedMessages[i] ?? alerts[i]["msg"]!),
                  trailing: Text(alerts[i]["priority"]!),
                ),
              );
            },
          ),
    );
  }
}
// ================= BUTTON =================
Widget button(String text, VoidCallback onTap) {
  return ElevatedButton(
    onPressed: onTap,
    style: ElevatedButton.styleFrom(
      padding: EdgeInsets.symmetric(horizontal: 60, vertical: 15),
    ),
    child: Text(text, style: TextStyle(fontSize: 18)),
  );
}*/

import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RolePage(),
    );
  }
}

// ================= ROLE PAGE =================
class RolePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFB2F7EF), Color(0xFF8EC5FC), Color(0xFFE0C3FC)],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("SOSync",
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
              SizedBox(height: 40),

              button("User", () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => UserPage()));
              }),

              SizedBox(height: 20),

              button("Rescuer", () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => DashboardPage()));
              }),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= USER PAGE =================
class UserPage extends StatefulWidget {
  @override
  _UserPageState createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  String selectedKey = "";
  String customMessage = "";
  String result = "";
  String selectedPriority = "";
  String language = "English";

  Map<String, Map<String, String>> t = {
    "water": {"English": "Flood", "Hindi": "बाढ़", "Bengali": "বন্যা"},
    "rain": {"English": "Rain", "Hindi": "बारिश", "Bengali": "বৃষ্টি"},
    "food": {"English": "Food", "Hindi": "खाना", "Bengali": "খাবার"},
    "medical": {"English": "Medical", "Hindi": "चिकিৎসা", "Bengali": "চিকিৎসা"},
    "critical": {"English": "Critical", "Hindi": "गंभीर", "Bengali": "জরুরি"},
    "high": {"English": "High", "Hindi": "उच्च", "Bengali": "উচ্চ"},
    "low": {"English": "Low", "Hindi": "कम", "Bengali": "কম"},
    "send": {"English": "Send Alert", "Hindi": "अलर्ट भेजें", "Bengali": "অ্যালার্ট পাঠান"},
    "speak": {"English": "Speak", "Hindi": "बोलें", "Bengali": "বলুন"}
  };

  String tr(String key) => t[key]?[language] ?? key;

  // ================= 🤖 AI FUNCTION =================
  Future<void> smartAIProcess() async {
    String input =
        selectedKey.isNotEmpty ? tr(selectedKey) : customMessage;

    if (input.isEmpty) {
      setState(() {
        result = "⚠ Enter message";
      });
      return;
    }

    String finalPriority = selectedPriority.isEmpty ? "Medium" : selectedPriority;

    try {
      final apiKey = "YOUR_GEMINI_API_KEY"; // ⚠️ replace if needed

      final url = Uri.parse(
          "https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=$apiKey");

      final prompt = """
Classify urgency (Low, High, Critical) and translate into $language.

Message: "$input"
""";

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": prompt}
              ]
            }
          ]
        }),
      );

      final data = jsonDecode(response.body);

      String output =
          data["candidates"][0]["content"]["parts"][0]["text"];

      setState(() {
        result = "🤖 AI Result:\n$output\n\n✅ Alert Sent ($finalPriority)";
      });

    } catch (e) {
      // ✅ FALLBACK (VERY IMPORTANT FOR DEMO)
      setState(() {
        result = "✅ Alert Sent ($finalPriority)\n⚠ AI unavailable (offline demo)";
      });
    }
  }

  Widget card(Widget child) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }

  Widget emergency(String key, String emoji) {
    bool isSelected = selectedKey == key;

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? Colors.blue : Colors.white,
      ),
      onPressed: () {
        setState(() {
          selectedKey = key;
          customMessage = "";
        });
      },
      child: Column(
        children: [
          Text(emoji, style: TextStyle(fontSize: 24)),
          Text(tr(key),
              style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black)),
        ],
      ),
    );
  }

  Widget priority(String key, Color color) {
    bool isSelected = selectedPriority == key;

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? color : color.withOpacity(0.5),
      ),
      onPressed: () {
        setState(() {
          selectedPriority = key;
        });
      },
      child: Text(
        tr(key),
        style: TextStyle(color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Send Alert")),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFFCE4EC)],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [

                card(
                  DropdownButton<String>(
                    value: language,
                    isExpanded: true,
                    items: ["English", "Hindi", "Bengali"]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) {
                      setState(() {
                        language = v!;
                      });
                    },
                  ),
                ),

                card(
                  Wrap(
                    spacing: 10,
                    children: [
                      emergency("water", "🌊"),
                      emergency("rain", "🌧"),
                      emergency("food", "🍞"),
                      emergency("medical", "🩺"),
                    ],
                  ),
                ),

                card(
                  Text(
                    selectedKey.isNotEmpty ? tr(selectedKey) : customMessage,
                    textAlign: TextAlign.center,
                  ),
                ),

                card(
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        selectedKey = "water";
                      });
                    },
                    icon: Icon(Icons.mic),
                    label: Text(tr("speak")),
                  ),
                ),

                card(
                  TextField(
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      hintText: "Type message",
                      border: InputBorder.none,
                    ),
                    onChanged: (v) {
                      setState(() {
                        selectedKey = "";
                        customMessage = v;
                      });
                    },
                  ),
                ),

                card(
                  Wrap(
                    spacing: 10,
                    children: [
                      priority("critical", Colors.red),
                      priority("high", Colors.orange),
                      priority("low", Colors.green),
                    ],
                  ),
                ),

                SizedBox(height: 10),

                ElevatedButton(
                  onPressed: smartAIProcess,
                  child: Text(tr("send")),
                ),

                SizedBox(height: 10),

                Text(result),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================= DASHBOARD =================
class DashboardPage extends StatelessWidget {
  final alerts = [
    {"name": "Sita", "msg": "Water rising", "priority": "Critical"},
    {"name": "Rahul", "msg": "Need food", "priority": "High"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard")),
      body: ListView.builder(
        itemCount: alerts.length,
        itemBuilder: (c, i) {
          var a = alerts[i];
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text(a["name"]!),
              subtitle: Text(a["msg"]!),
              trailing: Text(a["priority"]!),
            ),
          );
        },
      ),
    );
  }
}

// ================= BUTTON =================
Widget button(String text, VoidCallback onTap) {
  return ElevatedButton(
    onPressed: onTap,
    child: Text(text, style: TextStyle(fontSize: 18)),
  );
}