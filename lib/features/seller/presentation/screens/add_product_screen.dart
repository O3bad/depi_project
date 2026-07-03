import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            _Header(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 128),
                children: [
                  const _ImageSection(),
                  const SizedBox(height: 24),
                  _buildField('Product Name', 'e.g. iPhone 15 Pro Max'),
                  const SizedBox(height: 16),
                  _buildDropdownField('Category', 'Select Category'),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _buildField('Price (AED)', '0.00')),
                      const SizedBox(width: 12),
                      Expanded(child: _buildField('Stock Quantity', '0')),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildField('Product Description', 'Tell buyers more about your product features and conditions...', maxLines: 4),
                ],
              ),
            ),
            _BottomBar(),
            _ReviewBanner(),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, String hint, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF006039)),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: TextField(
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Color(0xFF666666), fontSize: 13),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF006039)),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(value, style: const TextStyle(fontSize: 13, color: Color(0xFF006039))),
              ),
              const Icon(Icons.keyboard_arrow_down, color: Color(0xFF006039)),
            ],
          ),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 24),
      decoration: const BoxDecoration(
        color: Color(0xFFC1A05B),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 2)],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back, color: Color(0xFF006039)),
            ),
          ),
          const SizedBox(width: 16),
          const Text('Add New Product', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
        ],
      ),
    );
  }
}

class _ImageSection extends StatelessWidget {
  const _ImageSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Product Images', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF006039))),
        const SizedBox(height: 8),
        SizedBox(
          height: 80,
          child: Row(
            children: [
              _UploadBox(),
              const SizedBox(width: 8),
              _ImageThumbnail(),
              const SizedBox(width: 8),
              _ImageThumbnail(),
              const SizedBox(width: 8),
              _ImageThumbnail(),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text('You can upload up to 5 images. High resolution PNG/JPG preferred.',
          style: TextStyle(fontSize: 11, color: Color(0xFF006039))),
      ],
    );
  }
}

class _UploadBox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 76, height: 76,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E7EB), width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add, color: Color(0xFF006039), size: 18),
          SizedBox(height: 4),
          Text('Add Main', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w500, color: Color(0xFF666666))),
        ],
      ),
    );
  }
}

class _ImageThumbnail extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 76, height: 76,
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: const Icon(Icons.image, color: Color(0xFFC1A05B)),
        ),
        Positioned(
          top: -4, right: -4,
          child: Container(
            width: 20, height: 20,
            decoration: const BoxDecoration(
              color: Color(0xFFC1A05B),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.close, size: 12, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

class _ReviewBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 88),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A1A),
        borderRadius: BorderRadius.all(Radius.circular(28)),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: Colors.white, size: 16),
          const SizedBox(width: 8),
          const Expanded(
            child: Text('Your listing will be reviewed within 24h',
              style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
          ),
          Text('Learn More',
            style: TextStyle(
              color: const Color(0xFFC1A05B),
              fontSize: 12,
              fontWeight: FontWeight.w700,
            )),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Product Published Successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            context.pop();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFC1A05B),
            foregroundColor: const Color(0xFF1A1A1A),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Publish Product', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward, color: Color(0xFF006039), size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
