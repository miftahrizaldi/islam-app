import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/location_controller.dart';
import '../widgets/gradient_background.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {

  int today = DateTime.now().day;
  int selectedDay = DateTime.now().day;

  int currentMonth = DateTime.now().month;
  int currentYear = DateTime.now().year;

  // ===== DUMMY DATA =====
  final Map<int, Map<String, dynamic>> calendarData = {
    20: {
      "hijri": "5 Rajab 1447 H",
      "prayers": {
        "Subuh": "04:35",
        "Dzuhur": "11:58",
        "Ashar": "15:20",
        "Maghrib": "18:02",
        "Isya": "19:10",
      },
      "events": [
        {
          "title": "Isra Mi'raj",
          "desc": "Perjalanan Nabi Muhammad SAW",
          "reminder": false
        }
      ]
    }
  };

  final String todayDate = "Selasa, 20 Januari 2026";
  final String todayHijri = "5 Rajab 1447 H";

  List<String> days = ["Min","Sen","Sel","Rab","Kam","Jum","Sab"];

  int getDaysInMonth(int year, int month) =>
      DateTime(year, month + 1, 0).day;

  String monthName(int month) {
    const months = [
      "Januari","Februari","Maret","April","Mei","Juni",
      "Juli","Agustus","September","Oktober","November","Desember"
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {

    final accent = Theme.of(context).colorScheme.primary;
    final textColor = Theme.of(context).colorScheme.onSurface;
    final muted = Theme.of(context).textTheme.bodySmall?.color ?? Colors.grey;
    final locationLabel = context.watch<LocationController>().locationShort;
    final List eventsToday =
        calendarData[selectedDay]?["events"] ?? [];

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: accent),
        title: Text(
          "Kalender",
          style: TextStyle(
            color: textColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: GradientBackground(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ===== TODAY CARD =====
              Padding(
                padding: const EdgeInsets.all(16),
                child: _glassCard(
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(todayDate,
                              style: TextStyle(
                                  color: textColor,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(todayHijri,
                              style: TextStyle(color: muted)),
                        ],
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Icon(Icons.location_on,
                              size: 16, color: accent),
                          const SizedBox(width: 4),
                          Text(locationLabel,
                              style: TextStyle(color: muted)),
                        ],
                      )
                    ],
                  ),
                ),
              ),

              // ===== CALENDAR =====
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _glassCard(
                  child: Column(
                    children: [

                      // MONTH HEADER
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: Icon(Icons.chevron_left,
                                color: textColor),
                            onPressed: () {
                              setState(() {
                                if (currentMonth == 1) {
                                  currentMonth = 12;
                                  currentYear--;
                                } else {
                                  currentMonth--;
                                }
                              });
                            },
                          ),

                          Text(
                            "${monthName(currentMonth)} $currentYear",
                            style: TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          IconButton(
                            icon: Icon(Icons.chevron_right,
                                color: textColor),
                            onPressed: () {
                              setState(() {
                                if (currentMonth == 12) {
                                  currentMonth = 1;
                                  currentYear++;
                                } else {
                                  currentMonth++;
                                }
                              });
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      // DAYS HEADER
                      Row(
                        children: days.map((d) {
                          return Expanded(
                            child: Center(
                              child: Text(
                                d,
                                style: TextStyle(color: muted),
                              ),
                            ),
                          );
                        }).toList(),
                      ),

                      const SizedBox(height: 8),

                      // GRID
                      GridView.builder(
                        shrinkWrap: true,
                        physics:
                            const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 6,
                          crossAxisSpacing: 6,
                        ),
                        itemCount:
                            getDaysInMonth(currentYear, currentMonth),
                        itemBuilder: (context, index) {

                          int day = index + 1;
                          bool hasEvent =
                              calendarData.containsKey(day);
                          bool isSelected =
                              day == selectedDay;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedDay = day;
                              });
                              openBottomSheet(day);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? accent
                                    : hasEvent
                                        ? accent.withOpacity(0.35)
                                        : Colors.transparent,
                                borderRadius:
                                    BorderRadius.circular(10),
                                border: Border.all(
                                  color: accent.withOpacity(0.4),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  day.toString(),
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.black
                                        : textColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ===== EVENT TITLE =====
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Event Hari Ini",
                  style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // ===== EVENT LIST =====
              Expanded(
                child: eventsToday.isEmpty
                    ? Center(
                        child: Text(
                          "Tidak ada event",
                          style: TextStyle(color: muted),
                        ),
                      )
                    : ListView.builder(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: eventsToday.length,
                        itemBuilder: (context, i) {

                          final event = eventsToday[i];

                          return _glassCard(
                            child: Row(
                              children: [
                                Container(
                                  width: 10,
                                  height: 10,
                                  decoration: BoxDecoration(
                                    color: accent,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        event["title"],
                                        style: TextStyle(
                                          color: textColor,
                                          fontWeight:
                                              FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        event["desc"],
                                        style:
                                            TextStyle(color: muted),
                                      ),
                                    ],
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    setState(() {
                                      event["reminder"] =
                                          !(event["reminder"] ?? false);
                                    });
                                  },
                                  child: Text(
                                    (event["reminder"] ?? false)
                                        ? "Aktif"
                                        : "Aktifkan",
                                    style:
                                        TextStyle(color: accent),
                                  ),
                                )
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===== GLASS CARD =====
  Widget _glassCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .primary
            .withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context)
              .colorScheme
              .primary
              .withOpacity(0.25),
        ),
      ),
      child: child,
    );
  }

  // ===== BOTTOM SHEET =====
  void openBottomSheet(int day) {

    final accent = Theme.of(context).colorScheme.primary;
    final textColor =
        Theme.of(context).colorScheme.onSurface;

    final data = calendarData[day];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Text(
                "Jadwal Sholat",
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              ...(data?["prayers"] ?? {}).entries.map<Widget>((e) {
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Text(e.key,
                          style:
                              TextStyle(color: textColor)),
                      Text(e.value,
                          style:
                              TextStyle(color: accent)),
                    ],
                  ),
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }
}
