import 'package:flutter/material.dart';
import 'package:project1/Screens/login_screen.dart';
class SignUpScreen extends StatefulWidget{
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
    bool _isObscure = true;
    String selectedRole = 'Reader'; 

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
 
  SizedBox(height: 80),


      Container(
      decoration:BoxDecoration( color: Color(0xFFF4F7FB),
      borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30))),
      width:double.infinity,
   
    child:Padding(padding: const EdgeInsets.all( 24),
    child: SingleChildScrollView(child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [Text("Sign up",style: TextStyle(color: Color(0xFF1F3A5F),fontSize:45,fontWeight: FontWeight.bold ),),
    Text("Create your library account",style: TextStyle(color:Color(0xFF5B6F86) ,fontSize: 18),),
  SizedBox(height: 5,),
Text('Sign up as',style: TextStyle(color: Color(0xFF1F3A5F),fontSize:18,fontWeight: FontWeight.bold ),),
Row(children: [
Expanded(child: GestureDetector(onTap: () {
  setState(() {
    selectedRole = 'Admin';
  });
}, 
  child: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(12),border: Border.all(
  color: selectedRole == 'Admin' ? const Color(0xFF1F3A5F) : const Color.fromARGB(255, 172, 195, 222),
  width: selectedRole == 'Admin' ? 1.5 : 1,
),)
 , child: Row(children: [Padding(
    padding: const EdgeInsets.all(8.0),
    child: Icon(
  selectedRole == 'Admin' ? Icons.radio_button_checked : Icons.radio_button_unchecked,
  color: selectedRole == 'Admin' ? const Color(0xFF1F3A5F) : const Color.fromARGB(255, 172, 195, 222),
)
  ),
  SizedBox(width: 5,),Text('Admin')],),
  ),
)),
SizedBox(width: 12,),
Expanded(child: GestureDetector(onTap: () {
  setState(() {
    selectedRole = 'Reader';
  });
}, 
  child: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(12),border: Border.all(
  color: selectedRole == 'Reader' ? const Color(0xFF1F3A5F) : const Color.fromARGB(255, 172, 195, 222),
  width: selectedRole == 'Reader' ? 1.5 : 1,
),)
 , child: Row(children: [Padding(
    padding: const EdgeInsets.all(8.0),
    child: Icon(
  selectedRole == 'Reader' ? Icons.radio_button_checked : Icons.radio_button_unchecked,
  color: selectedRole == 'Reader' ? const Color(0xFF1F3A5F) : const Color.fromARGB(255, 172, 195, 222),
)
  ),
  SizedBox(width: 5,),Text('Reader')],),
  ),
)),
],),

Text('Name',style: TextStyle(color: Color(0xFF1F3A5F),fontSize:18,fontWeight: FontWeight.bold ),),
    TextFormField(
      keyboardType: TextInputType.name
      ,decoration: InputDecoration(hintText:'Enter your Name',prefixIcon: Icon(Icons.person),fillColor: Color(0xFFFFFFFF),filled: true,border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(12) , borderSide: BorderSide(color: Color.fromARGB(255, 172, 195, 222))),focusedBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(12) , borderSide: BorderSide(color: Color(0xFF1F3A5F),width: 2)) ),),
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
Text('Confirm Password',style: TextStyle(color: Color(0xFF1F3A5F),fontSize:18,fontWeight: FontWeight.bold ),),
     
    TextFormField(
      obscureText:  _isObscure,
      decoration: InputDecoration(hintText:'Enter your password',prefixIcon: Icon(Icons.lock),fillColor: Color(0xFFFFFFFF),filled: true,border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(12) , borderSide: BorderSide(color: Color.fromARGB(255, 172, 195, 222))),focusedBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(12) , borderSide: BorderSide(color: Color(0xFF1F3A5F),width: 2))
      ,suffixIcon: IconButton(onPressed: (){
        setState(() {_isObscure = !_isObscure;
      });}, icon: Icon(_isObscure ?Icons.visibility_off: Icons.visibility))
      
       ),),






       SizedBox(height: 7,),
      Center(
        child: ElevatedButton(onPressed:(){}, child: SizedBox(
          width: double.infinity,
          height: 55,
          child: Center(child: Text("Next →",style:TextStyle(color: Color(0xFFFFFFFF),fontWeight: FontWeight.bold) ,))),
        style:ElevatedButton.styleFrom(
          shape: const RoundedRectangleBorder(borderRadius:BorderRadius.all(Radius.circular(10))
  ) ,
          backgroundColor: Color(0xFF1F3A5F)),),
      ),
      SizedBox(height: 3,),
      Row(mainAxisAlignment: MainAxisAlignment.center,
      children: [Text("Already have an account?"),
      TextButton(onPressed: (){
Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
      }, child: Text("Login",style: TextStyle(color: Color(0xFF1F3A5F),fontWeight: FontWeight.bold),))
      ],)
    ],
  
  
  
    ),),) ,
    ),
  
  
  
  
  
  
  
  ]
  ),),
);
  }
}