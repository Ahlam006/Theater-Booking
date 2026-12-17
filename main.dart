
void main() {
  print('Welcome To Our Theater');

  List<List<String>> seats = [
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
  ];

  Map<String, String> bookings = {};

  while (true) {
    print('press 1 to book new seat');
    print('press 2 to show the theater seats');
    print('press 3 to show users data');
    print('press 4 to exit');
    print('input=> ');
    String choice = stdin.readLineSync()!;

    if (choice == '1') {
      print('Enter row (1-5):');
      int row = int.parse(stdin.readLineSync()!);
      print('Enter column (1-5):');
      int col = int.parse(stdin.readLineSync()!);

      if (seats[row - 1][col - 1] == 'B') {
        print('Sorry, this seat is already booked!');
      } else {
        print('Enter your name:');
        String name = stdin.readLineSync()!;
        print('Enter your phone number:');
        String phone = stdin.readLineSync()!;

        seats[row - 1][col - 1] = 'B';
        bookings['$row,$col'] = name + ' - ' + phone;
        print('Seat booked successfully!');
      }
    } else if (choice == '2') {
      print('Theater Seats:');
      for (int i = 0; i < 5; i++) {
        print(seats[i]);
      }
    } else if (choice == '3') {
      print('Users Booking Details:');
      for (int i = 0; i < seats.length; i++) {
        for (int j = 0; j < seats[i].length; j++) {
          if (seats[i][j] == 'B') {
            String key = '${i + 1},${j + 1}';
            print('Seat $key: ${bookings[key]}');
          }
        }
      }
    } else if (choice == '4') {
      print('See You Back');
      break;
    }
  }
}
