import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class SarvamSpeechService {

  static const String apiUrl =
      'https://api.sarvam.ai/speech-to-text';

  // Testing only. Do not keep your production API key here.
  static const String apiKey = 'sk_18so6mi7_GjtP4u6SLOXslNKxrojCBb22';

  static Future<String> convertSpeech({
    required String audioPath,
    required String mode,
  }) async {

    try {

      var request = http.MultipartRequest(
        'POST',
        Uri.parse(apiUrl),
      );

      request.headers['api-subscription-key'] = apiKey;

      request.fields['model'] = 'saaras:v4';
      request.fields['mode'] = mode;

      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          audioPath,
        ),
      );

      var response = await request.send();

      var responseBody =
      await response.stream.bytesToString();

      if (response.statusCode == 200) {

        var result = jsonDecode(responseBody);

        return result['transcript'] ?? '';

      } else {
        throw Exception(
          'Sarvam Error: ${response.statusCode} - $responseBody',
        );
      }

    } catch (e) {
      throw Exception('Speech conversion failed: $e');
    }
  }
}

final AudioRecorder audioRecorder = AudioRecorder();

String? recordedAudioPath;

Future<void> startRecording() async {

  final hasPermission =
  await audioRecorder.hasPermission();

  if (!hasPermission) {
    throw Exception('Microphone permission denied');
  }

  final directory =
  await getTemporaryDirectory();

  recordedAudioPath =
  '${directory.path}/sarvam_audio.wav';

  await audioRecorder.start(
    const RecordConfig(
      encoder: AudioEncoder.wav,
      sampleRate: 16000,
      numChannels: 1,
    ),
    path: recordedAudioPath!,
  );
}

Future<String?> stopRecording() async {

  final path = await audioRecorder.stop();

  return path;
}


Future<void> convertTamilToEnglish() async {

  final audioPath = await stopRecording();

  if (audioPath == null || !File(audioPath).existsSync()) {
    return;
  }

  try {

    final result =
    await SarvamSpeechService.convertSpeech(
      audioPath: audioPath,
      mode: 'translate',
    );

    print('English Translation: $result');

  } catch (e) {
    print('Error: $e');
  }
}

