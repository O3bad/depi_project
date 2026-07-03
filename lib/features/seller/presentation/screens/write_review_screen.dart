import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class WriteReviewScreen extends StatelessWidget {
  const WriteReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _Header(),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _ProductSection(),
                  _RatingSection(),
                  _ReviewSection(),
                  _PhotoSection(),
                  _Footer(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFF3F4F6), width: 1)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: 44, height: 44,
              decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFF3F4F6)),
              child: const Icon(Icons.arrow_back, color: Color(0xFF006039)),
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Text(
              'Write Review',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A)),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 24),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFF3F4F6)),
        ),
        child: Row(
          children: [
            Container(
              width: 80, height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.headphones, color: Color(0xFFC1A05B), size: 40),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Purchased Product', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF666666))),
                  SizedBox(height: 4),
                  Text('Aura Sound Max Gen 2 -\nMidnight Black',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RatingSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 32, 24),
      child: Column(
        children: [
          const Text('How was your experience?',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
          const SizedBox(height: 8),
          const Text('Your feedback helps others make better choices.',
            style: TextStyle(fontSize: 13, color: Color(0xFF006039))),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Icon(Icons.star_border, size: 40, color: const Color(0xFF006039)),
            )),
          ),
        ],
      ),
    );
  }
}

class _ReviewSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Write your review', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF006039))),
          const SizedBox(height: 8),
          Container(
            height: 192,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: const TextField(
              maxLines: 8,
              decoration: InputDecoration(
                hintText: 'Tell us what you liked or disliked about \nthis product...',
                hintStyle: TextStyle(color: Color(0xFF666666), fontSize: 13),
                border: InputBorder.none,
                contentPadding: EdgeInsets.all(16),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Align(
            alignment: Alignment.centerRight,
            child: Text('0/500 characters', style: TextStyle(fontSize: 11, color: Color(0xFF666666))),
          ),
        ],
      ),
    );
  }
}

class _PhotoSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Add photos or videos', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF006039))),
          const SizedBox(height: 12),
          Row(
            children: [
              _UploadButton(),
              const SizedBox(width: 12),
              _PhotoThumbnail(),
              const SizedBox(width: 12),
              _PhotoPlaceholder(),
            ],
          ),
        ],
      ),
    );
  }
}

class _UploadButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96, height: 96,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E7EB), width: 2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.cloud_upload_outlined, color: Color(0xFF006039), size: 24),
          SizedBox(height: 4),
          Text('Upload', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF666666))),
        ],
      ),
    );
  }
}

class _PhotoThumbnail extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 96, height: 96,
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.image, color: Color(0xFFC1A05B)),
        ),
        Positioned(
          top: 8, right: 8,
          child: Container(
            width: 24, height: 24,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              shape: BoxShape.circle,
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2)],
            ),
            child: const Icon(Icons.close, size: 14, color: Color(0xFF006039)),
          ),
        ),
      ],
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96, height: 96,
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Icon(Icons.add, color: Color(0xFFC1A05B)),
    );
  }
}

class _Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A1A1A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 4,
              ),
              child: const Text('Submit Review', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 16),
          const Text('By submitting, you agree to our Terms of Use and\nCommunity Guidelines.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, color: Color(0xFF666666))),
        ],
      ),
    );
  }
}
