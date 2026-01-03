import 'package:flutter/material.dart';
import 'package:anand_dev/models/temple_model.dart';

class TempleProvider with ChangeNotifier {
  List<Temple> _temples = [];
  List<Temple> _filteredTemples = [];
  String _selectedState = 'All';
  String _selectedCity = 'All';
  String _selectedDeity = 'All';
  DateTime? _selectedDate;
  String _searchQuery = '';

  List<Temple> get temples => _filteredTemples;
  String get selectedState => _selectedState;
  String get selectedCity => _selectedCity;
  String get selectedDeity => _selectedDeity;
  DateTime? get selectedDate => _selectedDate;
  String get searchQuery => _searchQuery;

  List<String> get states {
    final states = _temples.map((t) => t.state).toSet().toList();
    states.insert(0, 'All');
    return states;
  }

  List<String> get cities {
    if (_selectedState == 'All') {
      final cities = _temples.map((t) => t.city).toSet().toList();
      cities.insert(0, 'All');
      return cities;
    }
    final cities = _temples
        .where((t) => t.state == _selectedState)
        .map((t) => t.city)
        .toSet()
        .toList();
    cities.insert(0, 'All');
    return cities;
  }

  List<String> get deities {
    final deities = _temples.map((t) => t.deity).toSet().toList();
    deities.insert(0, 'All');
    return deities;
  }

  TempleProvider() {
    _loadTemples();
  }

  void _loadTemples() {
    // Mock data - In real app, this would come from API
    _temples = [
      Temple(
        id: '1',
        name: 'Tirupati Balaji',
        description:
            'The Sri Venkateswara Swamy Temple is a Hindu temple situated in the hill town of Tirumala at Tirupati in Chittoor district of Andhra Pradesh, India. The Temple is dedicated to Venkateswara, a form of Vishnu, who is believed to have appeared here to save mankind from trials and troubles of Kali Yuga.',
        state: 'Andhra Pradesh',
        city: 'Tirupati',
        location: 'Tirumala, Andhra Pradesh',
        deity: 'Venkateswara',
        images: [
          'https://media.istockphoto.com/id/1268716417/photo/misty-tirupathi.jpg?s=612x612&w=0&k=20&c=6tcFZEteaY9mOhZADzIRo8b8NmUqCEmsO6ZIgbfjGW0=',
          'https://images.unsplash.com/photo-1606849644204-60d9f4275ab9?w=800',
          'https://media.istockphoto.com/id/1268716417/photo/misty-tirupathi.jpg?s=612x612&w=0&k=20&c=6tcFZEteaY9mOhZADzIRo8b8NmUqCEmsO6ZIgbfjGW0=',
        ],
        rating: 4.8,
        reviewCount: 12453,
        startingPrice: 300.0,
        darshanOptions: [
          DarshanOption(
            id: '1',
            type: 'General Darshan',
            description: 'Free darshan for all devotees',
            price: 0.0,
            duration: '2-3 hours',
            inclusions: ['Darshan', 'Prasadam'],
            isAvailable: true,
          ),
          DarshanOption(
            id: '2',
            type: 'Special Entry Darshan',
            description: 'Fast track darshan with minimal waiting',
            price: 300.0,
            duration: '1-2 hours',
            inclusions: ['Fast Track', 'Prasadam', 'VIP Parking'],
            isAvailable: true,
          ),
          DarshanOption(
            id: '3',
            type: 'Seva Darshan',
            description: 'Darshan with special seva ceremony',
            price: 1000.0,
            duration: '3-4 hours',
            inclusions: ['Seva Participation', 'Special Prasadam', 'Guide'],
            isAvailable: true,
          ),
        ],
        facilities: [
          'Free Prasadam',
          'Cloak Room',
          'Accommodation',
          'Food Court',
          'Medical Facility'
        ],
        festivals: ['Brahmotsavam', 'Vaikunta Ekadasi', 'Rathasapthami'],
        history:
            'The temple is believed to be constructed over a period of time starting from 300 AD. The temple is maintained by Tirumala Tirupati Devasthanams.',
        bestTimeToVisit: "September\n to March",
        latitude: 13.6831,
        longitude: 79.3493,
      ),
      
      Temple(
        id: '2',
        name: 'Kashi Vishwanath',
        description:
            'The Kashi Vishwanath Temple is one of the most famous Hindu Temples dedicated to Lord Shiva. It is located in Varanasi, Uttar Pradesh,',
        state: 'Uttar Pradesh',
        city: 'Varanasi',
        location: 'Varanasi, Uttar Pradesh',
        deity: 'Shiva',
        images: [
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHohi7Dia5bJ9UTr0U8TTUBDMyM2H0JRJUrQ&s',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHohi7Dia5bJ9UTr0U8TTUBDMyM2H0JRJUrQ&s',
        ],
        rating: 4.7,
        reviewCount: 10567,
        startingPrice: 200.0,
        darshanOptions: [
          DarshanOption(
            id: '4',
            type: 'General Darshan',
            description: 'Free darshan for all',
            price: 0.0,
            duration: '2-3 hours',
            inclusions: ['Darshan'],
            isAvailable: true,
          ),
          DarshanOption(
            id: '5',
            type: 'Special Entry Darshan',
            description: 'Fast Track darashan with minimal waiting',
            price: 300.0,
            duration: '30-45 minutes',
            inclusions: ['Darshan'],
            isAvailable: true,
          ),
        ],
        facilities: ['Annadanam', 'Accommodation', 'Medical'],
        festivals: ['Ratha Yatra', 'Snana Yatra'],
        history:
            'The temple has a rich history dating back to ancient times and has been destroyed and rebuilt several times.',
        bestTimeToVisit: 'October to February',
        latitude: 19.8135,
        longitude: 85.8312,
      ),
      Temple(
        id: '3',
        name: 'Jagannath Temple',
        description:
            'The Jagannath Temple is an important Hindu temple dedicated to Jagannath, a form of Vishnu, in Puri in the state of Odisha on the eastern coast of India.',
        state: 'Odisha',
        city: 'Puri',
        location: 'Puri, Odisha',
        deity: 'Jagannath',
        images: [
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQmItExy56TBhg3zu3QQ1bYf-tpU5_o5DkGxg&s',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQmItExy56TBhg3zu3QQ1bYf-tpU5_o5DkGxg&s',
        ],
        rating: 4.7,
        reviewCount: 10567,
        startingPrice: 200.0,
        darshanOptions: [
          DarshanOption(
            id: '6',
            type: 'General Darshan',
            description: 'Free darshan for all',
            price: 0.0,
            duration: '2-3 hours',
            inclusions: ['Darshan'],
            isAvailable: true,
          ),
        ],
        facilities: ['Annadanam', 'Accommodation', 'Medical'],
        festivals: ['Ratha Yatra', 'Snana Yatra'],
        history:
            'The temple was built in the 12th century by King Anantavarman Chodaganga Deva.',
        bestTimeToVisit: 'October to February',
        latitude: 19.8135,
        longitude: 85.8312,
      ),
      Temple(
        id: '4',
        name: 'Meenakshi Temple',
        description:
            'Meenakshi Temple is a historic Hindu temple located on the southern bank of the Vaigai River in Madurai, Tamil Nadu, India.',
        state: 'Tamil Nadu',
        city: 'Madurai',
        location: 'Madurai, Tamil Nadu',
        deity: 'Meenakshi',
        images: [
          'https://mediaim.expedia.com/destination/2/5a433cd7f8ea09dfad052e052c4827f4.jpg',
          'https://images.unsplash.com/photo-1590487988256-9ed24133863e?w=800',
        ],
        rating: 4.8,
        reviewCount: 9345,
        startingPrice: 100.0,
        darshanOptions: [
          DarshanOption(
            id: '7',
            type: 'General Darshan',
            description: 'Regular darshan',
            price: 0.0,
            duration: '1-2 hours',
            inclusions: ['Darshan'],
            isAvailable: true,
          ),
        ],
        facilities: ['Free Guide', 'Cloak Room', 'Book Stall'],
        festivals: ['Meenakshi Thirukalyanam', 'Chithirai Festival'],
        history:
            'The temple was built between 1623 and 1655 CE by the Nayak dynasty.',
        bestTimeToVisit: 'October to March',
        latitude: 9.9195,
        longitude: 78.1193,
      ),
    ];

    _filteredTemples = _temples;
    notifyListeners();
  }

  void setSelectedState(String state) {
    _selectedState = state;
    _selectedCity = 'All';
    _applyFilters();
  }

  void setSelectedCity(String city) {
    _selectedCity = city;
    _applyFilters();
  }

  void setSelectedDeity(String deity) {
    _selectedDeity = deity;
    _applyFilters();
  }

  void setSelectedDate(DateTime? date) {
    _selectedDate = date;
    _applyFilters();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void clearFilters() {
    _selectedState = 'All';
    _selectedCity = 'All';
    _selectedDeity = 'All';
    _selectedDate = null;
    _searchQuery = '';
    _applyFilters();
  }

  void _applyFilters() {
    _filteredTemples = _temples.where((temple) {
      // State filter
      if (_selectedState != 'All' && temple.state != _selectedState) {
        return false;
      }

      // City filter
      if (_selectedCity != 'All' && temple.city != _selectedCity) {
        return false;
      }

      // Deity filter
      if (_selectedDeity != 'All' && temple.deity != _selectedDeity) {
        return false;
      }

      // Search query
      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        if (!temple.name.toLowerCase().contains(query) &&
            !temple.city.toLowerCase().contains(query) &&
            !temple.deity.toLowerCase().contains(query)) {
          return false;
        }
      }

      return true;
    }).toList();

    notifyListeners();
  }

  Temple getTempleById(String id) {
    return _temples.firstWhere((temple) => temple.id == id);
  }
}
