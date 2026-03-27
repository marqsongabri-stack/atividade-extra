import 'package:flutter/material.dart';
import 'package:teste/nova_aba.dart';

class TelaAzul extends StatefulWidget {
  const TelaAzul({super.key});

  @override
  State<TelaAzul> createState() => _TelaAzulState();
}

class _TelaAzulState extends State<TelaAzul> {
  final GlobalKey<NavigatorState> keyLocal = GlobalKey<NavigatorState>();
  int indexTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.white,
        backgroundColor: Colors.blue,
        currentIndex: indexTab,
        onTap: (int index) {
          setState(() {
            indexTab = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: 'Gabriel',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.build),
            label: 'Rafael',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_page),
            label: 'Yago',
          ),
        ],
      ),
      body: indexTab == 0
          ? Navigator(
              key: keyLocal,
              onGenerateRoute: (settings) {
                if (settings.name == '/') {
                  return MaterialPageRoute(
                    builder: (context) => Center(
                      child: ElevatedButton(
                        onPressed: () {
                          keyLocal.currentState?.pushNamed('detalhesGabriel');
                        },
                        child: const Text('Ir para tela de Detalhes de Gabriel'),
                      ),
                    ),
                  );
                }

                if (settings.name == 'detalhesGabriel') {
                  return MaterialPageRoute(
                    builder: (context) => const Detalhes(),
                  );
                }
                return null;
              },
            )
          : Center(
              child: Text(
                indexTab == 1 ? 'Tela Rafael' : 'Tela Yago',
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
    );
  }
}