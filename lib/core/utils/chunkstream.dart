import 'dart:async';
import 'dart:typed_data';

Stream<List<int>> createChunkedStream(Uint8List data, {int chunkSize = 64 * 1024}) {
  final controller = StreamController<List<int>>();

  () async {
    for (int i = 0; i < data.length; i += chunkSize) {
      int end = (i + chunkSize < data.length) ? i + chunkSize : data.length;
      controller.add(data.sublist(i, end));
      await Future.delayed(const Duration(milliseconds: 5)); // smoother UI, optional
    }
    controller.close();
  }();

  return controller.stream;
}
