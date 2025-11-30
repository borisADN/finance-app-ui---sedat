import 'package:application/widgets/bottom_bar.dart';
import 'package:application/widgets/friend_widget.dart';
import 'package:application/widgets/subscription_widget.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(left: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(('assets/images/my_profile.jpg')),
                        ),
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(height: 30),
                    Text(
                      'Votre Solde',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 53,
                        color: Color(0xffF0F1F3),
                      ),
                    ),

                    Text(
                      '845250 FCFA',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 32,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 30),
                    Text(
                      'Envoyer a',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),

                    FriendsWidget(),
                  ],
                ),
              ),
              SizedBox(height: 30),

              Padding(
                padding: const EdgeInsets.only(left: 24.0),
                child: Text(
                  'Mes Abonnements',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
              ),

              SubscriptionWidget(),

              Padding(
                padding: const EdgeInsets.only(left: 24.0),
                child: Text(
                  'Récentes Transactions',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
