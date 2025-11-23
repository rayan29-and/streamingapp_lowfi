import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'x_pattern_painter.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD3D3D3),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxWidth: 600,
            ),
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 40),
                
                // Title
                Text(
                  'Login Page',
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                
                SizedBox(height: 30),
                
                // Email icon box at top
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 2),
                    color: Colors.white,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        child: Icon(Icons.mail_outline, size: 30),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: 20),
                
                // Large center image placeholder with arrows
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 2),
                    color: Colors.white,
                  ),
                  child: Stack(
                    children: [
                      CustomPaint(
                        size: Size.infinite,
                        painter: XPatternPainter(),
                      ),
                      Positioned(
                        left: 20,
                        top: 0,
                        bottom: 0,
                        child: Icon(Icons.arrow_left, size: 40),
                      ),
                      Positioned(
                        right: 20,
                        top: 0,
                        bottom: 0,
                        child: Icon(Icons.arrow_right, size: 40),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: 30),
                
                // Two input lines (username & password)
                Container(
                  height: 2,
                  width: 150,
                  color: Colors.black,
                ),
                SizedBox(height: 20),
                Container(
                  height: 2,
                  width: 150,
                  color: Colors.black,
                ),
                
                SizedBox(height: 30),
                
                // Two small boxes (social login icons)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 70,
                      height: 50,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 2),
                        color: Colors.white,
                      ),
                      child: CustomPaint(
                        painter: XPatternPainter(),
                      ),
                    ),
                    SizedBox(width: 30),
                    Container(
                      width: 70,
                      height: 50,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 2),
                        color: Colors.white,
                      ),
                      child: CustomPaint(
                        painter: XPatternPainter(),
                      ),
                    ),
                  ],
                ),
                
                SizedBox(height: 30),
                
                // Login Button - Navigate to Dashboard
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => DashboardPage()),
                    );
                  },
                  child: Container(
                    width: 200,
                    height: 45,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 2),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Text(
                        'LOGIN KE DASHBOARD',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
                
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}