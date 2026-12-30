class Lesson {
  final String id;
  final String title;
  final String level;
  final String summary;
  final String body;
  final String imageAsset;

  const Lesson({
    required this.id,
    required this.title,
    required this.level,
    required this.summary,
    required this.body,
    this.imageAsset = '',
  });
}

class Course {
  final String id;
  final String title;
  final String level;
  final String description;
  final String icon;
  final List<Lesson> lessons;

  const Course({
    required this.id,
    required this.title,
    required this.level,
    required this.description,
    required this.icon,
    required this.lessons,
  });
}

const academyCourses = <Course>[
  Course(
    id: 'ev3-foundations',
    title: 'EV3 Foundations',
    level: 'Beginner',
    description: 'Understand the EV3 brick, ports, motors and essential parts.',
    icon: '🧱',
    lessons: [
      Lesson(
        id: 'ev3-01',
        title: 'Meet the EV3 Brick',
        level: 'Beginner',
        summary: 'The EV3 brick is the programmable controller of your robot.',
        body: '''The EV3 Intelligent Brick is the control unit of a LEGO MINDSTORMS EV3 robot. It runs programs, receives information from sensors and sends commands to motors.

Key areas to identify:
• Display: shows menus, status and basic feedback.
• Buttons: navigate menus and select options.
• Input ports 1–4: connect compatible sensors.
• Output ports A–D: connect motors.
• USB and wireless options: support supported data connections.
• Battery compartment: supplies power.

Activity: Find the input and output ports on your EV3 brick. Explain why a sensor is connected to an input port and a motor to an output port.''',
      ),
      Lesson(
        id: 'ev3-02',
        title: 'Motors and Movement',
        level: 'Beginner',
        summary: 'Learn how the EV3 motors create controlled movement.',
        body: '''EV3 robots commonly use Large Motors for driving and Medium Motors for mechanisms such as a small arm or attachment.

Important ideas:
• Motor power controls the strength and speed setting.
• Rotations or degrees describe how far a motor turns.
• A motor can run for a time, distance, rotations or until a condition is met.
• Two drive motors can be coordinated to move a robot forward, backward or turn.

Activity: Sketch a two-wheel robot and label the motor connected to each wheel.''',
      ),
      Lesson(
        id: 'ev3-03',
        title: 'Sensors and Inputs',
        level: 'Beginner',
        summary: 'Discover how sensors help a robot respond to its environment.',
        body: '''Sensors provide information to a robot's program.

Common EV3 sensors:
• Touch sensor: detects a press or release.
• Colour sensor: detects colour, reflected light or ambient light.
• Ultrasonic sensor: measures distance to nearby objects.
• Gyro sensor: measures rotational movement and angle.

A sensor does not make a decision by itself. The program reads its value and decides what the robot should do.

Activity: Give one example of a situation where a colour sensor would be useful.''',
      ),
    ],
  ),
  Course(
    id: 'ev3-programming',
    title: 'EV3 Programming',
    level: 'Beginner',
    description: 'Build a strong foundation in visual programming logic.',
    icon: '💻',
    lessons: [
      Lesson(
        id: 'prog-01',
        title: 'What Is a Program?',
        level: 'Beginner',
        summary: 'A program is a sequence of instructions that tells a robot what to do.',
        body: '''A robot program is a set of instructions arranged in a logical order.

A simple driving program might:
1. Start.
2. Set the left and right motors to move forward.
3. Run the motors for a chosen duration or distance.
4. Stop the motors.
5. End.

Programs need clear instructions. If the order changes, the robot's behaviour may change too.

Key concept: sequence means instructions are carried out in order.''',
      ),
      Lesson(
        id: 'prog-02',
        title: 'Loops and Repetition',
        level: 'Intermediate',
        summary: 'Use loops when a robot must repeat a set of instructions.',
        body: '''A loop repeats one or more instructions.

Examples:
• Repeat a motor action three times.
• Keep checking a sensor while a robot is moving.
• Repeat a sequence until a condition becomes true.

Loops reduce duplicated instructions and help create responsive robot behaviour.

Challenge: Describe a robot task that would benefit from repeating a sensor check.''',
      ),
      Lesson(
        id: 'prog-03',
        title: 'Switches and Decisions',
        level: 'Intermediate',
        summary: 'Use conditions to make a robot choose between actions.',
        body: '''A conditional decision allows a program to choose an action based on information.

Example logic:
IF the touch sensor is pressed:
    stop the motors
ELSE:
    continue moving

A switch structure can use sensor readings or other conditions. Test both possible paths to make sure the program behaves as expected.''',
      ),
    ],
  ),
  Course(
    id: 'robot-design',
    title: 'Robot Design & Mechanics',
    level: 'Intermediate',
    description: 'Explore stable structures, wheels, gears and mechanisms.',
    icon: '⚙️',
    lessons: [
      Lesson(
        id: 'design-01',
        title: 'Building a Stable Robot',
        level: 'Beginner',
        summary: 'Learn why balance and a strong frame matter.',
        body: '''A good robot begins with a stable frame.

Design principles:
• Keep the structure rigid.
• Secure motors firmly to the frame.
• Keep wheels aligned.
• Place heavy components thoughtfully.
• Leave access to the battery and ports.
• Check that moving parts do not collide with the frame.

Activity: Draw a basic two-wheel drive robot and identify three ways to improve its stability.''',
      ),
      Lesson(
        id: 'design-02',
        title: 'Gears and Mechanical Advantage',
        level: 'Advanced',
        summary: 'Understand how gear ratios affect speed and torque.',
        body: '''Gears transfer rotation between shafts.

A gear ratio compares the number of teeth on two meshing gears. A larger driven gear generally turns more slowly but can provide greater output torque, while a smaller driven gear generally turns faster with less output torque, assuming similar conditions.

Always check that gears mesh correctly and that axles are supported.

Challenge: Explain why a robot arm may need a gear arrangement that favours torque over speed.''',
      ),
    ],
  ),
  Course(
    id: 'advanced-autonomy',
    title: 'Advanced Robotics Logic',
    level: 'Advanced',
    description: 'Plan autonomous behaviour using sensors and algorithms.',
    icon: '🤖',
    lessons: [
      Lesson(
        id: 'auto-01',
        title: 'Designing a Line-Following Algorithm',
        level: 'Advanced',
        summary: 'Use colour sensor readings to guide a robot along a line.',
        body: '''A line-following robot uses sensor readings to estimate its position relative to a track.

A simple approach:
1. Read reflected-light intensity.
2. Compare the reading with a chosen threshold.
3. Adjust left and right motor power.
4. Repeat the process as the robot moves.

Real tracks may have changing light conditions, so calibrate the sensor and test on the actual surface.

Extension: Investigate proportional control, where the size of the correction depends on the size of the sensor error.''',
      ),
      Lesson(
        id: 'auto-02',
        title: 'Testing and Debugging',
        level: 'Advanced',
        summary: 'Find errors systematically and improve robot reliability.',
        body: '''Debugging is the process of finding and correcting problems.

A useful method:
• Reproduce the problem.
• Check connections and port assignments.
• Test one part of the program at a time.
• Observe sensor values.
• Change one variable at a time.
• Record the result and repeat.

A reliable robot is built through testing, measurement and improvement.''',
      ),
    ],
  ),
];
