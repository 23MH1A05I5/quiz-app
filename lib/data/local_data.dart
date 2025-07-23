import 'package:adv_quiz/models/user_model.dart';

class LocalData {
  static final List<User> users = [];
  static final List<Test> tests = [
    Test(
      id: 'math1',
      subject: 'Mathematics',
      title: 'Algebra Basics',
      questions: List.generate(30, (i) => Question(
        text: 'Algebra Question ${i+1}',
        options: ['Option A', 'Option B', 'Option C', 'Option D'],
        correctAnswer: i % 4,
      )),
    ),
    Test(
      id: 'math2',
      subject: 'Mathematics',
      title: 'Algebra Basics',
      questions: [
  // Process Management
  Question(
    text: 'What is the main purpose of an operating system?',
    options: [
      'To manage hardware resources',
      'To provide a user interface',
      'To run applications',
      'All of the above'
    ],
    correctAnswer: 3,
  ),
  Question(
    text: 'Which of these is NOT a process state?',
    options: [
      'Ready',
      'Running',
      'Waiting',
      'Compiling'
    ],
    correctAnswer: 3,
  ),
  Question(
    text: 'What is a PCB (Process Control Block)?',
    options: [
      'A memory allocation table',
      'A data structure containing process information',
      'A CPU scheduling algorithm',
      'A type of system call'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'Which scheduling algorithm can lead to starvation?',
    options: [
      'Round Robin',
      'Shortest Job First (SJF)',
      'First Come First Serve (FCFS)',
      'Multilevel Queue Scheduling'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'What is a zombie process?',
    options: [
      'A process that consumes excessive CPU',
      'A terminated process that still has an entry in the process table',
      'A process waiting for I/O',
      'A process in deadlock'
    ],
    correctAnswer: 1,
  ),

  // Memory Management
  Question(
    text: 'What is virtual memory?',
    options: [
      'A type of RAM',
      'An illusion of having more memory than physically available',
      'A secondary storage device',
      'A CPU cache'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'What is thrashing?',
    options: [
      'Excessive paging leading to high disk I/O and low CPU utilization',
      'A deadlock situation',
      'A memory leak',
      'A scheduling problem'
    ],
    correctAnswer: 0,
  ),
  Question(
    text: 'Which page replacement algorithm replaces the page that will not be used for the longest time?',
    options: [
      'FIFO',
      'LRU',
      'Optimal (OPT)',
      'Clock'
    ],
    correctAnswer: 2,
  ),
  Question(
    text: 'What is the purpose of the TLB (Translation Lookaside Buffer)?',
    options: [
      'To store process states',
      'To speed up virtual-to-physical address translation',
      'To manage disk scheduling',
      'To handle interrupts'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'Which memory allocation method suffers from external fragmentation?',
    options: [
      'Paging',
      'Segmentation',
      'Virtual Memory',
      'Swapping'
    ],
    correctAnswer: 1,
  ),

  // File Systems & Storage
  Question(
    text: 'What is an inode in Unix-like systems?',
    options: [
      'A data structure storing file metadata',
      'A type of file system',
      'A disk scheduling algorithm',
      'A memory management technique'
    ],
    correctAnswer: 0,
  ),
  Question(
    text: 'Which disk scheduling algorithm services requests in the order they arrive?',
    options: [
      'FCFS (First Come First Serve)',
      'SCAN (Elevator)',
      'SSTF (Shortest Seek Time First)',
      'C-SCAN'
    ],
    correctAnswer: 0,
  ),
  Question(
    text: 'What is RAID used for?',
    options: [
      'Process synchronization',
      'Improving disk performance and/or reliability',
      'Memory management',
      'CPU scheduling'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'Which file system is used by Windows NT?',
    options: [
      'FAT32',
      'NTFS',
      'ext4',
      'HFS+'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'What is journaling in a file system?',
    options: [
      'A method of disk defragmentation',
      'Keeping a log of changes to recover from crashes',
      'A type of file compression',
      'A memory allocation technique'
    ],
    correctAnswer: 1,
  ),

  // Deadlocks & Synchronization
  Question(
    text: 'Which condition is NOT part of deadlock?',
    options: [
      'Mutual Exclusion',
      'Hold and Wait',
      'No Preemption',
      'Starvation'
    ],
    correctAnswer: 3,
  ),
  Question(
    text: 'What is the Banker\'s Algorithm used for?',
    options: [
      'Disk scheduling',
      'Deadlock avoidance',
      'Memory allocation',
      'Process scheduling'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'What is a semaphore?',
    options: [
      'A CPU register',
      'A synchronization primitive',
      'A file system structure',
      'A memory management technique'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'Which is a solution to the critical section problem?',
    options: [
      'FIFO',
      'Peterson\'s Algorithm',
      'LRU',
      'SSTF'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'What is a race condition?',
    options: [
      'A deadlock scenario',
      'When multiple threads access shared data unsafely',
      'A memory allocation issue',
      'A disk scheduling problem'
    ],
    correctAnswer: 1,
  ),

  // System Calls & Kernel
  Question(
    text: 'What is the role of the system call interface?',
    options: [
      'To manage hardware interrupts',
      'To provide an API for user programs to request OS services',
      'To schedule processes',
      'To handle memory allocation'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'Which of these is NOT a type of kernel?',
    options: [
      'Monolithic',
      'Microkernel',
      'Hybrid',
      'Macrokernel'
    ],
    correctAnswer: 3,
  ),
  Question(
    text: 'What is context switching?',
    options: [
      'Changing CPU scheduling algorithms',
      'Saving the state of one process and loading another',
      'Swapping memory pages to disk',
      'Changing file system formats'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'What is the main advantage of a microkernel?',
    options: [
      'Better performance',
      'Higher reliability and modularity',
      'Larger memory footprint',
      'Simpler device drivers'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'Which system call is used to create a new process?',
    options: [
      'fork()',
      'exec()',
      'open()',
      'read()'
    ],
    correctAnswer: 0,
  ),

  // Miscellaneous
  Question(
    text: 'What is the purpose of an interrupt?',
    options: [
      'To terminate a process',
      'To signal the CPU that an event needs attention',
      'To allocate memory',
      'To schedule disk I/O'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'What is a shell in operating systems?',
    options: [
      'The kernel interface',
      'A command-line interpreter',
      'A memory management unit',
      'A type of file system'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'Which of these is a real-time operating system?',
    options: [
      'Windows 10',
      'Linux',
      'VxWorks',
      'macOS'
    ],
    correctAnswer: 2,
  ),
  Question(
    text: 'What is the main function of a bootloader?',
    options: [
      'To manage processes',
      'To load the operating system into memory',
      'To handle file operations',
      'To schedule CPU tasks'
    ],
    correctAnswer: 1,
  ),
  Question(
    text: 'What is cache memory used for?',
    options: [
      'Long-term storage',
      'To speed up CPU access to frequently used data',
      'To manage virtual memory',
      'To store system logs'
    ],
    correctAnswer: 1,
  ),
],
    ),
    Test(
      id: 'math3',
      subject: 'Mathematics',
      title: 'Algebra Basics',
      questions: List.generate(30, (i) => Question(
        text: 'Algebra Question ${i+1}',
        options: ['Option A', 'Option B', 'Option C', 'Option D'],
        correctAnswer: i % 4,
      )),
    ),
    Test(
      id: 'math1',
      subject: 'Mathematics',
      title: 'Algebra Basics',
      questions: List.generate(30, (i) => Question(
        text: 'Algebra Question ${i+1}',
        options: ['Option A', 'Option B', 'Option C', 'Option D'],
        correctAnswer: i % 4,
      )),
    ),
    Test(
      id: 'math1',
      subject: 'Mathematics',
      title: 'Algebra Basics',
      questions: List.generate(30, (i) => Question(
        text: 'Algebra Question ${i+1}',
        options: ['Option A', 'Option B', 'Option C', 'Option D'],
        correctAnswer: i % 4,
      )),
    ),
    Test(
      id: 'math1',
      subject: 'Mathematics',
      title: 'Algebra Basics',
      questions: List.generate(30, (i) => Question(
        text: 'Algebra Question ${i+1}',
        options: ['Option A', 'Option B', 'Option C', 'Option D'],
        correctAnswer: i % 4,
      )),
    ),
    Test(
      id: 'math1',
      subject: 'Mathematics',
      title: 'Algebra Basics',
      questions: List.generate(30, (i) => Question(
        text: 'Algebra Question ${i+1}',
        options: ['Option A', 'Option B', 'Option C', 'Option D'],
        correctAnswer: i % 4,
      )),
    ),
    Test(
      id: 'math1',
      subject: 'Mathematics',
      title: 'Algebra Basics',
      questions: List.generate(30, (i) => Question(
        text: 'Algebra Question ${i+1}',
        options: ['Option A', 'Option B', 'Option C', 'Option D'],
        correctAnswer: i % 4,
      )),
    ),

    // Add 14 more tests for each subject similarly
  ];

  static List<Test> getTestsBySubject(String subject) {
    return tests.where((test) => test.subject == subject).toList();
  }
}