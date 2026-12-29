import '../models/quiz_question.dart';

/// Built-in quiz questions for the sample legal awareness topics.
final List<QuizQuestion> sampleQuestions = [
  // Workplace Safety
  QuizQuestion(
    id: 'workplace_safety_q1',
    topicId: 'workplace_safety',
    question:
        'Under the POSH Act, 2013, how many employees must a workplace have to '
        'require an Internal Committee?',
    options: ['5 or more', '10 or more', '20 or more', '50 or more'],
    correctIndex: 1,
    explanation:
        'Every workplace with 10 or more employees must constitute an Internal '
        'Committee to handle complaints of sexual harassment.',
    difficulty: QuizDifficulty.easy,
  ),
  QuizQuestion(
    id: 'workplace_safety_q2',
    topicId: 'workplace_safety',
    question:
        'Which law primarily governs occupational safety and health in Indian '
        'workplaces?',
    options: [
      'Factories Act, 1948 only',
      'Occupational Safety, Health and Working Conditions Code, 2020',
      'Right to Information Act, 2005',
      'Consumer Protection Act, 2019',
    ],
    correctIndex: 1,
    explanation:
        'The Occupational Safety, Health and Working Conditions Code, 2020 '
        'consolidates and updates workplace safety rules alongside older laws '
        'such as the Factories Act, 1948.',
    difficulty: QuizDifficulty.medium,
  ),
  QuizQuestion(
    id: 'workplace_safety_q3',
    topicId: 'workplace_safety',
    question: 'What is the best first step if you notice an unsafe machine?',
    options: [
      'Keep working and hope nothing happens',
      'Report it to your supervisor in writing and keep a copy',
      'Wait for someone else to get hurt',
      'Stop coming to work without informing anyone',
    ],
    correctIndex: 1,
    explanation:
        'Reporting a hazard in writing creates a record and puts the employer '
        'on notice to fix it; retaliation for reporting is not allowed.',
    difficulty: QuizDifficulty.easy,
  ),
  QuizQuestion(
    id: 'workplace_safety_q4',
    topicId: 'workplace_safety',
    question:
        'Which of the following is NOT permitted against a worker who reports '
        'a safety problem?',
    options: [
      'Fixing the hazard',
      'Providing safety training',
      'Demoting or punishing the worker for reporting',
      'Recording the complaint in a register',
    ],
    correctIndex: 2,
    explanation:
        'Retaliation or victimisation of a worker for raising a safety concern '
        'is prohibited.',
    difficulty: QuizDifficulty.easy,
  ),

  // Online Rights
  QuizQuestion(
    id: 'online_rights_q1',
    topicId: 'online_rights',
    question: 'Which number can you dial to report online financial fraud?',
    options: ['1930', '181', '1098', '100'],
    correctIndex: 0,
    explanation:
        '1930 is the national cyber-fraud helpline; complaints can also be filed '
        'at cybercrime.gov.in.',
    difficulty: QuizDifficulty.easy,
  ),
  QuizQuestion(
    id: 'online_rights_q2',
    topicId: 'online_rights',
    question:
        'Sharing someone’s private images online without their consent is an '
        'offence mainly under which law?',
    options: [
      'Right to Information Act, 2005',
      'Information Technology Act, 2000',
      'Motor Vehicles Act, 1988',
      'Legal Metrology Act, 2009',
    ],
    correctIndex: 1,
    explanation:
        'The Information Technology Act, 2000 punishes offences such as '
        'publishing obscene material and violating privacy online.',
    difficulty: QuizDifficulty.medium,
  ),
  QuizQuestion(
    id: 'online_rights_q3',
    topicId: 'online_rights',
    question:
        'You are being harassed on a social media platform. What should you do '
        'first?',
    options: [
      'Delete your account immediately',
      'Save screenshots, links and dates as evidence',
      'Reply to the harasser with abuse',
      'Share the harasser’s address publicly',
    ],
    correctIndex: 1,
    explanation:
        'Preserving evidence such as screenshots, URLs and timestamps helps the '
        'platform and the police act on your complaint.',
    difficulty: QuizDifficulty.easy,
  ),
  QuizQuestion(
    id: 'online_rights_q4',
    topicId: 'online_rights',
    question:
        'Which Act specifically protects personal digital data in India?',
    options: [
      'Digital Personal Data Protection Act, 2023',
      'Consumer Protection Act, 2019',
      'Factories Act, 1948',
      'Right to Information Act, 2005',
    ],
    correctIndex: 0,
    explanation:
        'The Digital Personal Data Protection Act, 2023 sets rules for how '
        'organisations may collect and use personal digital data.',
    difficulty: QuizDifficulty.medium,
  ),

  // Consumer Protection
  QuizQuestion(
    id: 'consumer_protection_q1',
    topicId: 'consumer_protection',
    question:
        'Within how many years of the problem must a consumer complaint be '
        'filed?',
    options: ['6 months', '1 year', '2 years', '5 years'],
    correctIndex: 2,
    explanation:
        'The Consumer Protection Act, 2019 allows a complaint to be filed within '
        'two years from the date the issue arose.',
    difficulty: QuizDifficulty.easy,
  ),
  QuizQuestion(
    id: 'consumer_protection_q2',
    topicId: 'consumer_protection',
    question:
        'Which online portal can consumers use to file complaints under the '
        'Consumer Protection Act, 2019?',
    options: ['e-Daakhil', 'DigiLocker', 'UMANG', 'Bharat Kosh'],
    correctIndex: 0,
    explanation:
        'e-Daakhil is the national portal for filing consumer complaints '
        'electronically before consumer commissions.',
    difficulty: QuizDifficulty.medium,
  ),
  QuizQuestion(
    id: 'consumer_protection_q3',
    topicId: 'consumer_protection',
    question: 'Which of the following is an unfair trade practice?',
    options: [
      'Giving a proper bill',
      'Honouring a valid warranty',
      'Publishing a misleading advertisement about a product',
      'Displaying the price clearly',
    ],
    correctIndex: 2,
    explanation:
        'Misleading advertisements and false claims about goods or services are '
        'unfair trade practices under consumer law.',
    difficulty: QuizDifficulty.easy,
  ),
  QuizQuestion(
    id: 'consumer_protection_q4',
    topicId: 'consumer_protection',
    question:
        'A new phone stops working within a week. What is the best evidence to '
        'keep?',
    options: [
      'Only a photo of the phone',
      'The bill, warranty card and written complaint',
      'The phone box only',
      'Nothing, since the seller will remember',
    ],
    correctIndex: 1,
    explanation:
        'A bill, warranty card and written complaint establish the purchase and '
        'the defect, which are needed for redressal.',
    difficulty: QuizDifficulty.easy,
  ),

  // Traffic Rules
  QuizQuestion(
    id: 'traffic_rules_q1',
    topicId: 'traffic_rules',
    question:
        'Which set of documents should a driver carry while driving?',
    options: [
      'Driving licence, RC, insurance and pollution certificate',
      'Only a PAN card',
      'Only the vehicle’s invoice',
      'Aadhaar card and voter ID only',
    ],
    correctIndex: 0,
    explanation:
        'A driver should carry the driving licence, registration certificate, '
        'valid insurance and pollution under control certificate.',
    difficulty: QuizDifficulty.easy,
  ),
  QuizQuestion(
    id: 'traffic_rules_q2',
    topicId: 'traffic_rules',
    question:
        'What protection does the law give a Good Samaritan who helps an '
        'accident victim?',
    options: [
      'They must pay the hospital bill',
      'They can be forced to give evidence in court',
      'They cannot be forced to testify or pay for the victim’s treatment',
      'They are arrested for touching the victim',
    ],
    correctIndex: 2,
    explanation:
        'Good Samaritan rules protect people who voluntarily help accident '
        'victims from being compelled to testify or bear treatment costs.',
    difficulty: QuizDifficulty.medium,
  ),
  QuizQuestion(
    id: 'traffic_rules_q3',
    topicId: 'traffic_rules',
    question:
        'Driving under the influence of alcohol is punishable mainly under '
        'which law?',
    options: [
      'Right to Information Act, 2005',
      'Motor Vehicles Act, 1988 (amended 2019)',
      'Consumer Protection Act, 2019',
      'POSH Act, 2013',
    ],
    correctIndex: 1,
    explanation:
        'The Motor Vehicles Act, 1988, as amended in 2019, provides strict '
        'penalties for drunk driving.',
    difficulty: QuizDifficulty.easy,
  ),
  QuizQuestion(
    id: 'traffic_rules_q4',
    topicId: 'traffic_rules',
    question: 'Which number should you call in a road accident emergency?',
    options: ['112', '181', '1930', '1906'],
    correctIndex: 0,
    explanation:
        '112 is India’s all-in-one emergency helpline for police, fire and '
        'medical emergencies.',
    difficulty: QuizDifficulty.easy,
  ),

  // Harassment & Reporting
  QuizQuestion(
    id: 'harassment_reporting_q1',
    topicId: 'harassment_reporting',
    question:
        'Who hears complaints of sexual harassment at a workplace with 10 or '
        'more employees?',
    options: [
      'The Local Committee',
      'The Internal Committee',
      'The police only',
      'The consumer commission',
    ],
    correctIndex: 1,
    explanation:
        'Every workplace with 10 or more employees must set up an Internal '
        'Committee under the POSH Act, 2013.',
    difficulty: QuizDifficulty.easy,
  ),
  QuizQuestion(
    id: 'harassment_reporting_q2',
    topicId: 'harassment_reporting',
    question:
        'Which helpline can women in distress call for support in India?',
    options: ['181', '112 only', '1906', '14416'],
    correctIndex: 0,
    explanation:
        '181 is the women’s helpline; 112 is the general emergency number that '
        'can also be used.',
    difficulty: QuizDifficulty.easy,
  ),
  QuizQuestion(
    id: 'harassment_reporting_q3',
    topicId: 'harassment_reporting',
    question:
        'What is the best way to build a strong harassment complaint?',
    options: [
      'Tell a friend only',
      'Write down dates, places, incidents and witnesses',
      'Wait several years before saying anything',
      'Post the details on social media first',
    ],
    correctIndex: 1,
    explanation:
        'A written record with dates, places and witnesses makes an inquiry '
        'faster and more reliable.',
    difficulty: QuizDifficulty.easy,
  ),
  QuizQuestion(
    id: 'harassment_reporting_q4',
    topicId: 'harassment_reporting',
    question:
        'What does the POSH Act say about punishing an employee who files a '
        'harassment complaint?',
    options: [
      'It is allowed if the complaint fails',
      'It is allowed with HR approval',
      'It is prohibited and punishable',
      'It is required by the employer',
    ],
    correctIndex: 2,
    explanation:
        'The POSH Act prohibits retaliation or victimisation of a complainant '
        'or a witness.',
    difficulty: QuizDifficulty.medium,
  ),

  // Right to Information
  QuizQuestion(
    id: 'right_to_information_q1',
    topicId: 'right_to_information',
    question:
        'Within how many days must a public authority normally respond to an '
        'RTI request?',
    options: ['7 days', '15 days', '30 days', '90 days'],
    correctIndex: 2,
    explanation:
        'Under the RTI Act, 2005, information should normally be provided '
        'within 30 days.',
    difficulty: QuizDifficulty.easy,
  ),
  QuizQuestion(
    id: 'right_to_information_q2',
    topicId: 'right_to_information',
    question:
        'If the information concerns the life or liberty of a person, how '
        'quickly must it be given?',
    options: ['48 hours', '7 days', '15 days', '30 days'],
    correctIndex: 0,
    explanation:
        'RTI requests involving the life or liberty of a person must be '
        'answered within 48 hours.',
    difficulty: QuizDifficulty.medium,
  ),
  QuizQuestion(
    id: 'right_to_information_q3',
    topicId: 'right_to_information',
    question: 'Who can file a Right to Information application?',
    options: [
      'Only lawyers',
      'Only government employees',
      'Any citizen of India',
      'Only journalists',
    ],
    correctIndex: 2,
    explanation:
        'The RTI Act, 2005 allows any citizen to seek information from a public '
        'authority.',
    difficulty: QuizDifficulty.easy,
  ),
  QuizQuestion(
    id: 'right_to_information_q4',
    topicId: 'right_to_information',
    question:
        'What remedy is available if your RTI request is refused or delayed?',
    options: [
      'File a first appeal and then a second appeal',
      'File a consumer complaint only',
      'There is no remedy',
      'Call the women’s helpline',
    ],
    correctIndex: 0,
    explanation:
        'A dissatisfied applicant may file a first appeal and, if still '
        'unsatisfied, a second appeal to the Information Commission.',
    difficulty: QuizDifficulty.medium,
  ),
];
