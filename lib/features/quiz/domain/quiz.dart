class Quiz {
  final int id;
  final String text;
  final String audio;
  final String answer;

  const Quiz({
    required this.id,
    required this.text,
    required this.audio,
    required this.answer,
  });

  factory Quiz.fromJson(Map<String, dynamic> json) => Quiz(
    id: json['id'] as int,
    text: json['text'] as String,
    audio: json['audio'] as String,
    answer: json['answer'] as String,
  );
}
