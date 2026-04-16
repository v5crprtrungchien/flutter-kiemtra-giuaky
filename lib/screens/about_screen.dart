import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Về chúng tôi'),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade800, Colors.blue.shade500],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: const Center(
                  child: Icon(Icons.newspaper, size: 100, color: Colors.white70),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 65,
                    backgroundColor: Colors.blue,
                    child: Icon(Icons.person, size: 90, color: Colors.white),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Nguyễn Trung Chiến',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'MSSV: 20223264',
                    style: TextStyle(fontSize: 17, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 40),

                  _buildModernInfoCard(Icons.cake, 'Ngày sinh', '25/12/2004'), // ← Sửa thông tin
                  _buildModernInfoCard(Icons.school, 'Lớp', 'DCCNTT 13.10.18'),     // ← Sửa thông tin
                  _buildModernInfoCard(Icons.book, 'Môn học', 'Chuyên đề Tốt nghiệp 2 '),

                  const SizedBox(height: 40),
                  const Text(
                    'GIỚI THIỆU ỨNG DỤNG',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 1),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Ứng dụng Quản lý Tin tức Cá nhân được xây dựng bằng Flutter với kiến trúc sạch và trải nghiệm người dùng hiện đại. '
                        'Ứng dụng hỗ trợ xem tin tức thời sự, tìm kiếm nhanh chóng, đọc chi tiết bài viết và lưu trữ các bài báo yêu thích một cách dễ dàng. '
                        'Đây là sản phẩm hoàn thiện cho bài thi giữa kỳ môn Chuyên đề Tốt nghiệp 2.',
                    style: TextStyle(fontSize: 16.5, height: 1.7),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 50),
                  const Text(
                    '© 2026 - Nguyễn Trung Chiến',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernInfoCard(IconData icon, String title, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.blue),
        ),
        title: Text(title),
        subtitle: Text(value, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}