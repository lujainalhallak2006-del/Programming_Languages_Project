import 'package:flutter/material.dart';
import 'sign_up_screen.dart';
//import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget{
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isObscure = true;
 @override
  Widget build(BuildContext context) {
    return Scaffold(
backgroundColor:const Color(0xFF1F3A5F),
body: SingleChildScrollView(
  child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
  Padding(
      
    padding: const EdgeInsets.all(24),
    child: Row(children: [
      Container(decoration: BoxDecoration(
          color: Color(0xFFE7BB68),borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(6),
        
        child: Icon(Icons.menu_book_outlined),
      ),),SizedBox(width: 7,)
      ,Text("BookPort",style: TextStyle(color:Color(0xFFFFFFFF)),),],),
  ),
  SizedBox(height: 6,),
  Padding(
    padding: const EdgeInsets.only(left: 24),
    child: Text("BOOK RENTAL LIBRARY",style: TextStyle(color:Color(0xFFD3E1F3),fontSize:18)),
  ),
  Padding(
    padding: const EdgeInsets.only(left: 24),
    child: Text("Find your next",style:TextStyle(color: Color(0xFFFFFFFF),fontSize:48 ),),
  ),
  
  Padding(
    padding: const EdgeInsets.only(left: 24),
    child: Text("chapter.",style:TextStyle(color: Color(0xFFE7BB68),fontStyle: FontStyle.italic,fontSize: 60) ,),
  ),
  Padding(
    padding: const EdgeInsets.only(left: 24),
    child: Text("Discover and rent books",style: TextStyle(color:Color(0xFFD3E1F3),fontSize:18 ),),
  ),
  Padding(
    padding: const EdgeInsets.only(left: 24),
    child: Text("you'll love.",style: TextStyle(color:Color(0xFFD3E1F3) ,fontSize:18 )),
  ),
  SizedBox(height: 30),
 
    Container(
      decoration:BoxDecoration( color: Color(0xFFF4F7FB),
      borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30))),
      width:double.infinity,
   
    child:Padding(padding: const EdgeInsets.all( 24),
    child: SingleChildScrollView(child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [Text("Login",style: TextStyle(color: Color(0xFF1F3A5F),fontSize:45,fontWeight: FontWeight.bold ),),
    Text("Welcome back to your library",style: TextStyle(color:Color(0xFF5B6F86) ,fontSize: 18),),
  SizedBox(height: 5,),
    Text('Phone',style: TextStyle(color: Color(0xFF1F3A5F),fontSize:18,fontWeight: FontWeight.bold ),),
    TextFormField(
      keyboardType: TextInputType.phone
      ,decoration: InputDecoration(hintText:'Enter your phone',prefixIcon: Icon(Icons.phone),fillColor: Color(0xFFFFFFFF),filled: true,border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(12) , borderSide: BorderSide(color: Color.fromARGB(255, 172, 195, 222))),focusedBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(12) , borderSide: BorderSide(color: Color(0xFF1F3A5F),width: 2)) ),),
    SizedBox(height: 5,),
    Text('Password',style: TextStyle(color: Color(0xFF1F3A5F),fontSize:18,fontWeight: FontWeight.bold ),),
     
    TextFormField(
      obscureText:  _isObscure,
      decoration: InputDecoration(hintText:'Enter your password',prefixIcon: Icon(Icons.lock),fillColor: Color(0xFFFFFFFF),filled: true,border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(12) , borderSide: BorderSide(color: Color.fromARGB(255, 172, 195, 222))),focusedBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(12) , borderSide: BorderSide(color: Color(0xFF1F3A5F),width: 2))
      ,suffixIcon: IconButton(onPressed: (){
        setState(() {_isObscure = !_isObscure;
      });}, icon: Icon(_isObscure ?Icons.visibility_off: Icons.visibility))
      
       ),),
       SizedBox(height: 7,),
      Center(
        child: ElevatedButton(onPressed:(){},
        style:ElevatedButton.styleFrom(
          shape: const RoundedRectangleBorder(borderRadius:BorderRadius.all(Radius.circular(10))
  ) ,
          backgroundColor: Color(0xFF1F3A5F)), child: SizedBox(
          width: double.infinity,
          height: 55,
          child: Center(child: Text("Next →",style:TextStyle(color: Color(0xFFFFFFFF),fontWeight: FontWeight.bold) ,))),),
      ),
      SizedBox(height: 3,),
      Row(mainAxisAlignment: MainAxisAlignment.center,
      children: [Text("Don't have an account?"),
      TextButton(onPressed: (){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SignUpScreen()));
      }, child: Text("Sign up",style: TextStyle(color: Color(0xFF1F3A5F),fontWeight: FontWeight.bold),))
      ],)
    ],
  
  
  
    ),),) ,
    ),
  
  
  
  ],),
),

    );


}}
