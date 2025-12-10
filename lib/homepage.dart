import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  List<Map<String, dynamic>> quotes=[
    {'quote': " \"The only thing we have to fear \n          is fear itself.\"",
    'author': 'Franklin D. Roosevelt'
    },
    {'quote': ' \"To be, or not to be: that is the \n           question.\"',
    'author': 'William Shakespeare'
    },
    {'quote': ' \"That which does not kill us makes \n           us stronger.\"',
    'author': 'Friedrich Nietzsche'
    },
    {'quote': ' \"The only way to do great work is to \n           love what you do.\"',
    'author': 'Steve Jobs'
    },
    {'quote': ' \"It is never too late to be what you \n           might have been.\"',
    'author': 'George Eliot'
    },
    {'quote': ' \"The journey of a thousand miles \n     begins with a single step.\"',
    'author': 'Lao Tzu'
    }
    
  ];
   int currentIndex=0;
  @override
  Widget build(BuildContext context) {
    final size=MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 3, 77, 136),
        centerTitle: true,
        title: Text('Quote Generator',
        style: GoogleFonts.playfairDisplay(
          textStyle: TextStyle(
            fontSize: size.height*0.03,
            fontWeight: FontWeight.bold,
            color: Colors.white
          )
        )),
      ),
      body: Column(
        children: [
          SizedBox(
            height: size.height*0.07,
          ),
          Column(
            children: [
              Column(
            children: [
              
              Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: size.width-15,
              height: size.height*0.2,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 83, 178, 222),
                borderRadius: BorderRadius.circular(15)
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: size.height*0.02,
                  ),
                  Text(quotes[currentIndex]['quote'],
                  style: GoogleFonts.dancingScript(
                    textStyle: TextStyle(
                      color: Colors.black,
                      fontSize: size.height*0.03,
                      fontWeight: FontWeight.bold
                    )
                  )),
                  SizedBox(
                    height: size.height*0.02,
                  ),
                  Text(quotes[currentIndex]['author'],
                   style: GoogleFonts.bungeeSpice(
                    textStyle: TextStyle(
                      color: Colors.black,
                      fontSize: 25,
                    )
                  )
                  )
                ],
              ),
            ),
          ),
          SizedBox(
            height: size.height*0.02,
          ),
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 4, 79, 141)
            ),
            onPressed: () {
              setState(() {
             currentIndex = (currentIndex + 1) % quotes.length; // moves to next quote
               });
              }
          ,              child: Text('See Next Quote',
          style: TextStyle(
            fontFamily: 'Times New Roman',
            color: Colors.white,
            fontSize: 19
          )))
            ],
          ),
            ],
          ),
        ],
      ),
    );
  }
}