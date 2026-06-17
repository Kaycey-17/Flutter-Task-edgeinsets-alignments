import 'package:flutter/material.dart';

const lastName = 'Ramos';
const boxColors = [Colors.red, Colors.yellow, Colors.blue];

final examples = {
  for (final a in MainAxisAlignment.values)
    'MainAxisAlignment.${a.name}': () => Row(mainAxisAlignment: a, children: buildBoxes()),
  for (final a in [CrossAxisAlignment.start, CrossAxisAlignment.end, CrossAxisAlignment.center])
    'CrossAxisAlignment.${a.name}': () => buildFullWidthColumn(a, buildBoxes(varyWidth: true)),
  'CrossAxisAlignment.stretch': () => buildStretchColumn(),
  'CrossAxisAlignment.baseline': () => buildBaselineRow(),
};

List<Widget> buildBoxes({double size = 60, bool varyWidth = false, bool expand = false}) => List.generate(
  3,
  (index) {
    if (expand) return Expanded(child: Container(height: size, margin: const EdgeInsets.all(2), color: boxColors[index]));
    final width = varyWidth ? [80.0, 140.0, 100.0][index] : size;
    return Container(width: width, height: size, margin: const EdgeInsets.all(2), color: boxColors[index]);
  },
);

Widget buildFullWidthColumn(CrossAxisAlignment alignment, List<Widget> children) => Padding(
  padding: const EdgeInsets.symmetric(horizontal: 24),
  child: SizedBox(
    width: double.infinity,
    child: Column(crossAxisAlignment: alignment, children: children),
  ),
);

Widget buildStretchColumn() => Padding(
  padding: const EdgeInsets.symmetric(horizontal: 24),
  child: SizedBox(
    width: double.infinity,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: List.generate(
        3,
        (index) => Container(
          height: 60,
          margin: const EdgeInsets.all(2),
          color: boxColors[index],
        ),
      ),
    ),
  ),
);

Widget buildBaselineRow() => Row(
  mainAxisSize: MainAxisSize.min,
  crossAxisAlignment: CrossAxisAlignment.baseline,
  textBaseline: TextBaseline.alphabetic,
  children: [
    Container(width: 36, height: 36, margin: const EdgeInsets.all(2), color: boxColors[0]),
    Container(width: 70, height: 70, margin: const EdgeInsets.all(2), color: boxColors[1]),
    Container(width: 50, height: 50, margin: const EdgeInsets.all(2), color: boxColors[2]),
  ],
);

class AlignmentPage extends StatelessWidget {
  const AlignmentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$lastName - Alignment Demo')),
      body: ListView(children: buildExampleButtons(context)),
    );
  }

  List<Widget> buildExampleButtons(BuildContext context) {
    final keys = examples.keys.toList();
    return [
      for (int i = 0; i < keys.length; i++)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: ElevatedButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AlignmentDetailPage(initialIndex: i)),
            ),
            child: Text(keys[i]),
          ),
        ),
    ];
  }
}

class AlignmentDetailPage extends StatefulWidget {
  final int initialIndex;
  const AlignmentDetailPage({super.key, required this.initialIndex});

  @override
  State<AlignmentDetailPage> createState() => _AlignmentDetailPageState();
}

class _AlignmentDetailPageState extends State<AlignmentDetailPage> {
  late int index = widget.initialIndex;
  final keys = examples.keys.toList();

  @override
  Widget build(BuildContext context) {
    final label = keys[index];
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.teal, title: Text('TASK 4 - $lastName')),
      body: Container(
        color: const Color(0xFFFAF6FF),
        child: Center(child: buildLabelAndExample(label)),
      ),
      bottomNavigationBar: buildNavButtons(),
    );
  }

  Widget buildLabelAndExample(String label) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
      const SizedBox(height: 10),
      examples[label]!(),
    ],
  );

  Widget buildNavButtons() => Padding(
    padding: const EdgeInsets.all(12.0),
    child: Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: index > 0 ? () => setState(() => index--) : null,
            child: const Text('Previous'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: index < keys.length - 1 ? () => setState(() => index++) : null,
            child: const Text('Next'),
          ),
        ),
      ],
    ),
  );
}