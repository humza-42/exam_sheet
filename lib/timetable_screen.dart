import 'package:flutter/material.dart';

class TimetableScreen extends StatefulWidget {
  final int numberOfDays;

  const TimetableScreen({super.key, required this.numberOfDays});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
  late List<String> subjects;
  late List<String> days;
  late List<String> classes;

  // 2D list to store selected classes: [day][subject] = list of selected classes
  late List<List<List<String>>> selectedClasses;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  void _initializeData() {
    // Initialize days based on selection - these will be the ROWS
    days = _getDays(widget.numberOfDays);

    // Initialize subjects - these will be the COLUMNS
    subjects = [
      'Math',
      'Science',
      'English',
      'History',
      'Physics',
      'Chemistry',
    ];

    // Initialize classes (you can modify this list)
    classes = [
      'Class 1',
      'Class 2',
      'Class 3',
      'Class 4',
      'Class 5',
      'Class 6',
      'Class 7',
      'Class 8',
      'Class 9',
      'Class 10',
    ];

    // Initialize selected classes with empty lists
    selectedClasses = List.generate(
      days.length, // Rows: Days
      (dayIndex) => List.generate(
        subjects.length, // Columns: Subjects
        (subjectIndex) => [], // Empty list for each cell
      ),
    );
  }

  List<String> _getDays(int numberOfDays) {
    const dayNames = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return dayNames.sublist(0, numberOfDays);
  }

  void _showClassSelectionDialog(int dayIndex, int subjectIndex) {
    List<String> currentSelection = List.from(
      selectedClasses[dayIndex][subjectIndex],
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select Classes for ${days[dayIndex]} - ${subjects[subjectIndex]}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'Maximum 2 classes can be selected',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
                const SizedBox(height: 16),

                // Selected classes chips
                if (currentSelection.isNotEmpty) ...[
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: currentSelection.map((classItem) {
                      return Chip(
                        label: Text(classItem),
                        onDeleted: () {
                          setState(() {
                            currentSelection.remove(classItem);
                          });
                        },
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer,
                        labelStyle: TextStyle(
                          color: Theme.of(
                            context,
                          ).colorScheme.onPrimaryContainer,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                ],

                // Available classes
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Available Classes:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: classes
                            .where(
                              (classItem) =>
                                  !currentSelection.contains(classItem),
                            )
                            .map((classItem) {
                              return FilterChip(
                                label: Text(classItem),
                                selected: currentSelection.contains(classItem),
                                onSelected: (selected) {
                                  setState(() {
                                    if (selected &&
                                        currentSelection.length < 7) {
                                      currentSelection.add(classItem);
                                    } else if (!selected) {
                                      currentSelection.remove(classItem);
                                    } else {
                                      // Show error if trying to select more than 2
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Maximum 2 classes allowed',
                                          ),
                                          backgroundColor: Theme.of(
                                            context,
                                          ).colorScheme.error,
                                        ),
                                      );
                                    }
                                  });
                                },
                                backgroundColor: Theme.of(
                                  context,
                                ).colorScheme.surfaceVariant,
                                selectedColor: Theme.of(
                                  context,
                                ).colorScheme.primaryContainer,
                                labelStyle: TextStyle(
                                  color: currentSelection.contains(classItem)
                                      ? Theme.of(
                                          context,
                                        ).colorScheme.onPrimaryContainer
                                      : Theme.of(
                                          context,
                                        ).colorScheme.onSurfaceVariant,
                                ),
                              );
                            })
                            .toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: () {
                        setState(() {
                          selectedClasses[dayIndex][subjectIndex] =
                              currentSelection;
                        });
                        Navigator.pop(context);
                      },
                      child: const Text('Save'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Timetable'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addNewClass,
            tooltip: 'Add New Class',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Info chip
            Chip(
              label: Text('${widget.numberOfDays} Days Timetable'),
              backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
            ),
            const SizedBox(height: 16),

            // Classes Legend
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Available Classes:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: classes.map((classItem) {
                      return Chip(
                        label: Text(classItem),
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer,
                        labelStyle: TextStyle(
                          color: Theme.of(
                            context,
                          ).colorScheme.onPrimaryContainer,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Timetable
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Table(
                      border: TableBorder.all(
                        color: Theme.of(context).colorScheme.outline,
                        width: 1,
                      ),
                      columnWidths: {
                        0: const FixedColumnWidth(120), // Day column
                        for (int i = 1; i <= subjects.length; i++)
                          i: const FixedColumnWidth(
                            160,
                          ), // Slightly wider for multiple classes
                      },
                      children: [
                        // Header row with subjects
                        TableRow(
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).colorScheme.primaryContainer,
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(
                                'Day/Subject',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ),
                            ...subjects.map((subject) {
                              return Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Text(
                                  subject,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onPrimaryContainer,
                                  ),
                                ),
                              );
                            }).toList(),
                          ],
                        ),
                        // Day rows
                        ...days.asMap().entries.map((dayEntry) {
                          final dayIndex = dayEntry.key;
                          final day = dayEntry.value;

                          return TableRow(
                            children: [
                              // Day cell
                              Container(
                                padding: const EdgeInsets.all(16),
                                child: Text(
                                  day,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              // Subject cells with class selection
                              ...subjects.asMap().entries.map((subjectEntry) {
                                final subjectIndex = subjectEntry.key;
                                final selectedClassList =
                                    selectedClasses[dayIndex][subjectIndex];

                                return Container(
                                  height:
                                      90, // Slightly taller for multiple classes
                                  padding: const EdgeInsets.all(8),
                                  child: InkWell(
                                    onTap: () => _showClassSelectionDialog(
                                      dayIndex,
                                      subjectIndex,
                                    ),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.outline,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                        color: selectedClassList.isNotEmpty
                                            ? Theme.of(
                                                context,
                                              ).colorScheme.primaryContainer
                                            : Theme.of(
                                                context,
                                              ).colorScheme.surfaceVariant,
                                      ),
                                      child: Center(
                                        child: selectedClassList.isEmpty
                                            ? Text(
                                                'Tap to select classes',
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  color: Theme.of(
                                                    context,
                                                  ).colorScheme.outline,
                                                ),
                                              )
                                            : Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  for (
                                                    int i = 0;
                                                    i <
                                                        selectedClassList
                                                            .length;
                                                    i++
                                                  )
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            vertical: 2.0,
                                                          ),
                                                      child: Text(
                                                        selectedClassList[i],
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          color: Theme.of(context)
                                                              .colorScheme
                                                              .onPrimaryContainer,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  if (selectedClassList
                                                          .length ==
                                                      1)
                                                    const SizedBox(height: 8),
                                                ],
                                              ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ],
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _addNewClass() {
    String newClass = '';

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add New Class',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 20),
                TextField(
                  onChanged: (value) => newClass = value,
                  decoration: const InputDecoration(
                    labelText: 'Class Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: () {
                        if (newClass.isNotEmpty) {
                          setState(() {
                            classes.add(newClass);
                          });
                          Navigator.pop(context);
                        }
                      },
                      child: const Text('Add'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
