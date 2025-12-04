
class Validators {
  static bool isGLBFile(String filename) {
    final lowered = filename.toLowerCase();
    return lowered.endsWith('.glb');
  }

  static bool isFileSizeAllowed(int sizeBytes, {required int maxBytes}) {
    return sizeBytes <= maxBytes;
  }
}
