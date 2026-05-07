import 'package:flutter/material.dart';
class PerfilPage extends StatelessWidget {
PerfilPage({super.key, required this.title});

   final String title;



  // Post (cada foto dentro da pasta img)
  final List<String> posts = [
    "img/post2.jpeg",
    "img/post3.jpeg",
    "img/post4.jpeg",
    "img/post5.jpeg",
    "img/post6.jpeg",
  ];

  // Dados para os destaques (Título e Caminho da Imagem)
  final List<Map<String, String>> destaquesDados = [
    {"titulo": "Viagem", "imagem": "img/d1.jpeg"},
    {"titulo": "Amigos", "imagem": "img/d2.jpeg"},
    {"titulo": "Comida", "imagem": "img/d3.jpeg"},
  ];

  //appBar com o user
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Larissa&Maria"),
        centerTitle: true,
        actions: const [
          Icon(Icons.menu),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [

                  // Foto de perfil
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage("img/perfil.jpeg"),
                  ),

                  const SizedBox(width: 20),

                  //dados
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [

                        // Posts
                        Column(
                          children: [
                            Text(
                              "12",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text("Posts"),
                          ],
                        ),

                        // Seguidores
                        Column(
                          children: [
                            Text(
                              "500",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text("Seguidores"),
                          ],
                        ),

                        // Seguindo
                        Column(
                          children: [
                            Text(
                              "300",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text("Seguindo"),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Nome e bio
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Maria e Larissa",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("Estudantes"),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // botão (não funcional)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [

                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              //um alert para o botão de editar
                              title: const Text("Aviso"),
                              content: const Text("Você esta editando"),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  child: const Text("OK"),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      child: const Text("Editar perfil"),
                    ),
                  ),

                  const SizedBox(width: 8),

                  OutlinedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            //um alert para o botão de adicionar
                            title: const Text("Aviso"),
                            content: const Text("Você está adicionando!"),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text("OK"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: const Icon(Icons.person_add),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // destaques (Estilização agora incluída diretamente aqui)
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: destaquesDados.map((item) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8), //simetricamente um do lado do outro na horizontal
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage(item["imagem"]!),
                        ),
                        const SizedBox(height: 6),
                        SizedBox(
                          width: 60,
                          child: Text(
                            item["titulo"]!,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis, //impedir o texto de estourar o espaço
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            const Divider(),

            //Grid View de post
            //Por que usar o grid view e não o list view? para formar o formato de mosaico (varios itens por linha)
            GridView.builder(
              shrinkWrap: true, //ocupa todo o espaço da tela
              physics: const NeverScrollableScrollPhysics(), //proprio scrool do list view
              itemCount: posts.length,// n de post
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
              ),
              itemBuilder: (context, index) {
                return Image.asset(
                  posts[index],
                  fit: BoxFit.cover,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}