import 'package:flutter/material.dart';

class NGOConnectScreen extends StatefulWidget {
  const NGOConnectScreen({super.key});

  @override
  State<NGOConnectScreen> createState() => _NGOConnectScreenState();
}

class _NGOConnectScreenState extends State<NGOConnectScreen> {
  final List<NGO> _ngos = [
    NGO(
      name: 'आशीर्वाद वृद्धाश्रम',
      englishName: 'Aashirwad Old Age Home',
      location: '1.2 km away • Sector 15, Mumbai',
      contactNumber: '+91 98765 43210',
      email: 'aashirwad@gmail.com',
      residentsCount: 45,
      volunteersNeeded: 8,
      services: ['दैनिक देखभाल', 'भोजन सेवा', 'मनोरंजन', 'स्वास्थ्य जाँच'],
      englishServices: ['Daily Care', 'Meal Service', 'Entertainment', 'Health Checkup'],
      establishedYear: 2010,
      rating: 4.7,
      timings: 'सुबह 9:00 - शाम 6:00',
      description: 'बुजुर्गों की सेवा में समर्पित संस्था। यहाँ प्रेम और देखभाल का माहौल है।',
      englishDescription: 'Dedicated to serving elderly with love and care in a homely environment.',
      urgentNeeds: ['खाना परोसने वाले', 'कहानी सुनाने वाले'],
      facilities: ['24/7 चिकित्सा सुविधा', 'पार्क', 'पूजा कक्ष', 'लाइब्रेरी'],
      profileImageUrl: null,
    ),
    NGO(
      name: 'माँ सरस्वती सेवा संघ',
      englishName: 'Maa Saraswati Seva Sangh',
      location: '2.5 km away • Andheri West, Mumbai',
      contactNumber: '+91 87654 32109',
      email: 'saraswatiseva@gmail.com',
      residentsCount: 62,
      volunteersNeeded: 12,
      services: ['योग कक्षाएं', 'फिजियोथेरेपी', 'कला गतिविधियां', 'धार्मिक सेवा'],
      englishServices: ['Yoga Classes', 'Physiotherapy', 'Art Activities', 'Religious Services'],
      establishedYear: 2005,
      rating: 4.9,
      timings: 'सुबह 8:00 - शाम 7:00',
      description: 'वरिष्ठ नागरिकों के लिए समग्र स्वास्थ्य और आध्यात्मिक विकास केंद्र।',
      englishDescription: 'Holistic health and spiritual development center for senior citizens.',
      urgentNeeds: ['योग प्रशिक्षक', 'संगीत शिक्षक', 'गार्डनिंग सहायक'],
      facilities: ['योग हॉल', 'बगीचा', 'मंदिर', 'कैंटीन'],
      profileImageUrl: null,
    ),
    NGO(
      name: 'गुरुकुल वृद्ध सेवा केंद्र',
      englishName: 'Gurukul Senior Care Center',
      location: '3.8 km away • Bandra East, Mumbai',
      contactNumber: '+91 76543 21098',
      email: 'gurukulseva@gmail.com',
      residentsCount: 38,
      volunteersNeeded: 6,
      services: ['शिक्षा सहायता', 'तकनीकी प्रशिक्षण', 'मेडिकल केयर', 'मानसिक स्वास्थ्य'],
      englishServices: ['Education Support', 'Tech Training', 'Medical Care', 'Mental Health'],
      establishedYear: 2015,
      rating: 4.6,
      timings: 'सुबह 10:00 - शाम 5:00',
      description: 'आधुनिक सुविधाओं के साथ बुजुर्गों का दूसरा घर।',
      englishDescription: 'A modern second home for elderly with contemporary facilities.',
      urgentNeeds: ['कंप्यूटर शिक्षक', 'डॉक्टर विजिट्स'],
      facilities: ['कंप्यूटर लैब', 'मेडिकल रूम', 'रीडिंग रूम', 'गेम्स रूम'],
      profileImageUrl: null,
    ),
    NGO(
      name: 'सेवा भारती वृद्धाश्रम',
      englishName: 'Seva Bharti Old Age Home',
      location: '4.2 km away • Vile Parle, Mumbai',
      contactNumber: '+91 65432 10987',
      email: 'sevabharti@gmail.com',
      residentsCount: 55,
      volunteersNeeded: 10,
      services: ['दैनिक गतिविधियां', 'त्योहार मनाना', 'स्वास्थ्य शिविर', 'सामुदायिक सेवा'],
      englishServices: ['Daily Activities', 'Festival Celebrations', 'Health Camps', 'Community Service'],
      establishedYear: 2008,
      rating: 4.8,
      timings: 'सुबह 9:30 - शाम 6:30',
      description: 'पारंपरिक मूल्यों के साथ आधुनिक देखभाल प्रदान करने वाली संस्था।',
      englishDescription: 'Providing modern care with traditional values and community spirit.',
      urgentNeeds: ['त्योहार आयोजक', 'स्वास्थ्य सहायक'],
      facilities: ['सामुदायिक हॉल', 'रसोई', 'मेडिकल विंग', 'गार्डन'],
      profileImageUrl: null,
    ),
  ];

  List<String> _volunteerCategories = [
    'सभी / All',
    'दैनिक देखभाल / Daily Care',
    'स्वास्थ्य सेवा / Healthcare',
    'शिक्षा / Education',
    'मनोरंजन / Entertainment',
    'भोजन सेवा / Food Service',
    'तकनीकी सहायता / Tech Support',
  ];

  String _selectedCategory = 'सभी / All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('एनजीओ संपर्क'),
            Text(
              'NGO Connect',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  color: const Color(0xFFFF7043).withOpacity(0.1),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(
                          Icons.favorite,
                          size: 40,
                          color: const Color(0xFFFF7043),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'सेवा में योगदान दें',
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  color: const Color(0xFFFF7043),
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Contribute to Service',
                                style: TextStyle(
                                  color: Color(0xFFFFAB40),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'बुजुर्गों की सेवा करके पुण्य कमाएं',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'सेवा का प्रकार / Type of Service',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _volunteerCategories.map((category) {
                      final isSelected = _selectedCategory == category;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(category),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _selectedCategory = category;
                            });
                          },
                          backgroundColor: Colors.grey[100],
                          selectedColor: const Color(0xFFFF7043).withOpacity(0.2),
                          labelStyle: TextStyle(
                            color: isSelected ? const Color(0xFFFF7043) : Colors.black87,
                            fontSize: 12,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _ngos.length,
              itemBuilder: (context, index) {
                final ngo = _ngos[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF7043).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.home_work,
                                size: 30,
                                color: Color(0xFFFF7043),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    ngo.name,
                                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    ngo.englishName,
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: const Color(0xFFFFAB40),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(Icons.star, size: 16, color: Colors.amber[600]),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${ngo.rating}',
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          ngo.location,
                                          style: Theme.of(context).textTheme.bodySmall,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.blue.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      '${ngo.residentsCount}',
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue,
                                      ),
                                    ),
                                    const Text(
                                      'निवासी',
                                      style: TextStyle(fontSize: 12, color: Colors.blue),
                                    ),
                                    const Text(
                                      'Residents',
                                      style: TextStyle(fontSize: 10, color: Colors.blue),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.green.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      '${ngo.volunteersNeeded}',
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                      ),
                                    ),
                                    const Text(
                                      'चाहिए',
                                      style: TextStyle(fontSize: 12, color: Colors.green),
                                    ),
                                    const Text(
                                      'Needed',
                                      style: TextStyle(fontSize: 10, color: Colors.green),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFF7043).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      '${ngo.establishedYear}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFFF7043),
                                      ),
                                    ),
                                    const Text(
                                      'स्थापित',
                                      style: TextStyle(fontSize: 12, color: Color(0xFFFF7043)),
                                    ),
                                    const Text(
                                      'Established',
                                      style: TextStyle(fontSize: 10, color: Color(0xFFFF7043)),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'सेवाएं / Services:',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: ngo.services.map((service) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.purple.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                service,
                                style: const TextStyle(
                                  color: Colors.purple,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        if (ngo.urgentNeeds.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.orange.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.orange.withOpacity(0.3)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.priority_high, size: 16, color: Colors.orange[700]),
                                    const SizedBox(width: 4),
                                    Text(
                                      'तत्काल आवश्यकता / Urgent Need:',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.orange[700],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  ngo.urgentNeeds.join(', '),
                                  style: TextStyle(
                                    color: Colors.orange[700],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 8),
                            Text(
                              'समय: ${ngo.timings}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  _showNGODetails(context, ngo);
                                },
                                icon: const Icon(Icons.info_outline, size: 18),
                                label: const Text('विवरण देखें'),
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: Color(0xFFFF7043)),
                                  foregroundColor: const Color(0xFFFF7043),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  _connectWithNGO(context, ngo);
                                },
                                icon: const Icon(Icons.volunteer_activism, size: 18),
                                label: const Text('स्वयंसेवा करें'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFFF7043),
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showVolunteerRegistrationDialog(context);
        },
        icon: const Icon(Icons.app_registration),
        label: const Text('स्वयंसेवक बनें'),
        backgroundColor: const Color(0xFFFFAB40),
        foregroundColor: Colors.white,
      ),
    );
  }

  void _showNGODetails(BuildContext context, NGO ngo) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Container(
          padding: const EdgeInsets.all(20),
          constraints: const BoxConstraints(maxHeight: 600),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.home_work, size: 24, color: const Color(0xFFFF7043)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      ngo.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'विवरण:',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(ngo.description),
                      const SizedBox(height: 8),
                      Text(ngo.englishDescription, style: TextStyle(color: Colors.grey[600])),
                      const SizedBox(height: 16),
                      Text(
                        'संपर्क जानकारी:',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.phone, size: 16),
                          const SizedBox(width: 8),
                          Text(ngo.contactNumber),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.email, size: 16),
                          const SizedBox(width: 8),
                          Text(ngo.email),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'सुविधाएं:',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      ...ngo.facilities.map((facility) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          children: [
                            Icon(Icons.check_circle, size: 16, color: Colors.green),
                            const SizedBox(width: 8),
                            Text(facility),
                          ],
                        ),
                      )).toList(),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('बंद करें'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        _connectWithNGO(context, ngo);
                      },
                      child: const Text('स्वयंसेवा करें'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _connectWithNGO(BuildContext context, NGO ngo) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('NGO से जुड़ें'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${ngo.name} से संपर्क करें:'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFF7043).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.phone, color: const Color(0xFFFF7043)),
                      const SizedBox(width: 8),
                      Text(
                        ngo.contactNumber,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFFF7043),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.email, color: const Color(0xFFFF7043)),
                      const SizedBox(width: 8),
                      Text(
                        ngo.email,
                        style: const TextStyle(
                          color: Color(0xFFFF7043),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('रद्द करें'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${ngo.name} को कॉल की जा रही है...'),
                  backgroundColor: const Color(0xFFFF7043),
                ),
              );
            },
            child: const Text('कॉल करें'),
          ),
        ],
      ),
    );
  }

  void _showVolunteerRegistrationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('स्वयंसेवक पंजीकरण'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('बुजुर्गों की सेवा में अपना योगदान दें!'),
            SizedBox(height: 16),
            Text('हमारी टीम आपसे जल्दी संपर्क करेगी।'),
            SizedBox(height: 8),
            Text('Our team will contact you soon for volunteer registration.'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('रद्द करें'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('आपका पंजीकरण सफल है! हम जल्दी संपर्क करेंगे।'),
                  backgroundColor: Color(0xFFFF7043),
                ),
              );
            },
            child: const Text('पंजीकरण करें'),
          ),
        ],
      ),
    );
  }
}

class NGO {
  final String name;
  final String englishName;
  final String location;
  final String contactNumber;
  final String email;
  final int residentsCount;
  final int volunteersNeeded;
  final List<String> services;
  final List<String> englishServices;
  final int establishedYear;
  final double rating;
  final String timings;
  final String description;
  final String englishDescription;
  final List<String> urgentNeeds;
  final List<String> facilities;
  final String? profileImageUrl;

  NGO({
    required this.name,
    required this.englishName,
    required this.location,
    required this.contactNumber,
    required this.email,
    required this.residentsCount,
    required this.volunteersNeeded,
    required this.services,
    required this.englishServices,
    required this.establishedYear,
    required this.rating,
    required this.timings,
    required this.description,
    required this.englishDescription,
    required this.urgentNeeds,
    required this.facilities,
    this.profileImageUrl,
  });
}