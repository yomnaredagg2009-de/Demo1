import 'package:demo/providers/auth_provider.dart';
import 'package:demo/screens/login_page.dart';
import 'package:demo/widgets/customtextfiled.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  SignupPage({super.key});
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    var obj = context.read<AuthProvider>();
    return Scaffold(
      body: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: CircleAvatar(child: Icon(Icons.person))),
              const SizedBox(height: 18),
              Text(
                "Sign Up",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.black12,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                "Please egister to Login",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.black12,
                ),
              ),
              const SizedBox(height: 23),
              Customtextfiled(
                label: "Name",
                hint: "Name",
                customIcon: Icons.person,
                controller: name,
              ),
              const SizedBox(height: 6),
              Customtextfiled(
                label: "Phone",
                hint: "Phonr",
                customIcon: Icons.phone,
                controller: phone,
              ),
              const SizedBox(height: 6),

              Customtextfiled(
                label: "Email",
                hint: "Email",
                customIcon: Icons.email,
                controller: email,
              ),
              const SizedBox(height: 6),
              Customtextfiled(
                label: "Password",
                hint: "Passsword",
                customIcon: Icons.password,
                controller: password,
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    final sucss = await obj.signup(
                      name: name.text,
                      phone: phone.text,
                      email: email.text,
                      password: password.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(obj.model?.message ?? ""),
                        backgroundColor: sucss ? Colors.grey : Colors.redAccent,
                      ),
                    );

                    if (sucss) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    }
                  }
                },
                child: Text(
                  "Login",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LoginPage()),
                  );
                },
                child: Text("have account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
