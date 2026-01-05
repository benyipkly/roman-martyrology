import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/martyrology_entry.dart';
import '../data/sample_data.dart';
import '../theme/app_theme.dart';

class MartyrologyScreen extends StatefulWidget {
  const MartyrologyScreen({super.key});

  @override
  State<MartyrologyScreen> createState() => _MartyrologyScreenState();
}

class _MartyrologyScreenState extends State<MartyrologyScreen> {
  DateTime _currentDate = DateTime(2024, 1, 6); // Default to sample data date

  void _changeDate(int days) {
    setState(() {
      _currentDate = _currentDate.add(Duration(days: days));
    });
  }

  @override
  Widget build(BuildContext context) {
    // For demo, we might want to force Jan 6 if it's the only real data
    // typically in a real app we'd load correct data.
    // Let's stick to the sample date logic if data is missing, or just show the UI for now.
    final entry = SampleData.getEntryForDate(_currentDate);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Roman Martyrology',
          style: TextStyle(fontFamily: 'Cinzel'),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _currentDate,
                firstDate: DateTime(2023),
                lastDate: DateTime(2025),
                builder: (context, child) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: ColorScheme.light(
                        primary: AppTheme.rubricRed,
                        onPrimary: AppTheme.paperBackground,
                        onSurface: AppTheme.textBlack,
                      ),
                    ),
                    child: child!,
                  );
                },
              );
              if (picked != null) {
                setState(() => _currentDate = picked);
              }
            },
          ),
        ],
      ),
      body: GestureDetector(
        onHorizontalDragEnd: (details) {
          if (details.primaryVelocity! > 0) {
            _changeDate(-1); // Swipe Right -> Previous Day
          } else if (details.primaryVelocity! < 0) {
            _changeDate(1); // Swipe Left -> Next Day
          }
        },
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            // Optional: Add a subtle paper texture image if we had one
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    entry.dateString.toUpperCase(),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppTheme.rubricRed,
                      letterSpacing: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 8),
                Center(
                  child: Text(
                    entry.moonPhase,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontStyle: FontStyle.italic,
                      color: AppTheme.textBlack.withOpacity(0.7),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.0),
                  child: Divider(
                    color: AppTheme.rubricRed,
                    thickness: 1.5,
                    indent: 40,
                    endIndent: 40,
                  ),
                ),

                if (entry.solemnity != null) ...[
                  _buildSolemnity(context, entry.solemnity!),
                  const SizedBox(height: 24),
                ],

                ...entry.saints.map(
                  (saint) => _buildSaintEntry(context, saint),
                ),

                const SizedBox(height: 48),
                Center(
                  child: Text(
                    "☩ And elsewhere, many other holy martyrs, confessors, and holy virgins.\n\n℟. Thanks be to God.",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSolemnity(BuildContext context, String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.rubricRed, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.headlineMedium,
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildSaintEntry(BuildContext context, SaintEntry saint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style: Theme.of(context).textTheme.bodyLarge,
              children: [
                if (saint.location.isNotEmpty)
                  TextSpan(
                    text: "${saint.location}. ",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.rubricRed,
                    ),
                  ),
                TextSpan(
                  text:
                      "${saint.name}${saint.title.isNotEmpty ? ', ${saint.title}' : ''}. ",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: saint.description),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Icon(
              Icons.trip_origin,
              size: 8,
              color: AppTheme.rubricRed.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }
}
