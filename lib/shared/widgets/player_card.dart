import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class PlayerCard extends StatefulWidget {
  final String name;
  final double score;
  final bool isHost;
  final bool isEliminated;
  final bool isMe;
  final Function(String)? onRename;

  const PlayerCard({
    super.key,
    required this.name,
    required this.score,
    required this.isHost,
    this.isEliminated = false,
    this.isMe = false,
    this.onRename,
  });

  @override
  State<PlayerCard> createState() => _PlayerCardState();
}

class _PlayerCardState extends State<PlayerCard> {
  late TextEditingController _controller;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.name);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            backgroundColor: AppColors.purple,
            radius: 20,
            child: Text(
              widget.name.isNotEmpty ? widget.name[0].toUpperCase() : '?',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 16),
          
          // Name
          Expanded(
            child: _isEditing
                ? TextField(
                    controller: _controller,
                    autofocus: true,
                    style: const TextStyle(color: AppColors.textPrimary),
                    onSubmitted: (value) {
                      if (widget.onRename != null) widget.onRename!(value);
                      setState(() => _isEditing = false);
                    },
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Enter name',
                      hintStyle: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : GestureDetector(
                    onTap: widget.isMe ? () => setState(() => _isEditing = true) : null,
                    child: Row(
                      children: [
                        Text(
                          widget.name,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (widget.isHost) ...[
                          const SizedBox(width: 8),
                          const Icon(Icons.workspace_premium, color: Colors.amber, size: 20),
                        ],
                      ],
                    ),
                  ),
          ),

          // Score and Status
          Row(
            children: [
              if (widget.isEliminated)
                const Icon(Icons.close, color: AppColors.red, size: 24),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.purple.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${widget.score.toInt()} pts',
                  style: const TextStyle(color: AppColors.purple, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
