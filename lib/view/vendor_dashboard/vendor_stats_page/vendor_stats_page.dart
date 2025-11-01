
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VendorStatsPage extends StatelessWidget {
  const VendorStatsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Get.back();
        },
            icon: Icon(Icons.keyboard_backspace,color: Colors.white,)),
        backgroundColor: Colors.pink,
        title: const Text('Statistics',style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLeadsDropdown(),
            const SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: CustomLineChart(
                data: [2, 0, 0, 1, 1, 0, 1, 1, 1, 0, 0, 0],
                labels: ['JAN', 'MAR', 'MAY', 'JUL', 'SEP', 'NOV', 'JAN'],
              ),
            ),
            const SizedBox(height: 20),
            _buildStatisticsCard(),
            const SizedBox(height: 20),
            const Text(
              'Profile Views',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 200,
              child: CustomLineChart(
                data: [14, 10, 18, 11, 11],
                labels: [],
                showLabels: false,
              ),
            ),
            SizedBox(height: 150,)
          ],
        ),
      ),
    );
  }

  Widget _buildLeadsDropdown() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(4),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Lead Type'),
          DropdownButton<String>(
            value: 'All',
            underline: const SizedBox(),
            items: ['All'].map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (_) {},
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'December Statistics',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatItem('Highest Leads', '33', Colors.green),
              ),
              Expanded(
                child: _buildStatItem('Average Leads', '12', Colors.orange),
              ),
              Expanded(
                child: _buildStatItem('Your Leads', '0', Colors.blue),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildTabButton('DAILY', true),
              _buildTabButton('WEEKLY', false),
              _buildTabButton('MONTHLY', false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildTabButton(String text, bool isSelected) {
    return TextButton(
      onPressed: () {},
      style: TextButton.styleFrom(
        backgroundColor: isSelected ? Colors.blue : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontSize: 12,
        ),
      ),
    );
  }
}

class CustomLineChart extends StatelessWidget {
  final List<double> data;
  final List<String> labels;
  final bool showLabels;

  const CustomLineChart({
    Key? key,
    required this.data,
    required this.labels,
    this.showLabels = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(double.infinity, 200),
      painter: LineChartPainter(
        data: data,
        labels: labels,
        showLabels: showLabels,
      ),
    );
  }
}

class LineChartPainter extends CustomPainter {
  final List<double> data;
  final List<String> labels;
  final bool showLabels;

  LineChartPainter({
    required this.data,
    required this.labels,
    required this.showLabels,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2
      ..style = PaintingStyle.fill;

    final points = _getPoints(size);

    // Draw lines
    final path = Path();
    path.moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(path, paint);

    // Draw dots
    for (final point in points) {
      canvas.drawCircle(point, 4, dotPaint);
    }

    if (showLabels) {
      // Draw labels
      final textStyle = TextStyle(
        color: Colors.grey.shade600,
        fontSize: 12,
      );
      final textPainter = TextPainter(
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      );

      for (int i = 0; i < labels.length; i++) {
        final x = i * (size.width / (labels.length - 1));
        textPainter.text = TextSpan(
          text: labels[i],
          style: textStyle,
        );
        textPainter.layout();
        textPainter.paint(
          canvas,
          Offset(x - textPainter.width / 2, size.height - textPainter.height),
        );
      }
    }
  }

  List<Offset> _getPoints(Size size) {
    final points = <Offset>[];
    final maxData = data.reduce((a, b) => a > b ? a : b);
    final minData = data.reduce((a, b) => a < b ? a : b);
    final range = maxData - minData;

    for (int i = 0; i < data.length; i++) {
      final x = i * (size.width / (data.length - 1));
      final y = size.height -
          ((data[i] - minData) / range) * (size.height - 40) -
          20;
      points.add(Offset(x, y));
    }

    return points;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}