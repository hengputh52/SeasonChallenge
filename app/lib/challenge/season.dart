import 'package:flutter/material.dart';

List<String> seasonImages =
[
  'images/Summer.png',
  'images/fall.png',
  'images/Winter.png',
  'images/Spring.png'
];

void main()
{
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Season',
          style: TextStyle(
            color: Colors.white
          ),
          ),
          backgroundColor: Colors.blue,
        ),
        body: Center(
            child: Container(
              
              width: 500,
              height: 600,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(10)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text('Season',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    SeasonCard(country: 'France'),
                    SeasonCard(country: 'Cambodia')
                  ],
                )
              ],
              ),
            ),
          ),
        ), 
    )
  );
}

class SeasonCard extends StatefulWidget {
  final String country;
  const SeasonCard({
    super.key,
    required this.country
  });

  @override
  State<SeasonCard> createState() => _SeasonCardState();
}

class _SeasonCardState extends State<SeasonCard> {
  int currentSeason = 0;

  void onClick()
  {
    setState(() {
      currentSeason = currentSeason++ == seasonImages.length - 1 ? currentSeason = 0 : currentSeason++;
    });
    
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: onClick,
          child: Image.asset(seasonImages[currentSeason],
          width: 200,
        )
        
        //height: 200,
        ),
        Text(widget.country,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold
        ),
        )
      ],
    );
  }
}