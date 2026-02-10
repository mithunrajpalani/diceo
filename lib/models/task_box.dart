enum TaskType {
  // Movement
  goBack3,
  goBack5,
  goBack10,
  moveForward3,
  moveForward4,
  moveForward5,
  moveForward6,
  
  // Turn Based
  skipNext1Turn,
  skipNext2Turns,
  opponentLosesTurn,
  extraTurn,
  reverseTurnOrder,
  
  // Social/Interactive
  truthOrDare,
  singSong,
  pickupLine,
  tellJoke,
  complimentPlayer,
  groupHuddle, // New social task
  shareSecret,
  dance,
  watchExchange,
  accentChallenge,
  phoneConfession,
  silentTurn,
  movieDialogue,
  mimicPlayer,
  reverseName,
  noThumbs,
  freeze,
  rhymeTime,
  slowMo,
  robotTalk,
  animalInstinct,
  shadowArt,
  emojiCharades,
  theBard,
  spreadTheLove,
  secretHandshake,
  
  // Mystery
  randomSurprise,
}

class TaskBox {
  final int position;
  final TaskType type;
  final String? customTitle;
  final String? customDescription;

  TaskBox({
    required this.position,
    required this.type,
    this.customTitle,
    this.customDescription,
  });

  String get icon => getIconForType(type);
  String get title => customTitle ?? getTitleForType(type);
  String get description => customDescription ?? getDescriptionForType(type);

  static String getIconForType(TaskType type) {
    switch (type) {
      case TaskType.goBack3:
      case TaskType.goBack5:
      case TaskType.goBack10:
        return '🏏'; // Cricket bat
      case TaskType.moveForward3:
      case TaskType.moveForward4:
      case TaskType.moveForward5:
      case TaskType.moveForward6:
        return '☄️'; // Fast ball
      case TaskType.skipNext1Turn:
      case TaskType.skipNext2Turns:
      case TaskType.opponentLosesTurn:
        return '☝️'; // Umpire out
      case TaskType.extraTurn:
        return '🌟';
      case TaskType.reverseTurnOrder:
        return '🔄';
      case TaskType.truthOrDare:
        return '🎭';
      case TaskType.singSong:
        return '🎤';
      case TaskType.pickupLine:
        return '💬';
      case TaskType.tellJoke:
        return '😂';
      case TaskType.complimentPlayer:
        return '🤝';
      case TaskType.groupHuddle:
        return '👥';
      case TaskType.shareSecret:
        return '🤫';
      case TaskType.dance:
        return '💃';
      case TaskType.watchExchange:
        return '⌚';
      case TaskType.accentChallenge:
        return '🌍';
      case TaskType.phoneConfession:
        return '📱';
      case TaskType.silentTurn:
        return '🤫';
      case TaskType.movieDialogue:
        return '🎬';
      case TaskType.mimicPlayer:
        return '👥';
      case TaskType.reverseName:
        return '🔡';
      case TaskType.noThumbs:
        return '🖐️';
      case TaskType.freeze:
        return '🗿';
      case TaskType.rhymeTime:
        return '📜';
      case TaskType.slowMo:
        return '⏳';
      case TaskType.robotTalk:
        return '🤖';
      case TaskType.animalInstinct:
        return '🦁';
      case TaskType.shadowArt:
        return '👤';
      case TaskType.emojiCharades:
        return '🎭';
      case TaskType.theBard:
        return '📖';
      case TaskType.spreadTheLove:
        return '💖';
      case TaskType.secretHandshake:
        return '🤝';
      case TaskType.randomSurprise:
        return '🎁';
    }
  }

  static String getTitleForType(TaskType type) {
    switch (type) {
      case TaskType.truthOrDare:
        return 'Truth or Dare!';
      case TaskType.singSong:
        return 'Sing a Song!';
      case TaskType.pickupLine:
        return 'Pickup Line!';
      case TaskType.tellJoke:
        return 'Tell a Joke!';
      case TaskType.complimentPlayer:
        return 'Friendly Compliment!';
      case TaskType.groupHuddle:
        return 'Group Huddle!';
      case TaskType.shareSecret:
        return 'Tell a Secret!';
      case TaskType.dance:
        return 'Dance Time!';
      case TaskType.watchExchange:
        return 'Watch Exchange!';
      case TaskType.accentChallenge:
        return 'Accent Challenge!';
      case TaskType.phoneConfession:
        return 'Phone Confession!';
      case TaskType.silentTurn:
        return 'Silent Treatment!';
      case TaskType.movieDialogue:
        return 'Movie Buff!';
      case TaskType.mimicPlayer:
        return 'Mimic Master!';
      case TaskType.reverseName:
        return 'Backward Name!';
      case TaskType.noThumbs:
        return 'No Thumbs!';
      case TaskType.freeze:
        return 'Freeze!';
      case TaskType.rhymeTime:
        return 'Poet\'s Curse';
      case TaskType.slowMo:
        return 'Slow Motion';
      case TaskType.robotTalk:
        return 'AI Takeover';
      case TaskType.animalInstinct:
        return 'Animal Soul';
      case TaskType.shadowArt:
        return 'Shadow Puppet';
      case TaskType.emojiCharades:
        return 'Digital Mime';
      case TaskType.theBard:
        return 'Story Weaver';
      case TaskType.spreadTheLove:
        return 'Compliment War';
      case TaskType.secretHandshake:
        return 'Secret Handshake';
      default:
        return 'Cricket Event!';
    }
  }

  static String getDescriptionForType(TaskType type) {
    switch (type) {
      case TaskType.goBack3:
        return 'Move back 3 steps';
      case TaskType.goBack5:
        return 'Move back 5 steps';
      case TaskType.goBack10:
        return 'Move back 10 steps';
      case TaskType.moveForward3:
        return 'Move forward 3 steps';
      case TaskType.moveForward4:
        return 'Move forward 4 steps';
      case TaskType.moveForward5:
        return 'Move forward 5 steps';
      case TaskType.moveForward6:
        return 'Move forward 6 steps';
      case TaskType.skipNext1Turn:
        return 'Skip your next turn';
      case TaskType.skipNext2Turns:
        return 'Skip your next 2 turns';
      case TaskType.opponentLosesTurn:
        return 'Next player loses their turn';
      case TaskType.extraTurn:
        return 'Get an extra turn!';
      case TaskType.reverseTurnOrder:
        return 'Turn order is reversed';
      case TaskType.truthOrDare:
        return 'Choose Truth or Dare and complete it to stay here!';
      case TaskType.singSong:
        return 'Sing a verse of any song for your friends!';
      case TaskType.pickupLine:
        return 'Tell a cheesy pickup line to another player!';
      case TaskType.tellJoke:
        return 'Make your friends laugh with a joke!';
      case TaskType.complimentPlayer:
        return 'Say something nice about the player to your right!';
      case TaskType.groupHuddle:
        return 'Everyone share one fun thing they like about this group!';
      case TaskType.shareSecret:
        return 'Share a small secret with the group!';
      case TaskType.dance:
        return 'Show off your best dance moves for 30 seconds!';
      case TaskType.watchExchange:
        return 'Wear the watch of the person to your left for 1 hour!';
      case TaskType.accentChallenge:
        return 'Talk in a random accent until your next turn!';
      case TaskType.phoneConfession:
        return 'Show your last used emoji and explain why you used it!';
      case TaskType.silentTurn:
        return 'You must remain completely silent until your next turn!';
      case TaskType.movieDialogue:
        return 'Recite a famous movie dialogue with full drama!';
      case TaskType.mimicPlayer:
        return 'Mimic the last player\'s actions for a full round!';
      case TaskType.reverseName:
        return 'You must refer to everyone by their name spelled backwards!';
      case TaskType.noThumbs:
        return 'Try to pick up your drink or phone without using your thumbs!';
      case TaskType.freeze:
        return 'You must remain completely still like a statue until your next turn!';
      case TaskType.rhymeTime:
        return 'Everything you say must rhyme until your next turn!';
      case TaskType.slowMo:
        return 'You must speak and move in extreme slow motion until your next turn!';
      case TaskType.robotTalk:
        return 'Speak only like a robot (monotone and beep-boops) until your next turn!';
      case TaskType.animalInstinct:
        return 'Make an animal sound before every sentence you speak until your next turn!';
      case TaskType.shadowArt:
        return 'Make a shadow puppet on the wall and have others guess what it is!';
      case TaskType.emojiCharades:
        return 'Act out a random emoji without speaking and have others guess it!';
      case TaskType.theBard:
        return 'Start a story with one sentence; every other player must add a sentence to it!';
      case TaskType.spreadTheLove:
        return 'Give a genuine and unique compliment to every player in the room!';
      case TaskType.secretHandshake:
        return 'Create and perform a complex secret handshake with the player to your left!';
      case TaskType.randomSurprise:
        return 'Random effect - could be good or bad!';
    }
  }
}
