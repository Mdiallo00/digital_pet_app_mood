import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: DigitalPetApp(),
  ));
}

class DigitalPetApp extends StatefulWidget {
  @override
  _DigitalPetAppState createState() => _DigitalPetAppState();
}

class _DigitalPetAppState extends State<DigitalPetApp> {
  String petName = "Your Pet";
  int happinessLevel = 50;
  int hungerLevel = 50;
  double _energyLevel = 0.5; // Default to medium

  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController.text = petName;
    _updateEnergyLevel(); // Set initial energy
  }

  void _playWithPet() {
    setState(() {
      happinessLevel += 10;
      _updateHunger();
      _updateEnergyLevel();
    });
  }

  void _feedPet() {
    setState(() {
      hungerLevel -= 10;
      _updateHappiness();
      _updateEnergyLevel();
    });
  }

  void _updateHappiness() {
    if (hungerLevel < 30) {
      happinessLevel -= 20;
    } else {
      happinessLevel += 10;
    }
  }

  void _updateHunger() {
    hungerLevel += 5;
    if (hungerLevel > 100) {
      hungerLevel = 100;
      happinessLevel -= 20;
    }
  }

  Color _moodColor(int happiness, int hunger) {
    if (happiness > 70 && hunger < 40) {
      return Colors.green;
    } else if (happiness >= 30 && hunger <= 70) {
      return Colors.yellow;
    } else {
      return Colors.red;
    }
  }

  String _moodEmoji(int happiness, int hunger) {
    if (happiness > 70 && hunger < 40) {
      return '😊';
    } else if (happiness >= 30 && hunger <= 70) {
      return '😐';
    } else {
      return '😢';
    }
  }

  void _updateEnergyLevel() {
    String mood = _moodEmoji(happinessLevel, hungerLevel);
    setState(() {
      if (mood == '😊') {
        _energyLevel = 1.0;
      } else if (mood == '😐') {
        _energyLevel = 0.5;
      } else {
        _energyLevel = 0.2;
      }
    });
  }

  Color _energyColor() {
    if (_energyLevel >= 1.0) return Colors.green;
    if (_energyLevel >= 0.5) return Colors.yellow;
    return Colors.red;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final moodColor = _moodColor(happinessLevel, hungerLevel);
    final moodEmoji = _moodEmoji(happinessLevel, hungerLevel);

    return Scaffold(
      appBar: AppBar(
        title: Text('Digital Pet'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Emoji + Energy Level Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Emoji
                    Text(
                      moodEmoji,
                      style: TextStyle(fontSize: 48),
                    ),
                    SizedBox(width: 16),
                    // Energy Bar
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Energy',
                            style: TextStyle(fontSize: 14),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: _energyLevel,
                              minHeight: 14,
                              backgroundColor: Colors.grey[300],
                              valueColor: AlwaysStoppedAnimation<Color>(
                                _energyColor(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16),

              // Dog image with tint
              ColorFiltered(
                colorFilter: ColorFilter.mode(
                  moodColor.withOpacity(0.6),
                  BlendMode.modulate,
                ),
                child: Image.asset(
                  'assets/image.png',
                  width: 300,
                  height: 300,
                ),
              ),

              SizedBox(height: 16.0),

              // Pet name input row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Name: ',
                    style: TextStyle(fontSize: 20.0),
                  ),
                  Container(
                    width: 150,
                    child: TextField(
                      controller: _nameController,
                      onChanged: (value) {
                        setState(() {
                          petName = value;
                        });
                      },
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      ),
                      style: TextStyle(fontSize: 18.0),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16.0),

              Text(
                'Happiness Level: $happinessLevel',
                style: TextStyle(fontSize: 20.0),
              ),
              SizedBox(height: 16.0),
              Text(
                'Hunger Level: $hungerLevel',
                style: TextStyle(fontSize: 20.0),
              ),

              SizedBox(height: 32.0),

              ElevatedButton(
                onPressed: _playWithPet,
                child: Text('Play with Your Pet'),
              ),
              SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: _feedPet,
                child: Text('Feed Your Pet'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
