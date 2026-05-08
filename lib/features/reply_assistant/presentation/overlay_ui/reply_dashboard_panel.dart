import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/reply_tones.dart';
import '../bloc/reply_bloc.dart';

class ReplyDashboardPanel extends StatelessWidget {
  const ReplyDashboardPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 5,
          )
        ]
      ),
      padding: const EdgeInsets.all(24),
      child: BlocConsumer<ReplyBloc, ReplyState>(
        listener: (context, state) {
          if (state is ReplyError) {
             ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(
                 content: Text(state.message),
                 backgroundColor: Colors.red,
               )
             );
          }
        },
        builder: (context, state) {
          if (state is ReplyLoading) {
            return const SizedBox(
              height: 200,
              child: Center(child: CircularProgressIndicator())
            );
          }
          
          if (state is ScreenContextLoaded) {
            return _buildContextLoadedState(context, state);
          }
          
          if (state is RepliesGeneratedSuccess) {
            return _buildRepliesGeneratedState(context, state);
          }
          
          // Initial or Error
          return _buildInitialState(context);
        },
      ),
    );
  }

  Widget _buildInitialState(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.chat_bubble_outline, size: 48, color: Colors.deepPurple),
        const SizedBox(height: 16),
        Text(
          'TapReply Assistant',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () {
            context.read<ReplyBloc>().add(ReadScreenRequested());
          },
          icon: const Icon(Icons.document_scanner),
          label: const Text('Read Screen Context'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildContextLoadedState(BuildContext context, ScreenContextLoaded state) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Extracted Context',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isDark ? Colors.grey[800] : Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            state.context.text.isEmpty ? 'No text found...' : state.context.text,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Select Tone',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: ReplyTone.values.map((tone) {
              final isSelected = tone == state.selectedTone;
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text(tone.nameString),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      context.read<ReplyBloc>().add(ToneSelected(tone));
                    }
                  },
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {
            context.read<ReplyBloc>().add(GenerateRepliesRequested(state.context, state.selectedTone));
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: theme.colorScheme.onPrimary,
          ),
          child: const Text('Generate AI Replies'),
        ),
      ],
    );
  }

  Widget _buildRepliesGeneratedState(BuildContext context, RepliesGeneratedSuccess state) {
    final theme = Theme.of(context);
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Select a Reply',
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                context.read<ReplyBloc>().add(ReplyOverlayOpened());
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (state.options.isEmpty)
           const Center(child: Text('No replies generated.')),
        ...state.options.map((option) => Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Text(option.text),
                ),
                IconButton(
                  icon: const Icon(Icons.copy, color: Colors.deepPurple),
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: option.text));
                    context.read<ReplyBloc>().add(ReplyCopied(option));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Reply copied to clipboard!'))
                    );
                  },
                )
              ],
            ),
          ),
        )),
      ],
    );
  }
}
