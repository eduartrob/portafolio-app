import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Animated banner that shows code being typed with syntax highlighting
class TypingCodeBanner extends StatefulWidget {
  const TypingCodeBanner({super.key});

  @override
  State<TypingCodeBanner> createState() => _TypingCodeBannerState();
}

class _TypingCodeBannerState extends State<TypingCodeBanner>
    with TickerProviderStateMixin {
  late Timer _timer;
  int _charIndex = 0;
  int _lineIndex = 0;
  bool _showCursor = true;

  // Code lines with syntax highlighting tokens
  final List<List<CodeToken>> _codeLines = [
    [
      CodeToken('class', TokenType.keyword),
      CodeToken(' Developer ', TokenType.className),
      CodeToken('{', TokenType.punctuation),
    ],
    [
      CodeToken('  final ', TokenType.keyword),
      CodeToken('name', TokenType.variable),
      CodeToken(' = ', TokenType.punctuation),
      CodeToken('"Esduardo"', TokenType.string),
      CodeToken(';', TokenType.punctuation),
    ],
    [
      CodeToken('  final ', TokenType.keyword),
      CodeToken('skills', TokenType.variable),
      CodeToken(' = [', TokenType.punctuation),
    ],
    [
      CodeToken('    ', TokenType.plain),
      CodeToken('"Flutter"', TokenType.string),
      CodeToken(', ', TokenType.punctuation),
      CodeToken('"Backend"', TokenType.string),
      CodeToken(',', TokenType.punctuation),
    ],
    [
      CodeToken('    ', TokenType.plain),
      CodeToken('"TypeScript"', TokenType.string),
      CodeToken(', ', TokenType.punctuation),
      CodeToken('"Python"', TokenType.string),
    ],
    [
      CodeToken('  ];', TokenType.punctuation),
    ],
    [
      CodeToken('  ', TokenType.plain),
      CodeToken('bool', TokenType.keyword),
      CodeToken(' isPassionate = ', TokenType.variable),
      CodeToken('true', TokenType.boolean),
      CodeToken(';', TokenType.punctuation),
    ],
    [
      CodeToken('}', TokenType.punctuation),
    ],
  ];

  String get _currentText {
    final buffer = StringBuffer();
    for (int l = 0; l <= _lineIndex && l < _codeLines.length; l++) {
      final line = _codeLines[l];
      String lineText = '';
      for (var token in line) {
        lineText += token.text;
      }
      if (l < _lineIndex) {
        buffer.writeln(lineText);
      } else {
        // Current line being typed
        int chars = _charIndex;
        for (var token in line) {
          if (chars <= 0) break;
          if (chars >= token.text.length) {
            buffer.write(token.text);
            chars -= token.text.length;
          } else {
            buffer.write(token.text.substring(0, chars));
            break;
          }
        }
      }
    }
    return buffer.toString();
  }

  int get _currentLineLength {
    if (_lineIndex >= _codeLines.length) return 0;
    return _codeLines[_lineIndex].fold(0, (sum, t) => sum + t.text.length);
  }

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (!mounted) return;
      
      setState(() {
        _showCursor = !_showCursor || (_charIndex < _currentLineLength);
        
        if (_lineIndex < _codeLines.length) {
          if (_charIndex < _currentLineLength) {
            _charIndex++;
          } else {
            _charIndex = 0;
            _lineIndex++;
          }
        } else {
          // Restart animation after delay
          if (timer.tick % 60 == 0) {
            _charIndex = 0;
            _lineIndex = 0;
          }
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppTheme.bannerGradient,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.borderDark.withOpacity(0.5),
            width: 1,
          ),
        ),
      ),
      child: Stack(
        children: [
          // Code pattern background
          Positioned.fill(
            child: CustomPaint(
              painter: CodePatternPainter(),
            ),
          ),
          // Animated code
          Positioned(
            left: 16,
            top: 20,
            right: 16,
            bottom: 16,
            child: _buildCodeDisplay(),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeDisplay() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(
          color: AppTheme.borderDark.withOpacity(0.5),
        ),
      ),
      child: SingleChildScrollView(
        child: RichText(
          text: TextSpan(
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 11,
              height: 1.4,
            ),
            children: _buildTextSpans(),
          ),
        ),
      ),
    );
  }

  List<TextSpan> _buildTextSpans() {
    final spans = <TextSpan>[];
    
    for (int l = 0; l <= _lineIndex && l < _codeLines.length; l++) {
      final line = _codeLines[l];
      int chars = l < _lineIndex ? 999 : _charIndex;
      
      for (var token in line) {
        if (chars <= 0) break;
        final text = chars >= token.text.length
            ? token.text
            : token.text.substring(0, chars);
        chars -= token.text.length;
        
        spans.add(TextSpan(
          text: text,
          style: TextStyle(color: token.type.color),
        ));
      }
      
      // Add cursor at end of current line
      if (l == _lineIndex && _showCursor) {
        spans.add(const TextSpan(
          text: '▊',
          style: TextStyle(color: AppTheme.primary),
        ));
      }
      
      if (l < _lineIndex) {
        spans.add(const TextSpan(text: '\n'));
      }
    }
    
    return spans;
  }
}

/// Token types for syntax highlighting
enum TokenType {
  keyword,
  string,
  className,
  variable,
  punctuation,
  boolean,
  plain;

  Color get color {
    switch (this) {
      case TokenType.keyword:
        return const Color(0xFFFF7B72);
      case TokenType.string:
        return const Color(0xFFA5D6FF);
      case TokenType.className:
        return const Color(0xFFFFA657);
      case TokenType.variable:
        return const Color(0xFF79C0FF);
      case TokenType.boolean:
        return const Color(0xFFFF7B72);
      case TokenType.punctuation:
        return const Color(0xFF8B949E);
      case TokenType.plain:
        return Colors.white;
    }
  }
}

/// Code token with text and type
class CodeToken {
  final String text;
  final TokenType type;

  const CodeToken(this.text, this.type);
}

/// Custom painter for background code pattern
class CodePatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.primary.withOpacity(0.05)
      ..strokeWidth = 1;

    // Draw subtle grid pattern
    const spacing = 25.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.5, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
