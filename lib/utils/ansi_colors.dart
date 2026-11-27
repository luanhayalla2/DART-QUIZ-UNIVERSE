// ANSI color utilities for console output
// Use these functions to wrap strings with color codes.

class AnsiColors {
  static const reset = '\x1B[0m';
  static const bold = '\x1B[1m';

  static const red = '\x1B[31m';
  static const green = '\x1B[32m';
  static const yellow = '\x1B[33m';
  static const blue = '\x1B[34m';
  static const magenta = '\x1B[35m';
  static const cyan = '\x1B[36m';
  static const white = '\x1B[37m';

  static String colorize(String text, String colorCode) => '$colorCode$text$reset';

  static String success(String text) => colorize(text, green);
  static String error(String text) => colorize(text, red);
  static String warning(String text) => colorize(text, yellow);
  static String info(String text) => colorize(text, cyan);
}
