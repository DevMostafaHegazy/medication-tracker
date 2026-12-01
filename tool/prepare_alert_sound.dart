import 'dart:io';
import 'dart:typed_data';

/// Prepares the bundled alert tone for notification use.
///
/// The source WAV is kept untouched. If it is shorter than 1.5 seconds, the
/// generated tone is padded with silence to exactly 2.0 seconds so looping
/// leaves an audible gap between repetitions. Longer originals are copied
/// byte-for-byte.
void main() {
  final File source = File('assets/sounds/source/polite_original.wav');
  final File target = File('assets/sounds/polite.wav');
  if (!source.existsSync()) {
    stderr.writeln('Missing ${source.path}');
    exitCode = 1;
    return;
  }
  final Uint8List bytes = source.readAsBytesSync();
  final _WavInfo info = _WavInfo.parse(bytes);
  stdout.writeln(
    'Source: ${info.channels} channel(s), ${info.sampleRate} Hz, '
    '${info.bitsPerSample}-bit, ${info.duration.toStringAsFixed(3)}s',
  );
  final Uint8List prepared = info.duration < 1.5
      ? _padToTwoSeconds(bytes, info)
      : bytes;
  target.writeAsBytesSync(prepared, flush: true);
  stdout.writeln('Wrote ${target.path} (${prepared.length} bytes)');
}

Uint8List _padToTwoSeconds(Uint8List bytes, _WavInfo info) {
  final int frameBytes = info.channels * (info.bitsPerSample ~/ 8);
  final int targetFrames = (info.sampleRate * 2.0).round();
  final int paddingBytes = (targetFrames - info.frameCount) * frameBytes;
  if (paddingBytes <= 0) return bytes;

  final int dataOffset = info.dataOffset;
  final int dataLength = info.dataLength;
  final Uint8List padded = Uint8List(bytes.length + paddingBytes);
  padded.setRange(0, dataOffset + dataLength, bytes);
  padded.fillRange(dataOffset + dataLength, padded.length, 0);
  final ByteData view = ByteData.sublistView(padded);

  // The generated file keeps one RIFF/data pair; update both sizes and any
  // chunks that followed the audio data keep their original offsets.
  view.setUint32(4, padded.length - 8, Endian.little);
  view.setUint32(dataOffset - 4, dataLength + paddingBytes, Endian.little);
  return padded;
}

class _WavInfo {
  const _WavInfo({
    required this.channels,
    required this.sampleRate,
    required this.bitsPerSample,
    required this.frameCount,
    required this.dataOffset,
    required this.dataLength,
  });

  final int channels;
  final int sampleRate;
  final int bitsPerSample;
  final int frameCount;
  final int dataOffset;
  final int dataLength;

  double get duration => frameCount / sampleRate;

  static _WavInfo parse(Uint8List bytes) {
    final ByteData data = ByteData.sublistView(bytes);
    if (String.fromCharCodes(bytes.sublist(0, 4)) != 'RIFF' ||
        String.fromCharCodes(bytes.sublist(8, 12)) != 'WAVE') {
      throw const FormatException('Expected a RIFF WAVE file.');
    }
    int offset = 12;
    int? channels;
    int? sampleRate;
    int? bitsPerSample;
    int? dataOffset;
    int? dataLength;
    while (offset + 8 <= bytes.length) {
      final String id = String.fromCharCodes(bytes.sublist(offset, offset + 4));
      final int size = data.getUint32(offset + 4, Endian.little);
      final int body = offset + 8;
      if (id == 'fmt ' && size >= 16) {
        final int format = data.getUint16(body, Endian.little);
        if (format != 1) {
          throw const FormatException('Only PCM WAV files are supported.');
        }
        channels = data.getUint16(body + 2, Endian.little);
        sampleRate = data.getUint32(body + 4, Endian.little);
        bitsPerSample = data.getUint16(body + 14, Endian.little);
      } else if (id == 'data') {
        dataOffset = body;
        dataLength = size;
      }
      offset = body + size + (size.isOdd ? 1 : 0);
    }
    if (channels == null ||
        sampleRate == null ||
        bitsPerSample == null ||
        dataOffset == null ||
        dataLength == null) {
      throw const FormatException('WAV is missing fmt or data chunks.');
    }
    final int frameBytes = channels * (bitsPerSample ~/ 8);
    return _WavInfo(
      channels: channels,
      sampleRate: sampleRate,
      bitsPerSample: bitsPerSample,
      frameCount: dataLength ~/ frameBytes,
      dataOffset: dataOffset,
      dataLength: dataLength,
    );
  }
}
