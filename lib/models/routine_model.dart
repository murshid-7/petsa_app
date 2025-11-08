class RoutineTask {
  final String id;
  final String description;
  final bool isCompleted;
  final DateTime date;

  RoutineTask({
    required this.id,
    required this.description,
    required this.isCompleted,
    required this.date,
  });
}

// Sample data
final sampleRoutines = [
  //hggdggddfuydeyugequyg
  //eweqvegvegegwegq
  //ewewqeqweqeqcewqgheqcwewehg
  RoutineTask(
    id: '1',
    description: 'Walk 30-45 minute and serve a high-quality, balanced meal.',
    isCompleted: true,
    date: DateTime(2024, 9, 24),
  ),
  RoutineTask(
    id: '2',
    description: 'Interactive play session with toys like a frisbee or ball and offer a light snack or healthy treat.',
    isCompleted: false,
    date: DateTime(2024, 9, 24),
  ),
  RoutineTask(
    id: '3',
    description: 'Serve their second balanced meal, ensuring proper portion size based on activity level.',
    isCompleted: false,
    date: DateTime(2024, 9, 24),
  ),
];
