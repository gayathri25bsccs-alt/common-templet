import '../models/topic.dart';

/// Built-in legal awareness topics for AwareVA (Indian legal context).
const List<Topic> sampleTopics = [
  Topic(
    id: 'workplace_safety',
    title: 'Workplace Safety',
    category: 'Safety',
    summary:
        'Every worker has the right to a safe and healthy workplace, free from '
        'avoidable hazards and retaliation for raising concerns.',
    explanation:
        'Workplace safety means employers must provide safe machinery, '
        'protective equipment, clean facilities, emergency exits and training. '
        'If you spot an unsafe condition you can report it internally or to the '
        'labour authority without fear of being punished for speaking up.',
    examples: [
      'A factory worker reports a missing machine guard before an accident happens.',
      'An office employee asks for working fire extinguishers and clear exit signs.',
      'A delivery rider is denied safety gear and reports the issue to HR in writing.',
    ],
    keyPoints: [
      'You are entitled to a safe working environment and safety training.',
      'Report hazards in writing and keep a copy as proof.',
      'Retaliation against a worker for reporting a safety issue is not allowed.',
      'Female employees must have a safe environment free from harassment.',
    ],
    lawReferences: [
      'Occupational Safety, Health and Working Conditions Code, 2020',
      'Factories Act, 1948',
      'Sexual Harassment of Women at Workplace Act, 2013 (POSH)',
    ],
    readMinutes: 4,
    lessonCount: 1,
  ),
  Topic(
    id: 'online_rights',
    title: 'Online Rights',
    category: 'Digital',
    summary:
        'Your privacy, reputation and data are protected online just as they are '
        'offline, and you can act against cyber bullying, fraud and image misuse.',
    explanation:
        'Online rights cover privacy of your personal data, protection from '
        'cyberbullying and harassment, and remedies when someone misuses your '
        'photos, identity or messages. You can report incidents to the cyber '
        'crime portal or the police, and you can ask platforms to remove harmful '
        'content.',
    examples: [
      'Someone shares your private photos without consent; you report it online and seek removal.',
      'A fake profile uses your name to cheat people; you file a cyber crime complaint.',
      'An online shopper is tricked by a phishing link and reports it to the bank and portal.',
    ],
    keyPoints: [
      'Consent matters: sharing someone’s private images without consent is an offence.',
      'Save screenshots, links and timestamps before reporting.',
      'Use the National Cyber Crime Reporting Portal (cybercrime.gov.in) or dial 1930 for fraud.',
      'Platforms and data collectors must handle your personal data lawfully.',
    ],
    lawReferences: [
      'Information Technology Act, 2000 (Sections 66C, 66D, 67, 67A)',
      'Digital Personal Data Protection Act, 2023',
      'Bharatiya Nyaya Sanhita, 2023 (stalking and voyeurism provisions)',
    ],
    readMinutes: 5,
    lessonCount: 1,
  ),
  Topic(
    id: 'consumer_protection',
    title: 'Consumer Protection',
    category: 'Consumer',
    summary:
        'As a buyer of goods or services you are protected against defective '
        'products, poor services, misleading ads and unfair trade practices.',
    explanation:
        'Consumer law gives you the right to safety, information, choice and '
        'redressal. If a product is defective or a service is deficient, you can '
        'first complain to the seller, then to the consumer commission. '
        'E-commerce purchases are covered too, and misleading advertisements can '
        'be challenged.',
    examples: [
      'A new phone stops working within a week and the seller refuses a refund.',
      'A coaching centre promises results in an ad that turns out to be false.',
      'A food delivery order arrives spoiled and the platform ignores the complaint.',
    ],
    keyPoints: [
      'Keep the bill, warranty card and chat or order records as evidence.',
      'Send a written complaint to the seller before approaching a forum.',
      'File a complaint within two years of the issue.',
      'You can complain online through the e-Daakhil consumer portal.',
    ],
    lawReferences: [
      'Consumer Protection Act, 2019',
      'Consumer Protection (E-Commerce) Rules, 2020',
      'Legal Metrology Act, 2009',
    ],
    readMinutes: 4,
    lessonCount: 1,
  ),
  Topic(
    id: 'traffic_rules',
    title: 'Traffic Rules',
    category: 'Road Safety',
    summary:
        'Road rules protect drivers, riders and pedestrians, and knowing your '
        'duties and rights helps you stay safe and avoid penalties.',
    explanation:
        'Traffic law sets out who may drive, what documents must be carried and '
        'how vehicles must be driven. Key duties include wearing a helmet or '
        'seatbelt, not driving under the influence, obeying signals and helping '
        'accident victims. If an accident occurs, you must report it and can '
        'seek compensation.',
    examples: [
      'A rider is stopped without a helmet; the fine and safety risk are both real.',
      'A driver refuses to stop after hitting a pedestrian; fleeing is a serious offence.',
      'A good Samaritan takes an injured person to hospital and is protected by law.',
    ],
    keyPoints: [
      'Carry your driving licence, RC, insurance and pollution certificate.',
      'Helmets and seatbelts are mandatory; drunk driving is strictly punished.',
      'Good Samaritans who help accident victims cannot be forced to testify or pay.',
      'You can report traffic violations on the local police or traffic app.',
    ],
    lawReferences: [
      'Motor Vehicles Act, 1988 (amended 2019)',
      'Central Motor Vehicles Rules, 1989',
      'Bharatiya Nyaya Sanhita, 2023 (rash driving provisions)',
    ],
    readMinutes: 4,
    lessonCount: 1,
  ),
  Topic(
    id: 'harassment_reporting',
    title: 'Harassment & Reporting',
    category: 'Workplace',
    summary:
        'Harassment at work or in public is unlawful, and there are clear, '
        'confidential steps to report it and get protection.',
    explanation:
        'Harassment can be sexual, verbal, physical or online. At workplaces with '
        'ten or more employees, an Internal Committee must hear complaints of '
        'sexual harassment. Complaints should be made in writing within the '
        'prescribed time, and the employer must protect the complainant from '
        'retaliation and keep the process confidential.',
    examples: [
      'A junior employee receives unwanted messages from a manager and complains to the Internal Committee.',
      'A worker is bullied repeatedly by a colleague and reports it to HR with dates and messages.',
      'A student is harassed online and reports it to the college grievance cell.',
    ],
    keyPoints: [
      'Write down what happened, with dates, places and any witnesses.',
      'You can complain to the Internal Committee (workplace) or Local Committee (other cases).',
      'The inquiry is confidential and retaliation is punishable.',
      'In an emergency, call 112 or the women’s helpline 181.',
    ],
    lawReferences: [
      'Sexual Harassment of Women at Workplace (Prevention, Prohibition and Redressal) Act, 2013',
      'Bharatiya Nyaya Sanhita, 2023 (criminal intimidation and stalking provisions)',
      'Equal Remuneration Act, 1976',
    ],
    readMinutes: 5,
    lessonCount: 1,
  ),
  Topic(
    id: 'right_to_information',
    title: 'Right to Information',
    category: 'Governance',
    summary:
        'Every citizen can ask a public authority for information on how public '
        'money is spent and how decisions are made.',
    explanation:
        'The Right to Information lets any citizen request documents, records and '
        'details from government bodies. The authority normally must reply within '
        '30 days, or 48 hours where life or liberty is involved. If the reply is '
        'refused or delayed, you can file a first appeal and then a second appeal.',
    examples: [
      'A resident asks the municipal corporation for details of road repair funds.',
      'A student seeks the status of a scholarship application from a state department.',
      'A citizen appeals after a public authority refuses to share a tender file.',
    ],
    keyPoints: [
      'Any citizen can file an RTI application with the fee and a clear request.',
      'Public authorities should respond within 30 days, or 48 hours in life or liberty matters.',
      'Only limited categories, such as national security, are exempt.',
      'File first and second appeals if information is denied or delayed.',
    ],
    lawReferences: [
      'Right to Information Act, 2005',
      'Right to Information (Regulation of Fee and Cost) Rules, 2005',
      'Digital Personal Data Protection Act, 2023 (personal information carve-out)',
    ],
    readMinutes: 4,
    lessonCount: 1,
  ),
];
