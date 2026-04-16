import 'package:flutter/material.dart';

class PolicyScreen extends StatelessWidget {
  const PolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chính sách & Điều khoản')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSectionTitle('Chính sách Bảo mật'),
          const Text(
            'Ứng dụng tôn trọng và bảo vệ quyền riêng tư của người dùng. Chúng tôi chỉ lưu trữ dữ liệu tin yêu thích cục bộ trên thiết bị của bạn. Không có dữ liệu cá nhân nào được gửi lên máy chủ bên thứ ba.',
            style: TextStyle(fontSize: 16, height: 1.7),
          ),
          const SizedBox(height: 30),

          _buildSectionTitle('Điều khoản Sử dụng'),
          const Text(
            '• Ứng dụng sử dụng dữ liệu công khai từ API jsonplaceholder.typicode.com.\n'
                '• Người dùng được phép xem, tìm kiếm và lưu tin yêu thích.\n'
                '• Nghiêm cấm sử dụng ứng dụng vào mục đích vi phạm pháp luật hoặc thương mại không được phép.\n'
                '• Chúng tôi không chịu trách nhiệm về tính chính xác tuyệt đối của nội dung tin tức.\n'
                '• Việc tiếp tục sử dụng ứng dụng đồng nghĩa với việc bạn chấp nhận toàn bộ điều khoản này.\n\n'
                'Cập nhật lần cuối: Tháng 4 năm 2026',
            style: TextStyle(fontSize: 16, height: 1.7),
          ),
          const SizedBox(height: 40),
          const Divider(),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Cảm ơn bạn đã sử dụng ứng dụng!',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }
}