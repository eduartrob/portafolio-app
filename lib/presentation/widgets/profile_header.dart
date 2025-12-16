import 'package:flutter/material.dart';
import '../../data/models/github_user.dart';
import '../theme/app_theme.dart';

/// Profile header section with avatar and user info
class ProfileHeader extends StatefulWidget {
  final GitHubUser user;

  const ProfileHeader({super.key, required this.user});

  @override
  State<ProfileHeader> createState() => _ProfileHeaderState();
}

class _ProfileHeaderState extends State<ProfileHeader>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar and action buttons row
          Transform.translate(
            offset: const Offset(0, -48),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildAvatar(),
                _buildActionButtons(),
              ],
            ),
          ),
          
          // Name and username
          Transform.translate(
            offset: const Offset(0, -32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildNameRow(),
                const SizedBox(height: 2),
                Text(
                  '@${widget.user.login}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                _buildBio(),
                const SizedBox(height: 12),
                _buildMetadata(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Stack(
      children: [
        // Avatar
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppTheme.backgroundDark,
              width: 4,
            ),
            boxShadow: AppTheme.cardShadow,
          ),
          child: ClipOval(
            child: Image.network(
              widget.user.avatarUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: AppTheme.surfaceDark,
                child: const Icon(Icons.person, size: 48),
              ),
            ),
          ),
        ),
        // Online indicator with pulse animation
        Positioned(
          bottom: 4,
          right: 4,
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: AppTheme.backgroundDark,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: AnimatedBuilder(
                animation: _pulseAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _pulseAnimation.value,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: const BoxDecoration(
                        color: AppTheme.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        // Message button
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppTheme.surfaceDark,
            border: Border.all(color: AppTheme.borderDark),
          ),
          child: IconButton(
            icon: const Icon(Icons.mail_outline, size: 20),
            onPressed: () {},
            color: Colors.white,
            padding: EdgeInsets.zero,
          ),
        ),
        const SizedBox(width: 8),
        // Follow button
        Container(
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppTheme.radiusFull),
            boxShadow: AppTheme.glowShadow(AppTheme.primary),
          ),
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              foregroundColor: AppTheme.backgroundDark,
              padding: const EdgeInsets.symmetric(horizontal: 20),
            ),
            child: const Text(
              'Follow',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNameRow() {
    return Row(
      children: [
        Text(
          widget.user.name,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(width: 6),
        const Icon(
          Icons.verified,
          color: AppTheme.primary,
          size: 22,
        ),
      ],
    );
  }

  Widget _buildBio() {
    return RichText(
      text: TextSpan(
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              height: 1.5,
            ),
        children: [
          TextSpan(text: widget.user.bio.isNotEmpty ? widget.user.bio : 'Building digital experiences with code. '),
          const TextSpan(
            text: 'Full Stack Engineer',
            style: TextStyle(color: AppTheme.primary),
          ),
          const TextSpan(text: ' crafting clean UIs & robust backends.'),
        ],
      ),
    );
  }

  Widget _buildMetadata() {
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: [
        if (widget.user.blog != null && widget.user.blog!.isNotEmpty)
          _buildMetadataItem(Icons.link, widget.user.blog!, isLink: true),
        if (widget.user.company != null && widget.user.company!.isNotEmpty)
          _buildMetadataItem(Icons.business, widget.user.company!),
        _buildMetadataItem(
          Icons.calendar_month,
          'Joined ${_formatDate(widget.user.createdAt)}',
        ),
      ],
    );
  }

  Widget _buildMetadataItem(IconData icon, String text, {bool isLink = false}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 14,
          color: AppTheme.textSecondary,
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: isLink ? AppTheme.primary : AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return '${months[date.month - 1]} ${date.year}';
  }
}
