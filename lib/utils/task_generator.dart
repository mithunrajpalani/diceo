import 'dart:math';
import '../models/task_box.dart';

class TaskGenerator {
  static Map<int, TaskBox> generateTaskBoxes() {
    final random = Random();
    final Map<int, TaskBox> taskBoxes = {};
    final usedPositions = <int>{};
    
    // List of specific generic tasks
    final List<Map<String, dynamic>> genericTasks = [
      {'type': TaskType.moveForward3, 'title': 'Momentum Boost', 'desc': 'Go forward 3 steps'},
      {'type': TaskType.moveForward5, 'title': 'Super Sprint', 'desc': 'Go forward 5 steps'},
      {'type': TaskType.moveForward5, 'title': 'Power Surge', 'desc': 'Go forward 5 steps'},
      {'type': TaskType.goBack3, 'title': 'Stumble', 'desc': 'Go back 3 steps'},
      {'type': TaskType.goBack5, 'title': 'Wrong Turn', 'desc': 'Go back 5 steps'},
      {'type': TaskType.moveForward5, 'title': 'Fast Lane', 'desc': 'Go forward 5 spaces'},
      {'type': TaskType.goBack5, 'title': 'Traffic Jam', 'desc': 'Go back 5 spaces'},
      {'type': TaskType.moveForward4, 'title': 'Pepsi Break', 'desc': 'Refreshing Pepsi - go forward 4 spaces'},
      {'type': TaskType.extraTurn, 'title': 'Bonus Round', 'desc': 'Take an extra turn'},
      {'type': TaskType.moveForward5, 'title': 'Smooth Sailing', 'desc': 'Go forward 5 paces'},
      {'type': TaskType.skipNext1Turn, 'title': 'Rest Stop', 'desc': 'Miss a turn'},
      {'type': TaskType.extraTurn, 'title': 'Winning Streak', 'desc': 'Take an extra turn'},
      {'type': TaskType.skipNext1Turn, 'title': 'Slow Motion', 'desc': 'Miss 1 turn'},
      {'type': TaskType.moveForward5, 'title': 'Big Leap', 'desc': 'Go forward 5 steps'},
      {'type': TaskType.moveForward3, 'title': 'Small Step', 'desc': 'Go forward 3 steps'},
      {'type': TaskType.moveForward3, 'title': 'Lucky Find', 'desc': 'Go forward 3 paces'},
      {'type': TaskType.goBack5, 'title': 'Pit Fall', 'desc': 'Go back 5 steps'},
      {'type': TaskType.moveForward6, 'title': 'Mega Boost', 'desc': 'Move forward 6 steps'},
      {'type': TaskType.moveForward3, 'title': 'Energy Drink', 'desc': 'Have a Pepsi - forward 3 steps'},
      {'type': TaskType.extraTurn, 'title': 'Golden Chance', 'desc': 'Take an extra turn'},
      {'type': TaskType.skipNext1Turn, 'title': 'Obstacle', 'desc': 'Miss a turn'},
      {'type': TaskType.extraTurn, 'title': 'Free Pass', 'desc': 'Take an extra turn'},
    ];

    // List of social tasks
    final List<TaskType> socialTypes = [
      TaskType.truthOrDare,
      TaskType.singSong,
      TaskType.pickupLine,
      TaskType.tellJoke,
      TaskType.complimentPlayer,
      TaskType.groupHuddle,
      TaskType.shareSecret,
      TaskType.dance,
      TaskType.watchExchange,
      TaskType.accentChallenge,
      TaskType.phoneConfession,
      TaskType.silentTurn,
      TaskType.movieDialogue,
      TaskType.mimicPlayer,
      TaskType.reverseName,
      TaskType.noThumbs,
      TaskType.freeze,
      TaskType.rhymeTime,
      TaskType.slowMo,
      TaskType.robotTalk,
      TaskType.animalInstinct,
      TaskType.shadowArt,
      TaskType.emojiCharades,
      TaskType.theBard,
      TaskType.spreadTheLove,
      TaskType.secretHandshake,
    ];

    // Add all generic tasks at random positions
    for (var taskInfo in genericTasks) {
      int position;
      do {
        position = 5 + random.nextInt(91);
      } while (usedPositions.contains(position) || position == 100);
      
      taskBoxes[position] = TaskBox(
        position: position,
        type: taskInfo['type'],
        customTitle: taskInfo['title'],
        customDescription: taskInfo['desc'],
      );
      usedPositions.add(position);
    }

    // Add social tasks
    while (taskBoxes.length < 32) {
      final position = 5 + random.nextInt(91);
      if (usedPositions.contains(position) || position == 100) continue;
      
      final taskType = socialTypes[random.nextInt(socialTypes.length)];
      taskBoxes[position] = TaskBox(
        position: position,
        type: taskType,
      );
      usedPositions.add(position);
    }
    
    return taskBoxes;
  }
}
