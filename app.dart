import 'dart:io';
import 'dart:math';

void guessTheNumber(rangeNumber) {
  final int numberToGuess = Random().nextInt(rangeNumber) + 1;
  print('Welcome to the Guess the Number Game!');
  print('Your task is to guess the number between 1 and $rangeNumber.');

  int attempts = 0;
  int? guessedNumber;

  while (true) {
    // (guessedNumber != numberToGuess) also works

    // Keep track of the number of attempts
    attempts++; 

    // Read user input
    stdout.write('Enter your guess: ');
    String? userInput = stdin.readLineSync();
    if (userInput == null) {
      print('Please enter a valid number.');
      continue;
    }

    // Parse the user input to an integer
    guessedNumber = int.tryParse(userInput);
    if (guessedNumber == null) {
      print('Please enter a valid number.');
      continue;
    }

    // Core logic: Compare the input with the random number
    if (guessedNumber < numberToGuess) {
      print('Too low! Try again.');
    } else if (guessedNumber > numberToGuess) {
      print('Too high! Try again.');
    } else {
      print('Congratulations! You guessed the number!');
      break;
    }
  }
  print('You took $attempts attempts to guess the number.');
}

void main() {
  print('Hello, World!');

  guessTheNumber(10);
}
