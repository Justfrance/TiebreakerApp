import 'package:flutter/material.dart';
import '../services/ai_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tiebreaker - MOA or Luneta',
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFF5F7FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const DecisionPage(),
    );
  }
}

class DecisionPage extends StatefulWidget {
  const DecisionPage({super.key});

  @override
  State<DecisionPage> createState() => _DecisionPageState();
}

class _DecisionPageState extends State<DecisionPage> {
  bool _showContent = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('MOA vs Luneta', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.grey[100]!, Colors.white],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Screen
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo[50]!, Colors.indigo[100]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Icon(Icons.location_on, size: 80, color: Colors.indigo[50]),
                  const SizedBox(height: 16),
                  Text(
                    'MOA or Luneta?',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.indigo[900]),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Where to hangout today?',
                    style: TextStyle(fontSize: 18, color: Colors.indigo[700]),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => setState(() => _showContent = true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.grey[800],
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text(
                        '👉 Let\'s Proceed & Decide!',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            if (_showContent) ...[
              // Expandable Sections
              const ExpansionTile(
                title: Text('📊 Pros and Cons', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                initiallyExpanded: false,
                children: [ProsConsSection()],
              ),
              const SizedBox(height: 16),
              const ExpansionTile(
                title: Text('📋 Comparison Table', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                initiallyExpanded: false,
                children: [ComparisonTableSection()],
              ),
              const SizedBox(height: 16),
              const ExpansionTile(
                title: Text('🎯 SWOT Analysis', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                initiallyExpanded: false,
                children: [SwotSection()],
              ),
              const SizedBox(height: 24),
              // Let's Analyze Chat Button
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.indigo[200]!, Colors.indigo[300]!],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Text(
                      '🤖 Let\'s Analyze Routes & Costs',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo[900]),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Ask AI: Best route to MOA/Luneta, price, time',
                      style: TextStyle(fontSize: 16, color: Colors.indigo[700]),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: () => _showChatDialog(context),
                      icon: const Icon(Icons.chat, color: Colors.green),
                      label: const Text('Start Chat'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                        foregroundColor: Colors.grey[800],
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showChatDialog(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => Dialog(
          child: Container(
            height: 500,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('🤖 AI Route Assistant - Manila Expert', 
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Expanded(
                  child: SingleChildScrollView(
                    
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller,
                        decoration: InputDecoration(
                          hintText: 'Ask about routes/₱/time...',
                          border: const OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                        ),
                        onSubmitted: (_) => _sendAIMessage(context, controller, setDialogState),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.send, size: 30, color: Colors.blue),
                      onPressed: () => _sendAIMessage(context, controller, setDialogState),
                      style: IconButton.styleFrom(backgroundColor: Colors.blue.shade100),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _sendAIMessage(BuildContext context, TextEditingController controller, 
                            StateSetter setDialogState) async {
    final query = controller.text.trim();
    if (query.isEmpty) return;

    controller.clear();
    
    // Show loading
    setDialogState(() {}); 

    String response;
    try {
      response = await AiService.getRouteInfo(query);
    } catch (e) {
      response = 'Network error: $e';
    }

    if (!context.mounted) return;

    Navigator.pop(context); // Close chat dialog

    // Show AI response in large popup
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.route, color: Colors.green),
            SizedBox(width: 8),
            Text('🤖 AI Route Answer'),
          ],
        ),
        content: SingleChildScrollView(
          child: SelectableText(
            response,
            style: const TextStyle(height: 1.4),
          ),
        ),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.copy),
            label: const Text('Copy'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

class ProsConsSection extends StatelessWidget {
  const ProsConsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '### Pros and Cons',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Mall of Asia (MOA)',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                    const SizedBox(height: 8),
                    _buildList('✅ Pros', [
                      'Air-conditioned & weather-proof',
                      'Endless shopping & dining',
                      'Entertainment (arcade, cinema)',
                      'Modern amenities & clean',
                      'Easy Grab/Uber access',
                    ], Colors.green),
                    const SizedBox(height: 16),
                    _buildList('❌ Cons', [
                      'Very crowded weekends',
                      'Expensive parking ₱50-100',
                      'Higher food costs',
                      'Limited free seating',
                    ], Colors.red),
                  ],
                ),
              ),
              const SizedBox(width: 32),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Luneta Park (Rizal Park)',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                    const SizedBox(height: 8),
                    _buildList('✅ Pros', [
                      'Free entry & parking nearby',
                      'Fresh air & scenic greenery',
                      'Cultural significance',
                      'Affordable street food',
                      'Great for picnics',
                    ], Colors.green),
                    const SizedBox(height: 16),
                    _buildList('❌ Cons', [
                      'Weather-dependent',
                      'Can be hot & humid',
                      'Limited restrooms',
                      'Traffic/parking issues',
                    ], Colors.red),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildList(String title, List<String> items, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
        ),
        const SizedBox(height: 8),
        ...items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.circle, size: 6, color: color),
              const SizedBox(width: 8),
              Expanded(child: Text(item)),
            ],
          ),
        )),
      ],
    );
  }
}

class ComparisonTableSection extends StatelessWidget {
  const ComparisonTableSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '### Comparison Table',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(Colors.blue.shade100),
              dataRowColor: WidgetStateProperty.all(Colors.grey.shade50),
              columns: const [
                DataColumn(label: Text('Aspect', style: TextStyle(fontWeight: FontWeight.bold))),
                DataColumn(label: Text('MOA', style: TextStyle(fontWeight: FontWeight.bold))),
                DataColumn(label: Text('Luneta', style: TextStyle(fontWeight: FontWeight.bold))),
              ],
              rows: [
                _dataRow(['Activities', '⭐⭐⭐⭐⭐ (Shopping/Movies)', '⭐⭐⭐ (Walking)']),
                _dataRow(['Cost', '₱500+ per person', '₱100-300']),
                _dataRow(['Crowd', 'Very High', 'Moderate']),
                _dataRow(['Weather', 'None (Indoor)', 'High Impact']),
                _dataRow(['Access', 'Excellent', 'Good']),
                _dataRow(['Facilities', 'Excellent', 'Basic']),
                _dataRow(['Best Time', 'Anytime', 'Morning/Evening']),
              ],
            ),
          ),
        ],
      ),
    );
  }

  DataRow _dataRow(List<String> cells) {
    return DataRow(cells: cells.map((cell) => DataCell(Text(cell))).toList());
  }
}

class SwotSection extends StatelessWidget {
  const SwotSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '### SWOT Analysis',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue),
          ),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.1,
            children: [
              _swotCard('Strengths', Colors.green, [
                'MOA: Weather-proof',
                'Luneta: Budget-friendly',
                'Both accessible',
              ]),
              _swotCard('Weaknesses', Colors.red, [
                'MOA: Crowded',
                'Luneta: Weather dependent',
                'Parking issues',
              ]),
              _swotCard('Opportunities', Colors.orange, [
                'Visit both',
                'Weekdays less crowded',
                'Special events',
              ]),
              _swotCard('Threats', Colors.purple, [
                'Rain/typhoon',
                'Holiday crowds',
                'Traffic',
              ]),
            ],
          ),
        ],
      ),
    );
  }

  Widget _swotCard(String title, Color color, List<String> items) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
          ),
          const SizedBox(height: 8),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text('• $item', style: const TextStyle(fontSize: 14)),
          )),
        ],
      ),
    );
  }
}

