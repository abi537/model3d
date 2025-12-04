
import 'dart:html' as html;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:model_3d_web/core/utils/chunkstream.dart';
import '../bloc/admin_bloc.dart';

class UploadPage extends StatefulWidget {
  
  const UploadPage({super.key});

  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameC = TextEditingController();
  final _descC = TextEditingController();

  html.File? _pickedFile;
  Uint8List? _fileBytes;
  int _fileSize = 0;

  @override
  void dispose() {
    _nameC.dispose();
    _descC.dispose();
    super.dispose();
  }

  void _pickFile() {
    final input = html.FileUploadInputElement();
    input.accept = '.glb';
    input.click();
    input.onChange.listen((e) {
      final file = input.files?.first;
      if (file == null) return;

      final reader = html.FileReader();
      reader.readAsArrayBuffer(file);
      reader.onLoadEnd.listen((event) {
        setState(() {
          _pickedFile = file;
          _fileBytes = reader.result as Uint8List;
          _fileSize = file.size;
        });
      });
    });
  }

  void _upload() {
    if (_pickedFile == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Pick a .glb file')));
      return;
    }

    if (!_formKey.currentState!.validate()) return;

    // final stream = Stream<List<int>>.fromIterable([_fileBytes!]);
final stream = createChunkedStream(_fileBytes!);

    context.read<AdminBloc>().add(
          UploadModelEvent(
            filePath: _pickedFile!.name,
            name: _nameC.text.trim(),
            description: _descC.text.trim(),
            size: _fileSize,
            fileStream: stream,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload GLB')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: BlocConsumer<AdminBloc, AdminState>(
          listener: (context, state) {
            if (state is AdminFailure) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.message)));
            }

            if (state is AdminUploadSuccess) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Upload complete')));
            }

            if (state is AdminLoadedModels) {
              Navigator.pop(context); // go back to dashboard
            }
          },
          builder: (context, state) {
            double progress = 0;
            bool uploading = false;

            if (state is AdminUploadProgress) {
              uploading = true;
              progress = state.progress;
            }

            return Form(
              key: _formKey,
              child: ListView(
                children: [
                  TextFormField(
                    controller: _nameC,
                    decoration: const InputDecoration(labelText: 'Model Name'),
                    validator: (v) => v!.isEmpty ? 'Enter name' : null,
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    controller: _descC,
                    decoration:
                        const InputDecoration(labelText: 'Description (optional)'),
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: uploading ? null : _pickFile,
                        icon: const Icon(Icons.attach_file),
                        label: const Text('Pick .glb file'),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(_pickedFile?.name ?? 'No file selected'),
                      )
                    ],
                  ),

                  const SizedBox(height: 24),

                  if (uploading) ...[
                    LinearProgressIndicator(value: progress),
                    const SizedBox(height: 12),
                    Text("${(progress * 100).toStringAsFixed(0)}%"),
                    const SizedBox(height: 12),
                  ],

                  if (!uploading)
                    ElevatedButton(
                      onPressed: _upload,
                      child: const Text('Upload'),
                    )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
