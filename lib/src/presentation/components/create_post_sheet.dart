import 'dart:async';
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librebook_flutter/src/localization/generated/app_localizations.dart';
import 'package:image_picker/image_picker.dart';
import '../../domain/models/book.dart';
import '../providers/audio_post_providers.dart';
import 'audio_post_creator.dart';

import '../../data/services/analytics_service.dart';
import '../../data/services/audio_post_upload_service.dart';
import '../../domain/models/feed_post.dart';
import '../../utils/app_haptics.dart';
import '../../utils/app_review_helper.dart';
import '../../utils/image_proxy_utils.dart';
import '../providers/auth_providers.dart';
import '../providers/feed_providers.dart';
import '../widgets/auth_required_view.dart';
import '../widgets/glass_surface.dart';
import '../widgets/hindi_input_wrapper.dart';
import '../../utils/app_snackbar.dart';
import '../../utils/user_name_formatter.dart';

Future<void> showCreatePostSheet(
  BuildContext context, {
  String? initialQuestion,
  String? questionLeafId,
  bool lockQuestion = false,
  String? bookId,
  String? bookTitle,
  String? bookAuthorName,
  String? bookCover,
  XFile? initialImage,
  String? initialAudioPath,
  int? initialAudioDurationMs,
  int? initialAudioSizeBytes,
  String? initialAudioMimeType,
  String? initialText,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (_) => GlassSurface(
      strong: true,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      child: _CreatePostSheet(
        initialQuestion: initialQuestion,
        questionLeafId: questionLeafId,
        lockQuestion: lockQuestion,
        bookId: bookId,
        bookTitle: bookTitle,
        bookAuthorName: bookAuthorName,
        bookCover: bookCover,
        initialImage: initialImage,
        initialAudioPath: initialAudioPath,
        initialAudioDurationMs: initialAudioDurationMs,
        initialAudioSizeBytes: initialAudioSizeBytes,
        initialAudioMimeType: initialAudioMimeType,
        initialText: initialText,
      ),
    ),
  );
}

class _CreatePostSheet extends ConsumerStatefulWidget {
  final String? initialQuestion;
  final String? questionLeafId;
  final bool lockQuestion;
  final String? bookId;
  final String? bookTitle;
  final String? bookAuthorName;
  final String? bookCover;
  final XFile? initialImage;
  final String? initialAudioPath;
  final int? initialAudioDurationMs;
  final int? initialAudioSizeBytes;
  final String? initialAudioMimeType;
  final String? initialText;

  const _CreatePostSheet({
    this.initialQuestion,
    this.questionLeafId,
    this.lockQuestion = false,
    this.bookId,
    this.bookTitle,
    this.bookAuthorName,
    this.bookCover,
    this.initialImage,
    this.initialAudioPath,
    this.initialAudioDurationMs,
    this.initialAudioSizeBytes,
    this.initialAudioMimeType,
    this.initialText,
  });

  @override
  ConsumerState<_CreatePostSheet> createState() => _CreatePostSheetState();
}

class _CreatePostSheetState extends ConsumerState<_CreatePostSheet> {
  final _audioCreatorKey = GlobalKey<AudioPostCreatorState>();
  late final AudioPostUploadService _audioUploadService;
  bool _isRecording = false;
  bool _isAudioUploading = false;
  String? _uploadedAudioUrl;
  String? _uploadedAudioObjectKey;
  bool _isPosted = false;
  bool _isDisposed = false;
  final _textController = TextEditingController();
  final _postFocusNode = FocusNode();
  final _picker = ImagePicker();
  bool _isSubmitting = false;
  String _visibility = 'public';
  XFile? _pickedImage;
  Uint8List? _pickedImageBytes;
  bool _isImageUploading = false;
  String? _uploadedImageUrl;
  String? _currentQuestion;
  bool _isChangingQuestion = false;
  bool _isAnsweringQuestion = false;
  bool _isQuestionDynamic = false;

  String? _audioPath;
  XFile? _audioFile;
  int _audioDurationMs = 0;
  int _audioSizeBytes = 0;
  String _audioMimeType = '';
  XFile? _audioCoverImage;
  Book? _referredBook;

  @override
  void initState() {
    super.initState();
    _audioUploadService = ref.read(audioPostUploadServiceProvider);
    _currentQuestion = widget.initialQuestion;
    _isAnsweringQuestion = widget.initialQuestion != null;
    _isQuestionDynamic = false;
    _pickedImage = widget.initialImage;
    if (widget.initialImage != null) {
      unawaited(_cachePickedImageBytes(widget.initialImage!));
    }
    if (widget.initialText != null) {
      _textController.text = widget.initialText!;
    }

    if (widget.initialAudioPath != null) {
      _audioPath = widget.initialAudioPath;
      _audioFile = XFile(
        widget.initialAudioPath!,
        mimeType: widget.initialAudioMimeType ?? 'audio/m4a',
      );
      _audioDurationMs = widget.initialAudioDurationMs ?? 0;
      _audioSizeBytes = widget.initialAudioSizeBytes ?? 0;
      _audioMimeType = widget.initialAudioMimeType ?? '';

      WidgetsBinding.instance.addPostFrameCallback((_) {
        _uploadSharedAudio(
          _audioFile!,
          _audioMimeType,
          _audioDurationMs,
          _audioSizeBytes,
        ).catchError((e, st) {
          debugPrint("Error uploading shared audio: $e\n$st");
        });
      });
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _textController.dispose();
    _postFocusNode.dispose();
    if (_uploadedAudioObjectKey != null && !_isPosted) {
      _audioUploadService.deleteAudioPostObject(_uploadedAudioObjectKey!);
    }
    super.dispose();
  }

  void _removeQuestion() {
    setState(() {
      _currentQuestion = null;
      _isAnsweringQuestion = false;
      _isQuestionDynamic = false;
    });
  }

  Future<void> _changeQuestion() async {
    if (_isChangingQuestion) return;
    setState(() => _isChangingQuestion = true);
    try {
      final questions = await ref.read(activeQuestionsProvider.future);
      if (questions.isNotEmpty) {
        final others = questions.where((q) => q != _currentQuestion).toList();
        final pool = others.isNotEmpty ? others : questions;
        pool.shuffle();
        if (mounted) setState(() => _currentQuestion = pool.first);
      }
    } catch (_) {
      // silently ignore
    } finally {
      if (mounted) setState(() => _isChangingQuestion = false);
    }
  }

  Future<void> _cachePickedImageBytes(XFile image) async {
    try {
      final bytes = await image.readAsBytes();
      if (!mounted || _pickedImage?.path != image.path) return;
      setState(() => _pickedImageBytes = bytes);
    } catch (e) {
      debugPrint('Error reading image preview: $e');
    }
  }

  Future<void> _pickImage() async {
    try {
      final image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
        maxWidth: 1200,
      );
      if (image == null) return;

      setState(() {
        _pickedImage = image;
        _isImageUploading = true;
      });

      final bytes = await image.readAsBytes();
      if (!mounted) return;
      setState(() {
        _pickedImageBytes = bytes;
      });

      final imageUrl = await ref
          .read(feedRepositoryProvider)
          .uploadPostImage(bytes, image.name);

      if (!mounted) return;
      setState(() {
        _uploadedImageUrl = imageUrl;
        _isImageUploading = false;
      });
    } catch (e) {
      debugPrint('Error picking/uploading image: $e');
      if (mounted) {
        setState(() {
          _isImageUploading = false;
          _pickedImage = null;
          _pickedImageBytes = null;
          _uploadedImageUrl = null;
        });
      }
    }
  }

  void _removeImage() => setState(() {
    _pickedImage = null;
    _pickedImageBytes = null;
    _uploadedImageUrl = null;
  });

  Future<void> _submit() async {
    final text = _textController.text.trim();
    if (text.isEmpty && _audioPath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.writeSomethingFirst),
        ),
      );
      return;
    }

    final user = await ref.read(currentUserProvider.future);
    if (!mounted) return;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.loginToPost)),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final imageUrl = _uploadedImageUrl;

      String? audioUrl = _uploadedAudioUrl;
      String? audioObjectKey = _uploadedAudioObjectKey;
      if (_audioPath != null &&
          ((audioUrl == null || audioUrl.trim().isEmpty) ||
              (audioObjectKey == null || audioObjectKey.trim().isEmpty))) {
        throw const AudioPostUploadException(
          'Audio upload has not completed. Please try again.',
        );
      }
      int? audioDurationMs = _audioDurationMs;
      int? audioSizeBytes = _audioSizeBytes;
      String? audioMimeType = _audioMimeType;
      String? audioCoverUrl;

      if (_audioPath != null) {
        if (_audioCoverImage != null) {
          final bytes = await _audioCoverImage!.readAsBytes();
          audioCoverUrl = await ref
              .read(feedRepositoryProvider)
              .uploadPostImage(bytes, _audioCoverImage!.name);
        }
      }

      final post = FeedPost(
        userId: user.id,
        username: user.username,
        displayName: user.displayName,
        penName: user.penName,
        userPhotoURL: user.photoURL,
        type: 'post',
        text: text,
        timestamp: DateTime.now().millisecondsSinceEpoch,
        likes: const [],
        visibility: _visibility,
        privacy: _visibility,
        imageUrl: imageUrl,
        question: _isAnsweringQuestion ? _currentQuestion : null,
        questionLeafId: _isAnsweringQuestion ? widget.questionLeafId : null,
        bookId: _audioPath != null ? _referredBook?.id : widget.bookId,
        bookTitle: _audioPath != null ? _referredBook?.title : widget.bookTitle,
        bookAuthorName: _audioPath != null
            ? _referredBook?.authors.map((a) => a.name.trim()).join(', ')
            : widget.bookAuthorName,
        bookCover: _audioPath != null
            ? _referredBook?.coverUrl
            : widget.bookCover,
        audioUrl: audioUrl,
        audioObjectKey: audioObjectKey,
        audioDurationMs: audioDurationMs,
        audioSizeBytes: audioSizeBytes,
        audioMimeType: audioMimeType,
        audioCoverUrl: audioCoverUrl,
      );

      await ref.read(feedRepositoryProvider).createFeedPost(post);
      _isPosted = true;
      AnalyticsService.logPostCreate();
      await AppHaptics.light();
      unawaited(AppReviewHelper.incrementActionAndCheck());
      refreshFeedAfterPostPublish(ref, userId: user.id);
      final questionLeafId = widget.questionLeafId?.trim();
      final bookId = widget.bookId?.trim();
      final question = widget.initialQuestion?.trim();
      if (questionLeafId != null &&
          questionLeafId.isNotEmpty &&
          bookId != null &&
          bookId.isNotEmpty &&
          question != null &&
          question.isNotEmpty) {
        ref.invalidate(
          questionLeafAnswersProvider(
            QuestionLeafAnswersQuery(
              bookId: bookId,
              leafId: questionLeafId,
              question: question,
            ),
          ),
        );
      }

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.postShared),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        showAppSnackBar(
          context,
          AppLocalizations.of(context)!.errorWithDetails(e.toString()),
          isError: true,
        );
      }
    }
  }

  Future<void> _uploadSharedAudio(
    XFile file,
    String mimeType,
    int durationMs,
    int sizeBytes,
  ) {
    return _uploadAudioFile(file, mimeType, durationMs, sizeBytes);
  }

  Future<void> _uploadAudioFile(
    XFile file,
    String mimeType,
    int durationMs,
    int sizeBytes,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    if (mounted) setState(() => _isAudioUploading = true);
    try {
      final user = await ref.read(currentUserProvider.future);
      if (_isDisposed || !mounted) return;
      if (user == null) {
        setState(() => _isAudioUploading = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.loginToPost)));
        return;
      }

      final result = await _audioUploadService.uploadAudioPost(
        file: file,
        userId: user.id,
        mimeType: mimeType,
        durationMs: durationMs,
        sizeBytes: sizeBytes,
      );

      if (_isDisposed) {
        _audioUploadService.deleteAudioPostObject(result.audioObjectKey);
        return;
      }
      if (!mounted) return;

      setState(() {
        _uploadedAudioUrl = result.audioUrl;
        _uploadedAudioObjectKey = result.audioObjectKey;
        _isAudioUploading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isAudioUploading = false);
      showAppSnackBar(
        context,
        l10n.audioUploadFailed(e.toString()),
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final l10n = AppLocalizations.of(context)!;
    final currentUserAsync = ref.watch(currentUserProvider);
    final user = currentUserAsync.asData?.value;
    final photoUrl = user?.photoURL;
    final name =
        user?.publicName ?? 'Reader';

    // Loading state
    if (currentUserAsync.isLoading) {
      return Padding(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 18 + bottomInset),
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    // Unauthenticated state
    if (user == null) {
      return Padding(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 18 + bottomInset),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _DragHandle(),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(
                  l10n.shareAnUpdate,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  tooltip: l10n.close,
                  visualDensity: VisualDensity.compact,
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const AuthRequiredView(
              icon: Icons.edit_rounded,
              padding: EdgeInsets.fromLTRB(16, 24, 16, 32),
            ),
          ],
        ),
      );
    }

    final maxSheetHeight =
        (MediaQuery.sizeOf(context).height -
                MediaQuery.paddingOf(context).top -
                bottomInset -
                12)
            .clamp(320.0, MediaQuery.sizeOf(context).height)
            .toDouble();

    // Main post creation UI
    return Padding(
      padding: EdgeInsets.fromLTRB(12, 10, 12, 12 + bottomInset),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxSheetHeight),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Drag handle
              _DragHandle(),
              const SizedBox(height: 10),

              // Header row: close + title + post button (close X on left)
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close_rounded, size: 20),
                    tooltip: l10n.close,
                    visualDensity: VisualDensity.compact,
                    onPressed:
                        (_isSubmitting ||
                            _isAudioUploading ||
                            _isImageUploading)
                        ? null
                        : () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    l10n.shareAnUpdate,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  _GlassPostButton(
                    label: l10n.postBtn,
                    isLoading:
                        _isSubmitting || _isAudioUploading || _isImageUploading,
                    onPressed:
                        (_isSubmitting ||
                            _isAudioUploading ||
                            _isImageUploading)
                        ? null
                        : _submit,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // User info row (moved outside and above card, username below display name removed)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 17,
                    backgroundImage: photoUrl != null && photoUrl.isNotEmpty
                        ? CachedNetworkImageProvider(
                            optimizedAvatarUrl(photoUrl)!,
                          )
                        : null,
                    child: photoUrl == null || photoUrl.isEmpty
                        ? Text(
                            name.substring(0, 1).toUpperCase(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  _VisibilitySelector(
                    value: _visibility,
                    onChanged: (val) => setState(() => _visibility = val!),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Main card containing question, text input, audio creator/editor, and image preview
              GlassSurface(
                borderRadius: BorderRadius.circular(18),
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Question prompt card
                    if (_isAnsweringQuestion && _currentQuestion != null) ...[
                      GlassSurface(
                        margin: const EdgeInsets.only(bottom: 8),
                        borderRadius: BorderRadius.circular(14),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 8, 10, 7),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 3,
                                    height: 32,
                                    margin: const EdgeInsets.only(right: 8),
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.primary,
                                      borderRadius: BorderRadius.circular(99),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      _currentQuestion!,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                        height: 1.3,
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (_isQuestionDynamic) ...[
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    _QuestionActionChip(
                                      icon: Icons.refresh_rounded,
                                      isLoading: _isChangingQuestion,
                                      label: l10n.changeQuestion,
                                      color: theme.colorScheme.primary,
                                      onTap: _isChangingQuestion
                                          ? null
                                          : _changeQuestion,
                                    ),
                                    Container(
                                      width: 1,
                                      height: 10,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 5,
                                      ),
                                      color: theme.colorScheme.outlineVariant,
                                    ),
                                    _QuestionActionChip(
                                      icon: Icons.close_rounded,
                                      label: l10n.remove,
                                      color: theme.colorScheme.onSurfaceVariant,
                                      onTap: _removeQuestion,
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],

                    // Text input (made taller height-wise)
                    HindiInputWrapper(
                      controller: _textController,
                      focusNode: _postFocusNode,
                      enabled: !_isSubmitting,
                      child: TextField(
                        controller: _textController,
                        focusNode: _postFocusNode,
                        maxLines: 10,
                        minLines: 6,
                        autofocus: true,
                        style: const TextStyle(fontSize: 14),
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.fromLTRB(
                            16,
                            16,
                            44,
                            40,
                          ),
                          hintText: _audioPath != null
                              ? l10n.postAudioHint
                              : _isAnsweringQuestion
                              ? l10n.answerQuestionHint
                              : l10n.postHint,
                          hintStyle: TextStyle(
                            color: theme.colorScheme.onSurfaceVariant,
                            fontSize: 13,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),

                    // Media upload progress indicator
                    if (_isAudioUploading || _isImageUploading) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'loading',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],

                    // Audio creator/editor subpanel (renders preview/recording state/etc.)
                    if (_pickedImage == null) ...[
                      AudioPostCreator(
                        key: _audioCreatorKey,
                        initialAudioPath: widget.initialAudioPath,
                        initialAudioDurationMs: widget.initialAudioDurationMs,
                        initialAudioSizeBytes: widget.initialAudioSizeBytes,
                        initialAudioMimeType: widget.initialAudioMimeType,
                        onAudioChanged:
                            (file, durationMs, sizeBytes, mimeType) async {
                              setState(() {
                                _audioFile = file;
                                _audioPath = file?.path;
                                _audioDurationMs = durationMs;
                                _audioSizeBytes = sizeBytes;
                                _audioMimeType = mimeType;
                              });

                              if (file != null) {
                                // Delete any previously uploaded audio first
                                if (_uploadedAudioObjectKey != null) {
                                  final keyToDelete = _uploadedAudioObjectKey!;
                                  setState(() {
                                    _uploadedAudioUrl = null;
                                    _uploadedAudioObjectKey = null;
                                  });
                                  _audioUploadService.deleteAudioPostObject(
                                    keyToDelete,
                                  );
                                }

                                await _uploadAudioFile(
                                  file,
                                  mimeType,
                                  durationMs,
                                  sizeBytes,
                                );
                              } else {
                                // Audio removed by user
                                if (_uploadedAudioObjectKey != null) {
                                  final keyToDelete = _uploadedAudioObjectKey!;
                                  setState(() {
                                    _uploadedAudioUrl = null;
                                    _uploadedAudioObjectKey = null;
                                  });
                                  // Fire-and-forget delete
                                  _audioUploadService.deleteAudioPostObject(
                                    keyToDelete,
                                  );
                                }
                              }
                            },
                        onCoverChanged: (cover) {
                          setState(() {
                            _audioCoverImage = cover;
                          });
                        },
                        onBookReferred: (book) {
                          setState(() {
                            _referredBook = book;
                          });
                        },
                        onRecordingStateChanged: (rec) {
                          setState(() {
                            _isRecording = rec;
                          });
                        },
                      ),
                    ],

                    // Image preview
                    if (_pickedImage != null) ...[
                      const SizedBox(height: 8),
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: _pickedImageBytes == null
                                ? const SizedBox(
                                    height: 160,
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  )
                                : Image.memory(
                                    _pickedImageBytes!,
                                    height: 160,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                          Positioned(
                            top: 6,
                            right: 6,
                            child: IconButton.filledTonal(
                              onPressed: _removeImage,
                              icon: const Icon(Icons.close_rounded, size: 16),
                              tooltip: l10n.removeImage,
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.black54,
                                foregroundColor: Colors.white,
                                minimumSize: const Size(28, 28),
                                padding: EdgeInsets.zero,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Bottom actions bar
              GlassSurface(
                borderRadius: BorderRadius.circular(16),
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ActionButton(
                        icon: Icons.image_outlined,
                        label: l10n.addImage,
                        disabled:
                            _audioPath != null ||
                            _isRecording ||
                            _isImageUploading,
                        onTap: _pickImage,
                      ),
                      _VerticalDivider(),
                      _ActionButton(
                        icon: Icons.mic_none_outlined,
                        label: l10n.recordAudio,
                        disabled:
                            _pickedImage != null ||
                            _audioPath != null ||
                            _isRecording ||
                            _isAudioUploading ||
                            _isImageUploading,
                        onTap: () {
                          _audioCreatorKey.currentState?.startRecording();
                        },
                      ),
                      _VerticalDivider(),
                      _ActionButton(
                        icon: Icons.audio_file_outlined,
                        label: l10n.uploadAudio,
                        disabled:
                            _pickedImage != null ||
                            _audioPath != null ||
                            _isRecording ||
                            _isAudioUploading ||
                            _isImageUploading,
                        onTap: () {
                          _audioCreatorKey.currentState?.pickAudioFile();
                        },
                      ),
                      if (widget.initialQuestion == null) ...[
                        _VerticalDivider(),
                        _ActionButton(
                          icon: Icons.help_outline_rounded,
                          label: l10n.answerQuestionAction,
                          active: _isAnsweringQuestion,
                          onTap: () async {
                            setState(() {
                              _isAnsweringQuestion = !_isAnsweringQuestion;
                              _isQuestionDynamic = _isAnsweringQuestion;
                            });
                            if (_isAnsweringQuestion) {
                              if (_currentQuestion == null) {
                                await _changeQuestion();
                              }
                            } else {
                              setState(() {
                                _currentQuestion = null;
                              });
                            }
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Compact pill-shaped action chip for question actions.
class _QuestionActionChip extends StatelessWidget {
  const _QuestionActionChip({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    this.isLoading = false,
  });

  final IconData? icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isLoading)
            SizedBox(
              width: 10,
              height: 10,
              child: CircularProgressIndicator(strokeWidth: 1.5, color: color),
            )
          else if (icon != null)
            Icon(icon, size: 11, color: color),
          const SizedBox(width: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Small drag handle indicator at the top of the sheet.
class _DragHandle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 36,
        height: 4,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.outlineVariant,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}

class _VisibilitySelector extends StatelessWidget {
  const _VisibilitySelector({required this.value, required this.onChanged});

  final String value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlassSurface(
      borderRadius: BorderRadius.circular(16),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          iconSize: 16,
          isDense: true,
          borderRadius: BorderRadius.circular(12),
          iconEnabledColor: theme.colorScheme.primary,
          dropdownColor: theme.colorScheme.surfaceContainerHighest,
          style: TextStyle(
            fontSize: 12,
            color: theme.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
          items: [
            DropdownMenuItem(
              value: 'public',
              child: Text(AppLocalizations.of(context)!.public),
            ),
            DropdownMenuItem(
              value: 'followers',
              child: Text(AppLocalizations.of(context)!.followers),
            ),
          ],
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _GlassPostButton extends StatelessWidget {
  const _GlassPostButton({
    required this.label,
    required this.isLoading,
    required this.onPressed,
  });

  final String label;
  final bool isLoading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final enabled = onPressed != null;
    return Opacity(
      opacity: enabled ? 1 : 0.58,
      child: GlassSurface(
        strong: true,
        borderRadius: BorderRadius.circular(20),
        onTap: onPressed,
        semanticButton: true,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 52, minHeight: 32),
          child: Center(
            child: isLoading
                ? SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: scheme.primary,
                    ),
                  )
                : Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: scheme.primary,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.disabled = false,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool disabled;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = disabled
        ? theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.38)
        : active
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurfaceVariant;

    return Semantics(
      button: true,
      enabled: !disabled,
      label: label,
      child: InkWell(
        onTap: disabled ? null : onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          constraints: const BoxConstraints(minWidth: 88, minHeight: 58),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
          decoration: active
              ? BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                )
              : null,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  height: 1.1,
                  fontWeight: active ? FontWeight.bold : FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 24,
      color: Theme.of(
        context,
      ).colorScheme.outlineVariant.withValues(alpha: 0.4),
    );
  }
}
