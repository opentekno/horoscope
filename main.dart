import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:io';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Color hexToColor(String hexString) {
    final hexCode = hexString.replaceAll('#', '');
    return Color(int.parse('0xFF$hexCode'));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Programmer: "Ilham Firdaus"',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            //seedColor: Colors.deepPurple
            seedColor: hexToColor('#09141a'),
            //brightness: Brightness.light,
            brightness: Brightness.dark,
        ),
      ),
      home: const MyHomePage(title: 'Horoscope by Ilham Firdaus \nfor YouTube.AI'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
    void closeAppUsingExit() {
        exit(0);
    }

    void closeAppUsingSystemPop() {
        SystemNavigator.pop();
        //SystemChannels.platform.invokeMethod('SystemNavigator.pop');
    }
    Color hexToColor(String hexString) {
        final hexCode = hexString.replaceAll('#', '');
        return Color(int.parse('0xFF$hexCode'));
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            //backgroundColor: Theme.of(context).colorScheme.fromSeed(
                //colorScheme: ColorScheme.fromSeed(
                //seedColor: Colors.deepPurple,
                //seedColor: hexToColor('#09141a'),
                //brightness: Brightness.dark,
                //brightness: Brightness.light,
                //),
            //),
            title: Text(widget.title),
      ),
      body:
            Center(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                        Text('Main-Menu of Horoscope-Application'),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:[
                                ElevatedButton(
                                //Expanded(child: ElevatedButton(
                                    onPressed: (){
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                            builder: (context) => LoginPage())
                                        );
                                    },
                                    child:  Text(
                                        'Login',
                                            style: TextStyle(
                                                //color: Colors.blue,
                                                color: hexToColor("#ffffff"),
                                                //fontSize: 24,
                                                fontWeight: FontWeight.bold,
                                            ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                        //backgroundColor: MaterialStateProperty.all<Color>(hexToColor("#4ba4d8")),
                                        backgroundColor: const Color(0xFF4ba4d8),
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10.0),
                                        ),
                                    ),
                                //),),
                                ),
                                ElevatedButton(
                                //Expanded(child: ElevatedButton(
                                    onPressed: (){
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                            builder: (context) => RegisterPage())
                                        );
                                    },
                                    child:  Text(
                                        'Register',
                                        style: TextStyle(
                                            //color: Colors.blue,
                                            color: hexToColor("#ffffff"),
                                            //fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                        ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF4ba4d8),
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10.0),
                                        ),
                                    ),
                                //),),
                                ),
                        ]
                    ),
                    SizedBox(
                        width: 200.0, // Set the desired width in logical pixels
                        child: Text('Please do login before you are able using this application.\nBut if you do not have an account yet, please do register'),
                    ),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:[
                            ElevatedButton(
                            //Expanded(child: ElevatedButton(
                                onPressed: closeAppUsingSystemPop,
                                child:  Text(
                                    'Exit gracefully',
                                    style: TextStyle(
                                            //color: Colors.blue,
                                            color: hexToColor("#ffffff"),
                                            //fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                    ),
                                ),
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF4ba4d8),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10.0),
                                    ),
                                ),
                            //),),
                            ),
                            ElevatedButton(
                            //Expanded(child: ElevatedButton(
                                onPressed: closeAppUsingExit,
                                child:  Text(
                                    'Forcibly Exit',
                                    style: TextStyle(
                                            //color: Colors.blue,
                                            color: hexToColor("#ffffff"),
                                            //fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                    ),
                                ),
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF4ba4d8),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10.0),
                                    ),
                                ),
                            //),),
                            ),
                        ]
                    ),
                ],
            ),
        ),
    );
  }
}

class LoginPage extends StatelessWidget {
    //const LoginPage({super.key});
    bool passwordVisible=false;

    login(){

    }

    Color hexToColor(String hexString) {
        final hexCode = hexString.replaceAll('#', '');
        return Color(int.parse('0xFF$hexCode'));
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.blueAccent,
      appBar: AppBar(
        title: Text('Horoscope -> Login-Page'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        //backgroundColor: Theme.of(context).colorScheme.fromSeed(
            //seedColor: Colors.deepPurple,
            //seedColor: hexToColor('#09141a'),
            //brightness: Brightness.dark,
            //brightness: Brightness.light,
        //),
      ),
      body: Center(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        Container(
                            width:200,
                            child: Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                    width:100,
                                    child: Text(
                                        "Login",
                                        style: TextStyle(
                                            color: hexToColor("#ffffff"),
                                            fontWeight: FontWeight.bold,
                                        ),
                                    ),
                                ),
                            ),
                        ),
                    ]
                ),

                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        Container(
                            width:200,
                            child: TextField(
                                decoration: const InputDecoration(
                                    labelText: 'Enter your USERNAME',
                                    border: OutlineInputBorder(),
                                ),
                                onChanged: (username) {
                                    print("The value entered is : $username");
                                }
                            ),
                        ),
                    ]
                ),

                Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                            Container(
                                width:200,
                                child: PasswordField(),
                            ),
                        ]
                ),

                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        ElevatedButton(
                        //Expanded(child: ElevatedButton(
                            onPressed: login,
                            child:  Text(
                                'Login',
                                style: TextStyle(
                                        //color: Colors.blue,
                                        color: hexToColor("#ffffff"),
                                        //fontSize: 24,
                                        //fontWeight: FontWeight.bold,
                                ),
                            ),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4ba4d8),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                ),
                            ),
                        //),),
                        ),
                    ]
                ),

                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        Text(
                                'No Account?',
                                style: TextStyle(
                                        //color: Colors.blue,
                                        color: hexToColor("#ffffff"),
                                        //fontSize: 24,
                                        //fontWeight: FontWeight.bold,
                                ),
                         ),
                        InkWell(
                            onTap: (){
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => RegisterPage()
                                    )
                                );
                            },
                            child: Text(
                                'Register here',
                                style: TextStyle(
                                        color: Colors.red,
                                        //color: hexToColor("#ffffff"),
                                        //fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                ),
                            ),
                        ),
                    ]
                 ),

            ]
          ),
        ),
    );
  }
}

class RegisterPage extends StatelessWidget {
    //const RegisterPage({super.key});
    bool passwordVisible=false;

    register(){

    }

    Color hexToColor(String hexString) {
        final hexCode = hexString.replaceAll('#', '');
        return Color(int.parse('0xFF$hexCode'));
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.blueAccent,
      appBar: AppBar(
        title: Text('Horoscope -> Registration-Page'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        //backgroundColor: Theme.of(context).colorScheme.fromSeed(
            //seedColor: Colors.deepPurple,
            //seedColor: hexToColor('#09141a'),
            //brightness: Brightness.dark,
            //brightness: Brightness.light,
        //),
      ),
      body: Center(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        Container(
                            width:200,
                            child: Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                    width:100,
                                    child: Text(
                                        "Register",
                                        style: TextStyle(
                                            color: hexToColor("#ffffff"),
                                            fontWeight: FontWeight.bold,
                                        ),
                                    ),
                                ),
                            ),
                        ),
                    ]
                ),

                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        Container(
                            width:200,
                            child: TextField(
                                decoration: const InputDecoration(
                                    labelText: 'Enter your eMail',
                                    border: OutlineInputBorder(),
                                ),
                                onChanged: (email) {
                                    print("The value entered is : $email");
                                }
                            ),
                        ),
                    ]
                ),

                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        Container(
                            width:200,
                            child: TextField(
                                decoration: const InputDecoration(
                                    labelText: 'Enter your USERNAME',
                                    border: OutlineInputBorder(),
                                ),
                                onChanged: (username) {
                                    print("The value entered is : $username");
                                }
                            ),
                        ),
                    ]
                ),

                Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                            Container(
                                width:200,
                                child: PasswordField(),
                            ),
                        ]
                ),

                Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                            Container(
                                width:200,
                                child: PasswordField(),
                            ),
                        ]
                ),

                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        ElevatedButton(
                        //Expanded(child: ElevatedButton(
                            onPressed: register,
                            child:  Text(
                                'Register',
                                style: TextStyle(
                                        //color: Colors.blue,
                                        color: hexToColor("#ffffff"),
                                        //fontSize: 24,
                                        //fontWeight: FontWeight.bold,
                                ),
                            ),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4ba4d8),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                ),
                            ),
                        //),),
                        ),
                    ]
                ),

                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        Text(
                                'Have an account?',
                                style: TextStyle(
                                        //color: Colors.blue,
                                        color: hexToColor("#ffffff"),
                                        //fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                ),
                         ),
                        InkWell(
                            onTap: (){
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => LoginPage()
                                    )
                                );
                            },
                            child: Text(
                                'Login here',
                                style: TextStyle(
                                        color: Colors.red,
                                        //color: hexToColor("#ffffff"),
                                        //fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                ),
                            ),
                        ),
                    ]
                 ),

            ]
          ),
        ),
    );
  }
}


class PasswordField extends StatefulWidget {
  @override
  _PasswordFieldState createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: 'Password',
        hintText: "Password",
        helperText:"Password must contain special character",
        helperStyle:TextStyle(color:Colors.green),
        suffixIcon: IconButton(
          icon: Icon(
            obscureText ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: () {
            setState(() {
              obscureText = !obscureText;
            });
          },
        ),
      ),
    );
  }
}
