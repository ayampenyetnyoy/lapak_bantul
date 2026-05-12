import 'package:flutter/material.dart';
import 'page5.dart'; 

class PbbPage extends StatelessWidget {
  const PbbPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF003366);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF003366)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'PBB',
          style: TextStyle(
            color: Colors.black, 
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: Colors.grey.shade200,
            height: 1.0,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            
            TextField(
              keyboardType: TextInputType.number, 
              textInputAction: TextInputAction.search, 
              
              
              onSubmitted: (value) {
                if (value.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      
                      builder: (context) => PbbResultPage(nop: value), 
                    ),
                  );
                }
              },

              decoration: InputDecoration(
                hintText: 'Masukan NOP...',
                hintStyle: const TextStyle(color: Colors.blueGrey, fontSize: 16),
                prefixIcon: const Icon(Icons.search, color: Colors.black87, size: 28),
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF003366), width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF003366), width: 2),
                ),
              ),
            ),
            
            
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.content_paste_search, 
                      size: 100, 
                      color: primaryBlue.withOpacity(0.9)
                    ),
                    const SizedBox(height: 20),
                    RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        style: TextStyle(color: Colors.black87, fontSize: 16, height: 1.5),
                        children: [
                          TextSpan(text: 'Masukan NOP untuk melihat\n'),
                          TextSpan(
                            text: 'rincian pajak.',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}