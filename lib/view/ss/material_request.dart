import 'package:flutter/material.dart';

class MaterialRequest extends StatefulWidget {
  @override
  State<MaterialRequest> createState() => _MaterialRequestState();
}

class _MaterialRequestState extends State<MaterialRequest> {
  // Fonction pour construire un conteneur
  Widget _buildContainer(
      String clubName, String structureName, String quantity, int index) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        width: 340,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Color(0xFF980E2A),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundImage: AssetImage('assets/images/isit.png'),
                    backgroundColor: Colors.white,
                    radius: 20,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      clubName,
                      style: TextStyle(color: Colors.black),
                    ),
                    Text(
                      '@community_manager',
                      style: TextStyle(color: Colors.grey[200]),
                    ),
                  ],
                ),
                SizedBox(
                  width: 20,
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      // Supprimer le conteneur correspondant lorsque l'icône "cancel" est cliquée
                      _containersVisibility[index] = false;
                    });
                  },
                  icon: Icon(
                    Icons.cancel,
                    color: Colors.red,
                    size: 28,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      // Supprimer le conteneur correspondant lorsque l'icône "done" est cliquée
                      _containersVisibility[index] = false;
                    });
                  },
                  icon: Icon(
                    Icons.done,
                    color: Colors.green,
                    size: 28,
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Row(
                children: [
                  Text(structureName, style: TextStyle(color: Colors.white)),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child:
                        Text(quantity, style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Liste pour stocker l'état de visibilité des conteneurs
  List<bool> _containersVisibility = [true, true];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Padding(
          padding: const EdgeInsets.only(left: 40.0),
          child: Text(
            'MaterialRequest',
            style: TextStyle(fontFamily: 'f4', color: Colors.white),
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            _containersVisibility[0]
                ? _buildContainer(
                    'ATAST CLUB ISITCOM', 'ATAST wooden structure', '9/3', 0)
                : SizedBox(),
            _containersVisibility[1]
                ? _buildContainer(
                    'ATAST CLUB FSM', 'ATAST wooden structure', '10/10', 1)
                : SizedBox(),
          ],
        ),
      ),
    );
  }
}
