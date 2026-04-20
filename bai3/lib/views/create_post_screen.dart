import 'package:flutter/material.dart';
import 'package:bai3/controller/post_controller.dart';
import 'package:bai3/models/post_model.dart';
import 'package:bai3/utils/constants.dart';
import 'package:bai3/widgets/custom_text_field.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});
  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}
class _CreatePostScreenState extends State<CreatePostScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();
  final PostController postController = PostController();
  bool _isLoading = false;
  void submitPost() async{
    if(_titleController.text.isEmpty || _bodyController.text.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng nhập đầy đủ thông tin'),
        ),
      );
      return;
    }
    setState(() {
      _isLoading = true;
    });
    final newPost = PostModel(
      title: _titleController.text,
      body: _bodyController.text,
      userId: 1,
    );
    bool isSuccess = await postController.createPost(newPost);
    setState(() {
      _isLoading = false;
    });
    if(!mounted) return;
    if(isSuccess){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tạo bài viết thành công'),
          backgroundColor: Colors.green,
        ),
      );
      _titleController.clear();
      _bodyController.clear();

    }else{
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
        content: Text('Tạo bài viết thất bại'),
        backgroundColor: Colors.red,
        ),
      );
    }
  }
  @override
  void dispose(){
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài tập 3'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'MSSV: ${Constants.mssv}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue
              ),
            ),
            const SizedBox(height: 20),
            CustomTextField(
              controller: _titleController,
              labelText: 'Tiêu đề',
            ),
            CustomTextField(
              controller: _bodyController,
              labelText: 'Nội dung',
              maxLines: 5,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isLoading ? null : submitPost,
                child: _isLoading
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text('Gửi bài viết',
                style: TextStyle(fontSize: 18),
                ),
              )
            )
          ],
        )
      )
    );
  }
}