import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp ({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyPage(),
    );
  }
}
class MyPage extends StatefulWidget {
  const MyPage({super.key});

  @override
  State<MyPage> createState() => _MyPageState();
}

class _MyPageState extends State<MyPage> {
  final TextEditingController loginController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isPasswordHidden = true;

  String? errorText;

  void onLoginPressed(){
    setState(() {
      if (loginController.text.isEmpty || 
      passwordController.text.isEmpty){
        errorText = "Заполни все поля";
      } else {
         errorText = null;
         
         Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const HomePage(),
            )
         );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [ Color(0xFFe96443), Color(0xFF904e95)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          ),
        ),
        
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Добро пожаловать!",
            style: TextStyle(
              fontSize: 25,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),),
            SizedBox(height: 20),
            

            TextField(
          
              controller: loginController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.person,
                color: Colors.deepPurple,),
                hintText: "Логин",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: passwordController,
              obscureText: isPasswordHidden,
              decoration: InputDecoration(
                hintText: "Пароль",
                prefixIcon: const Icon(Icons.lock,
                color: Colors.deepPurple,),
                suffixIcon: IconButton(
                  icon: Icon(
                    isPasswordHidden? Icons.visibility: Icons.visibility_off),
                    onPressed: (){
                      setState(() {
                        isPasswordHidden = !isPasswordHidden;
                      });
                    },
                  ),

                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              
            ),
            const SizedBox(height: 20),

            if (errorText != null)
              Text(errorText!,
              style: const TextStyle(color: Colors.red)),

            ElevatedButton(
              onPressed: onLoginPressed, 
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                backgroundColor: Colors.deepPurple,
              ),
              child: const Text(
                "Войти",
                style: TextStyle(fontSize: 18,
                color: Colors.white,
                ),
                
              ),
            ),
          ],
        ),
      ),
    );
  }
  
}
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
State <HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage>{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: const Text("Главная"),
      ),
      body: Container(
        
        child: Image.network("https://cdn.sanity.io/images/nxpteyfv/goguides/c3f785f7ef9a5ba2a677f31632cc00f5e76d0e59-1600x1066.jpg?fp-x=0.5&fp-y=0.5&w=1351&fit=max&auto=format",
        height: 300,
        width: double.infinity,
        fit: BoxFit.cover,)
      ),


      bottomNavigationBar: BottomNavigationBar( 
       currentIndex: 0, 
        backgroundColor: Colors.pink,
        onTap: (index) {},
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home),
          label: "", backgroundColor: Colors.pink),

          BottomNavigationBarItem(icon: Icon(Icons.search),
          label: ""),

          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined),
          label: ""),

          BottomNavigationBarItem(icon: Icon(Icons.favorite_border),
          label: ""),

          BottomNavigationBarItem(icon: Icon(Icons.person),
          label: ""),
        ],
      ),
    );
  }

}

class CurvedNavigationBar {
}
