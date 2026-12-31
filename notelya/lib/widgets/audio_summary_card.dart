import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AudioSummaryCard extends StatefulWidget {
  final String title;
  final String summary;

  const AudioSummaryCard({
    super.key,
    required this.title,
    required this.summary,
  });

  @override
  State<AudioSummaryCard> createState() => _AudioSummaryCardState();
}

class _AudioSummaryCardState extends State<AudioSummaryCard> {
  final FlutterTts _tts = FlutterTts();
  bool _isPlaying = false;
  bool _isLoading = false;
  double _progress = 0;
  String? _error;

  @override
  void initState() {
    super.initState();
    _configureTts();
  }

  Future<void> _configureTts() async {
    try {
      await _tts.setLanguage('en-IN');
      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.0);
      await _tts.awaitSpeakCompletion(true);
      _tts.setStartHandler(() {
        if (mounted) setState(() => _isPlaying = true);
      });
      _tts.setCompletionHandler(() {
        if (mounted) {
          setState(() {
            _isPlaying = false;
            _progress = 1.0;
          });
        }
      });
      _tts.setCancelHandler(() {
        if (mounted) {
          setState(() {
            _isPlaying = false;
          });
        }
      });
      _tts.setErrorHandler((msg) {
        if (mounted) {
          setState(() {
            _isPlaying = false;
            _isLoading = false;
            _error = 'Audio summary is unavailable on this device.';
          });
        }
      });
      _tts.setProgressHandler((text, start, end, word) {
        if (!mounted) return;
        final total = text.isEmpty ? 1 : text.length;
        setState(() {
          _progress = (end / total).clamp(0.0, 1.0);
        });
      });
    } catch (_) {
      if (mounted) {
        setState(() {
          _error = 'Audio summary is unavailable on this device.';
        });
      }
    }
  }

  Future<void> _togglePlay() async {
    setState(() => _error = null);
    if (_isPlaying) {
      await _tts.stop();
      if (mounted) {
        setState(() {
          _isPlaying = false;
        });
      }
      return;
    }

    setState(() {
      _isLoading = true;
      _progress = 0;
    });
    try {
      await _tts.stop();
      setState(() {
        _isLoading = false;
        _isPlaying = true;
      });
      await _tts.speak(widget.summary);
    } catch (_) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isPlaying = false;
          _error = 'Could not play audio summary.';
        });
      }
    }
  }

  Future<void> _stop() async {
    await _tts.stop();
    if (mounted) {
      setState(() {
        _isPlaying = false;
        _progress = 0;
      });
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colorScheme.primaryContainer.withOpacity(0.75), Colors.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.headphones_rounded, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Audio Summary',
                      style: theme.textTheme.titleLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w800),
                    ),
                    Text(
                      'Listen to this topic explanation',
                      style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            widget.summary,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.5),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: _isPlaying || _progress > 0 ? _progress : 0,
              minHeight: 7,
              backgroundColor: colorScheme.outlineVariant.withOpacity(0.35),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              FilledButton.icon(
                onPressed: _isLoading ? null : _togglePlay,
                icon: Icon(_isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded),
                label: Text(_isLoading ? 'Loading...' : (_isPlaying ? 'Stop' : 'Listen')),
              ),
              const SizedBox(width: 10),
              if (_isPlaying || _progress > 0)
                TextButton.icon(
                  onPressed: _stop,
                  icon: const Icon(Icons.replay_rounded),
                  label: const Text('Reset'),
                ),
              const Spacer(),
              Text(
                _isPlaying ? 'Playing' : 'Student friendly',
                style: theme.textTheme.labelMedium?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.error)),
          ],
        ],
      ),
    );
  }
}
