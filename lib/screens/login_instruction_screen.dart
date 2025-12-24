import 'package:flutter/material.dart';

class LoginInstructionScreen extends StatelessWidget {
  const LoginInstructionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Bantuan'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Petunjuk Login',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 24),

            _buildSection(
              context,
              title: 'Pernyataan Akses',
              content: 'Akses terbatas hanya untuk guru dan siswa SMK Al Imron.',
              icon: Icons.lock_outline,
            ),
            _buildSection(
              context,
              title: 'Panduan Akun',
              content: 'Login menggunakan akun Microsoft Office 365.',
              icon: Icons.account_circle_outlined,
            ),
            
            // Format Login Section
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.format_list_bulleted, color: Theme.of(context).primaryColor),
                      const SizedBox(width: 8),
                      Text(
                        'Format Login',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Username:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Text('Akun iGracias ditambahkan "@365.smkalimrom.ac.id"'),
                  const SizedBox(height: 8),
                  const Text(
                    'Password:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Text('Password akun iGracias'),
                ],
              ),
            ),

            _buildSection(
              context,
              title: 'Catatan Keamanan',
              content: 'Kegagalan otentikasi biasanya karena belum mengubah kata sandi menjadi "Strong Password" di iGracias.',
              icon: Icons.security,
              isWarning: true,
            ),

            _buildSection(
              context,
              title: 'Kontak Bantuan',
              content: 'SMK Al Imron via Email (info@smkalimrom.ac.id) atau WhatsApp (+62821-1666-3563)',
              icon: Icons.contact_support_outlined,
            ),
            
            const SizedBox(height: 32),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                ),
                child: const Text('Kembali ke Login'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, {required String title, required String content, required IconData icon, bool isWarning = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: isWarning ? Colors.amber[800] : Theme.of(context).primaryColor,
            size: 28,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isWarning ? Colors.amber[900] : Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  content,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[800],
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
