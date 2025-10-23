
class Task {
  String _title;
  String _description;
  bool _isCompleted = false;

  // Constructor
  Task(this._title, this._description);

  // Getter for title
  String get title => _title;

  // Setter for title with validation
  set title(String value) {
    if (value.isEmpty) {
      throw Exception('Task titles cannot be empty');
    }
    _title = value;
  }

  // Getter for description
  String get description => _description;

  set description(String value) {
    _description = value.trim();
  }

  // Getter for completion state
  bool get isCompleted => _isCompleted;

  // Setter for completion state
  set isCompleted(bool value) {
    _isCompleted = value;
  }

  // Computed getter (just for fun)
  String get statusText => _isCompleted ? 'Completed' : 'Pending';
}
