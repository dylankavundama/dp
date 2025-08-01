// lib/screens/audio_player_page.dart
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'dart:math'; // Import for min/max functions

class AudioPlayerPage extends StatefulWidget {
  final String audioUrl;
  final String title;
  final String languageCode;

  const AudioPlayerPage({
    super.key,
    required this.audioUrl,
    required this.title,
    required this.languageCode,
  });

  @override
  State<AudioPlayerPage> createState() => _AudioPlayerPageState();
}

class _AudioPlayerPageState extends State<AudioPlayerPage> {
  late AudioPlayer _audioPlayer;
  PlayerState _playerState = PlayerState.stopped;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  bool _isSeeking = false; // To prevent slider from jumping during seeking
  bool _isAudioLoading = true; // State to indicate if audio is loading
  String? _audioErrorMessage; // To store audio loading errors

  late Map<String, String> _localizedStrings;

  @override
  void initState() {
    super.initState();
    _initializeLocalizedStrings();
    _audioPlayer = AudioPlayer();
    _initAudioPlayer();
  }

  void _initializeLocalizedStrings() {
    if (widget.languageCode == 'fr') {
      _localizedStrings = {
        'playing': 'Lecture en cours',
        'paused': 'En pause',
        'stopped': 'Arrêté',
        'loadingAudio': 'Chargement audio...',
        'errorLoadingAudio': 'Erreur de chargement audio',
        'playButton': 'Jouer',
        'pauseButton': 'Pause',
        'stopButton': 'Arrêter',
        'playerTitle': 'Lecteur Audio',
      };
    } else {
      // English
      _localizedStrings = {
        'playing': 'Playing',
        'paused': 'Paused',
        'stopped': 'Stopped',
        'loadingAudio': 'Loading audio...',
        'errorLoadingAudio': 'Error loading audio',
        'playButton': 'Play',
        'pauseButton': 'Pause',
        'stopButton': 'Stop',
        'playerTitle': 'Audio Player',
      };
    }
  }

  Future<void> _initAudioPlayer() async {
    setState(() {
      _isAudioLoading = true;
      _audioErrorMessage = null;
      _duration = Duration.zero; // Reset duration
      _position = Duration.zero; // Reset position
    });
    try {
      // Set the audio source and await its completion
      await _audioPlayer.setSourceUrl(widget.audioUrl);

      _audioPlayer.onPlayerStateChanged.listen((state) {
        setState(() {
          _playerState = state;
        });
      });

      _audioPlayer.onDurationChanged.listen((newDuration) {
        setState(() {
          _duration = newDuration;
          // Ensure position doesn't exceed new duration if it was already set
          // Corrected: Compare inSeconds and create a new Duration
          _position =
              Duration(seconds: min(_position.inSeconds, _duration.inSeconds));
        });
      });

      _audioPlayer.onPositionChanged.listen((newPosition) {
        if (!_isSeeking) {
          setState(() {
            _position = newPosition;
          });
        }
      });

      _audioPlayer.onPlayerComplete.listen((event) {
        setState(() {
          _playerState = PlayerState.stopped;
          _position = Duration.zero;
        });
      });

      // Attempt to get duration and resume playback
      final Duration? initialDuration = await _audioPlayer.getDuration();
      if (initialDuration != null && initialDuration > Duration.zero) {
        setState(() {
          _duration = initialDuration;
          _isAudioLoading = false;
          _position =
              Duration.zero; // Ensure position is reset on successful load
        });
        _audioPlayer.resume(); // Start playing automatically
      } else {
        setState(() {
          _isAudioLoading = false;
          _audioErrorMessage = _localizedStrings['errorLoadingAudio'];
          _duration =
              Duration.zero; // Ensure duration is zero if audio fails to load
          _position =
              Duration.zero; // Ensure position is zero if audio fails to load
        });
      }
    } catch (e) {
      debugPrint("Error initializing audio player: $e");
      setState(() {
        _isAudioLoading = false;
        _audioErrorMessage =
            "${_localizedStrings['errorLoadingAudio']}: ${e.toString()}";
        _duration = Duration.zero; // Ensure duration is zero on error
        _position = Duration.zero; // Ensure position is zero on error
      });
    }
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return [if (duration.inHours > 0) hours, minutes, seconds].join(':');
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/logo.png'),
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blueGrey[900],
                borderRadius: BorderRadius.circular(15),
              ),
              child: _isAudioLoading
                  ? Column(
                      children: [
                        const CircularProgressIndicator(color: Colors.green),
                        const SizedBox(height: 20),
                        Text(
                          _localizedStrings['loadingAudio']!,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 16),
                        ),
                      ],
                    )
                  : _audioErrorMessage != null
                      ? Text(
                          _audioErrorMessage!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.redAccent, fontSize: 16),
                        )
                      : Column(
                          children: [
                            Icon(
                              _playerState == PlayerState.playing
                                  ? Icons.music_note
                                  : Icons.music_off,
                              size: 80,
                              color: Colors.blueGrey[200],
                            ),
                            const SizedBox(height: 20),
                            Slider(
                              min: 0.0,
                              // Clamp the value to ensure it's always within the min/max range
                              value: _position.inSeconds
                                  .toDouble()
                                  .clamp(0.0, _duration.inSeconds.toDouble()),
                              max: _duration.inSeconds.toDouble(),
                              onChanged: (value) async {
                                setState(() {
                                  _position = Duration(seconds: value.toInt());
                                  _isSeeking = true;
                                });
                              },
                              onChangeEnd: (value) async {
                                await _audioPlayer
                                    .seek(Duration(seconds: value.toInt()));
                                setState(() {
                                  _isSeeking = false;
                                });
                              },
                              activeColor: Colors.green,
                              inactiveColor: Colors.grey,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _formatDuration(_position),
                                    style:
                                        const TextStyle(color: Colors.white70),
                                  ),
                                  Text(
                                    _formatDuration(_duration),
                                    style:
                                        const TextStyle(color: Colors.white70),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  iconSize: 50,
                                  icon: Icon(
                                    _playerState == PlayerState.playing
                                        ? Icons.pause_circle_filled
                                        : Icons.play_circle_filled,
                                    color: Colors.green,
                                  ),
                                  onPressed: () {
                                    if (_playerState == PlayerState.playing) {
                                      _audioPlayer.pause();
                                    } else {
                                      _audioPlayer.resume();
                                    }
                                  },
                                ),
                                // IconButton(
                                //   iconSize: 50,
                                //   icon: const Icon(Icons.stop_circle,
                                //       color: Colors.redAccent),
                                //   onPressed: () {
                                //     _audioPlayer.stop();
                                //   },
                                // ),
                              ],
                            ),
                          ],
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
