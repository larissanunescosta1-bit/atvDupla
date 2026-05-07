import 'package:flutter/material.dart';

// tela Feed
class Feed extends StatelessWidget {
   const Feed({super.key, required this.title});

  final String title;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 245, 244, 244),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 247, 247, 247),
        leading: Icon(Icons.add, color: const Color.fromARGB(255, 0, 0, 0)),
        title: Text(
          "Instagram",
          style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
        ),
        centerTitle: true,
        actions: [
          IconButton(
  icon: Icon(Icons.favorite_border, color: const Color.fromARGB(255, 1, 1, 1)),
  onPressed: () {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Curtida"),
          content: Text("Você tem novidades "),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  },
),
          SizedBox(width: 10),
        ],
      ),

      body: ListView(
        children: [
        // lista os widgets que os mostra na tela

          // Aqui são os storys 
          SizedBox(
            height: 110,
       child: ListView(
            scrollDirection: Axis.horizontal,
      children: [
                // story 1
                Column(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage( //coloca uma imagem de internet dentro de um CircleAvatar
                        "https://adm.aratuon.com.br/assets/eb847c07-04b8-43d9-ba75-12a75be2eafa.jpeg?width=600&&format=webp",
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("Seu story",
                        style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0))),
                  ],
                ),

                SizedBox(width: 15),

              
                Column(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage(
                        "https://media.istockphoto.com/id/2195235640/pt/foto/woman-with-glowing-skin-enjoying-a-peaceful-breeze-in-a-serene-natural-setting.jpg?s=612x612&w=0&k=20&c=nglv1Atrbb8hMv3BGdw-doDOyN3sO7sUZvDm7nC0dFk=",
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("lara_1",
                        style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0))),
                  ],
                ),
                SizedBox(width: 15),

                // story 3
                Column(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTR5lKA_w96uCuzJpyk9xJ67uYf1PeYZ1_vCA&s",
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("mariaHigino",
                        style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0))),
                  ],
                ),
              ],
            ),
          ),
          

          // em cima do post de um usuario 
          ListTile(
            leading: CircleAvatar(
              radius: 25,
            backgroundImage: AssetImage("img/lari.jpg"),
            ),
            title: Text("usuario",
                style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0))),
          ),

          // imagem do feed 
          Image.asset(
  "img/digue.jpg",
            height: 300,
            width: double.infinity, //faz a imagem ir de ponta a ponta da tela
            fit: BoxFit.cover, // ajusta a imagem dentro do espaço , entao tipo que preenche sem distorcer
          ),

          // botões
          Row(
            children: [
            IconButton(
  icon: Icon(Icons.favorite_border, color: const Color.fromARGB(255, 1, 1, 1)),
  onPressed: () {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Curtida"),
          content: Text("Você curtiu o post "),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  },
),
IconButton(
  icon: Icon(Icons.comment, color: const Color.fromARGB(255, 0, 0, 0)),
  onPressed: () {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Comentário"),
          content: Text("Abrindo comentários 💬"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  },
),
IconButton(
  icon: Icon(Icons.send, color: const Color.fromARGB(255, 0, 0, 0)),
  onPressed: () {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Compartilhar"),
          content: Text("Post enviado 📤"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  },
),
            ],
          ),

          // curtidas
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10), //espaçamento interno
          ),

          // legenda
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Text(
              "Olha que vista!!!...",
              style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
            ),
          ),

          SizedBox(height: 20),
        ],
      ),

      // em baixo do post do usuario 
    bottomNavigationBar: //serve para colocar algo fixo na parte de baixo da tela (rodapé)
    Container(
  color: const Color.fromARGB(255, 255, 255, 255), 
  padding: EdgeInsets.symmetric(vertical: 10), // espaço vertical

  child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround, // espaçamento entre os icones
    children: [
 
    IconButton(
  icon: Icon(Icons.home, color: const Color.fromARGB(255, 0, 0, 0)),
  onPressed: () {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Início"),
          content: Text("Você clicou no início 🏠"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  },
),


IconButton(
  icon: Icon(Icons.play_circle_outline, color: Colors.black),
  onPressed: () {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Reels"),
          content: Text("Abrindo vídeos 🎬"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  },
),


IconButton(
  icon: Icon(Icons.send_outlined, color: Colors.black),
  onPressed: () {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Mensagens"),
          content: Text("Abrindo mensagens 📩"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  },
),


IconButton(
  icon: Icon(Icons.search, color: Colors.black),
  onPressed: () {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Buscar"),
          content: Text("Abrindo busca 🔍"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  },
),


IconButton(
  icon: Icon(Icons.person, color: Colors.black),
  onPressed: () {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Perfil"),
          content: Text("Abrindo perfil "),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  },
),

    ],
  ),
),
    );
  }
}
     