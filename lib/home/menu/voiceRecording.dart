import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class VoiceRecorderScreen extends StatefulWidget {
  const VoiceRecorderScreen({super.key});

  @override
  State<VoiceRecorderScreen> createState() =>
      _VoiceRecorderScreenState();
}

class _VoiceRecorderScreenState
    extends State<VoiceRecorderScreen> {
  final AudioRecorder _recorder = AudioRecorder();

  bool isRecording = false;
  bool isPaused = false;
  bool isCompleted = false;

  String? audioPath;
  int seconds = 0;

  Timer? _timer;

  final AudioPlayer _audioPlayer = AudioPlayer();

  String get formattedTime {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');

    return '$minutes:$secs';
  }

  Future<void> startRecording() async {
    try {
      final permission = await _recorder.hasPermission();

      if (!permission) {
        return;
      }

      final directory = await getApplicationDocumentsDirectory();

      final path =
          '${directory.path}/voice_${DateTime.now().millisecondsSinceEpoch}.m4a';

      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          sampleRate: 44100,
          numChannels: 1,
        ),
        path: path,
      );

      setState(() {
        audioPath = null;
        seconds = 0;
        isRecording = true;
        isPaused = false;
        isCompleted = false;
      });

      startTimer();
    } catch (e) {
      debugPrint('Recording Error: $e');
    }
  }

  void startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (!isPaused && mounted) {
          setState(() {
            seconds++;
          });
        }
      },
    );
  }

  Future<void> pauseRecording() async {
    await _recorder.pause();
    _timer?.cancel();

    setState(() {
      isPaused = true;
    });
  }

  Future<void> resumeRecording() async {
    await _recorder.resume();

    setState(() {
      isPaused = false;
    });

    startTimer();
  }

  Future<void> stopRecording() async {
    _timer?.cancel();

    final path = await _recorder.stop();

    debugPrint('VOICE FILE PATH: $path');

    setState(() {
      audioPath = path;
      isRecording = false;
      isPaused = false;
      isCompleted = path != null;
    });
  }

  Future<void> deleteRecording() async {
    if (audioPath != null) {
      final file = File(audioPath!);

      if (await file.exists()) {
        await file.delete();
      }
    }

    setState(() {
      audioPath = null;
      seconds = 0;
      isCompleted = false;
    });
  }

  Future<void> playRecording() async {
    if (audioPath == null) return;

    try {
      await _audioPlayer.setFilePath(audioPath!);
      await _audioPlayer.play();
    } catch (e) {
      debugPrint('Audio Playback Error: $e');
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _recorder.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Voice Recorder'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.mic_rounded,
                size: 75,
                color: Color(0xFF7C3AED),
              ),

              const SizedBox(height: 25),

              Text(
                formattedTime,
                style: const TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                isRecording
                    ? (isPaused ? 'Recording Paused' : 'Recording...')
                    : isCompleted
                    ? 'Recording Completed'
                    : 'Ready to Record',
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 40),

              if (!isRecording && !isCompleted)
                ElevatedButton.icon(
                  onPressed: startRecording,
                  icon: const Icon(Icons.mic),
                  label: const Text('Start Recording'),
                ),

              if (isRecording)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton.filled(
                      onPressed: isPaused
                          ? resumeRecording
                          : pauseRecording,
                      icon: Icon(
                        isPaused
                            ? Icons.play_arrow
                            : Icons.pause,
                      ),
                    ),

                    const SizedBox(width: 25),

                    IconButton.filled(
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      onPressed: stopRecording,
                      icon: const Icon(Icons.stop),
                    ),
                  ],
                ),

              if (isCompleted) ...[
                Text(
                  'Saved audio file',
                  style: const TextStyle(
                    color: Colors.green,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  audioPath ?? '',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 11),
                ),

                const SizedBox(height: 20),

                ElevatedButton.icon(
                  onPressed: playRecording,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Play Recording'),
                ),

                const SizedBox(height: 20),

                ElevatedButton.icon(
                  onPressed: deleteRecording,
                  icon: const Icon(Icons.delete),
                  label: const Text('Delete Recording'),
                ),

                TextButton(
                  onPressed: () {
                    setState(() {
                      audioPath = null;
                      seconds = 0;
                      isCompleted = false;
                    });
                  },
                  child: const Text('Record Again'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
