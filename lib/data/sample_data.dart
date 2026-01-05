import '../models/martyrology_entry.dart';

class SampleData {
  static final Map<int, Map<int, MartyrologyEntry>> _entries = {
    1: {
      // January
      6: MartyrologyEntry(
        date: DateTime(2024, 1, 6),
        dateString: "The Sixth Day of January",
        moonPhase: "The Twenty-Fifth Day of the Moon", // Example value
        solemnity: "The Solemnity of the Epiphany of the Lord",
        saints: [
          SaintEntry(
            name: "The Epiphany of the Lord",
            description:
                "The Solemnity of the Epiphany of the Lord, which commemorates the threefold manifestation of the great God and our Lord Jesus Christ: in Bethlehem, the infant child was adored by the Magi; in the Jordan, baptized by John, he was anointed by the Holy Spirit and called the Son by God the Father; and in Cana of Galilee, at the wedding feast, he turned water into new wine and revealed his glory.",
          ),
          SaintEntry(
            name: "Saint Macra",
            title: "Virgin and Martyr",
            location: "Rheims, Gaul",
            description:
                "In the persecution of Diocletian, she was cast into the fire by the governor Rictiovarus. Remaining uninjured, her breasts were cut off and she was thrown into a foul prison. Finally, rolling her body on sharp shards, she gave up her spirit in prayer.",
          ),
          SaintEntry(
            name: "Holy Martyrs in Africa",
            description:
                "Commemoration of many holy martyrs in Africa, who, in the persecution of Severus, were bound to stakes and consumed by fire.",
          ),
          SaintEntry(
            name: "Saint Daniel",
            title: "Deacon and Martyr",
            location: "Padua, Venetia",
            description: "Commemoration of Saint Daniel, deacon and martyr.",
          ),
          SaintEntry(
            name: "Saint Theogenes",
            title: "Martyr",
            location: "Parion, Hellespont",
            description:
                "Under the Emperor Licinius, concluding by his Christian faith the military service he had begun as a recruit, he was thrown into prison, tortured, and finally drowned in the sea.",
          ),
          SaintEntry(
            name: "Saint Florentius",
            title: "Bishop",
            location: "Vienne, Gaul",
            description: "He was present at the Council of Valence.",
          ),
          SaintEntry(
            name: "Saint Genevieve",
            title: "Virgin",
            location: "Paris, Gaul",
            description:
                "At the age of fifteen, at the urging of St. Germanus, Bishop of Auxerre, she received the veil of virgins. She strengthened the fearful city during the invasion of the Huns, and after a long life renowned for her abstinence and miracles, she fell asleep in the Lord.",
          ),
          SaintEntry(
            name: "Saint Charles of Sezze",
            title: "Religious",
            location: "Rome",
            description:
                "Of the Order of Friars Minor, who, from his youth, was compelled by a desire for heavenly things and served the poor and the sick with great charity.",
          ),
          SaintEntry(
            name: "Saint Raphaela Mary of the Sacred Heart (Pedroso)",
            title: "Virgin",
            location: "Rome",
            description:
                "Founder of the Handmaids of the Sacred Heart of Jesus. After founding the congregation, she spent her life in humility and obscurity, dedicating herself to prayer and penance.",
          ),
          SaintEntry(
            name: "Saint Andrew Bessette",
            title: "Religious",
            location: "Montreal, Canada",
            description:
                "Of the Congregation of the Holy Cross. A man of humble origin and simple education, he served as a doorkeeper at the College of Notre Dame, where he became known for his great devotion to Saint Joseph and his compassionate care for the sick and afflicted.",
          ),
        ],
      ),
    },
  };

  static MartyrologyEntry getEntryForDate(DateTime date) {
    // For demo purposes, if we don't have the date, return Jan 6 or a placeholder
    final monthData = _entries[date.month];
    if (monthData != null) {
      final entry = monthData[date.day];
      if (entry != null) return entry;
    }

    // Fallback/Placeholder
    return MartyrologyEntry(
      date: date,
      dateString: "The ${date.day}th Day of ${_getMonthName(date.month)}",
      moonPhase: "The Moon",
      saints: [
        SaintEntry(
          name: "Sample Entry",
          description:
              "No data available for this specific date in this demo version. Showing Epiphany (Jan 6) as sample is available in code.",
        ),
      ],
    );
  }

  static String _getMonthName(int month) {
    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];
    return months[month - 1];
  }
}
