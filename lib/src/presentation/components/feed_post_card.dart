import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/feed_post.dart';
import '../../domain/models/book.dart';
import '../../domain/models/comment.dart';
import '../../data/services/analytics_service.dart';
import '../providers/feed_providers.dart';
import '../providers/audio_post_providers.dart';
import '../providers/auth_providers.dart';
import '../providers/book_providers.dart';
import '../providers/comment_providers.dart';
import '../providers/local_comments_notifier.dart';
import '../widgets/comment_widgets.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../routing/app_router.dart';
import '../routing/app_routes.dart';
import '../../utils/app_link_helper.dart';
import '../../utils/app_haptics.dart';
import '../../utils/format_utils.dart';
import '../../utils/image_proxy_utils.dart';
import '../utils/writer_media_utils.dart';
import '../utils/optimistic_mutation.dart';
import '../widgets/report_dialog.dart';
import '../widgets/hindi_input_wrapper.dart';
import '../widgets/glass_surface.dart';
import 'package:librebook_flutter/src/localization/generated/app_localizations.dart';
import 'book/gradient_quote_card.dart';
import 'book/gradient_book_card.dart';
import 'book/gradient_review_card.dart';
import 'book/shared_review_card.dart';
import '../widgets/audio_post_player.dart';
import 'audio_post_creator.dart';
import '../widgets/feed_media_playable_card.dart';
import '../../utils/user_name_formatter.dart';

/// Maps post type â†’ accent colour
Color _typeColor(String type, ColorScheme scheme) {
  switch (type.toLowerCase()) {
    case 'review':
      return scheme.primary;
    case 'quote':
      return scheme.tertiary;
    case 'testimony':
      return scheme.secondary;
    default:
      return scheme.primary;
  }
}

/// Maps post type â†’ icon
IconData _typeIcon(String type) {
  switch (type.toLowerCase()) {
    case 'review':
      return Icons.star_rounded;
    case 'quote':
      return Icons.format_quote_rounded;
    case 'testimony':
      return Icons.favorite_rounded;
    default:
      return Icons.edit_note_rounded;
  }
}

String _typeLabel(String type, AppLocalizations l10n) {
  switch (type.toLowerCase()) {
    case 'comment':
      return l10n.feedTypeComment;
    case 'quote':
      return l10n.feedTypeQuote;
    case 'review':
      return l10n.feedTypeReview;
    case 'testimony':
      return l10n.feedTypeTestimony;
    case 'post':
    default:
      return l10n.feedTypePost;
  }
}

String? normalizeFeedBookId(dynamic value) {
  final normalized = value?.toString().trim();
  if (normalized == null || normalized.isEmpty) return null;
  final lower = normalized.toLowerCase();
  if (lower == 'null' || lower == 'undefined') return null;
  return normalized;
}

class FeedPostCard extends ConsumerStatefulWidget {
  final FeedPost post;
  final bool openOnTap;
  final bool autoPlayAudio;
  final ValueChanged<FeedPost>? onReplyToQuestion;
  const FeedPostCard({
    super.key,
    required this.post,
    this.openOnTap = true,
    this.autoPlayAudio = false,
    this.onReplyToQuestion,
  });

  @override
  ConsumerState<FeedPostCard> createState() => _FeedPostCardState();
}

class _FeedPostCardState extends ConsumerState<FeedPostCard> {
  bool _liking = false;
  bool _deleting = false;
  bool _editing = false;
  bool? _optimisticLiked;
  int? _optimisticLikesCount;

  @override
  void didUpdateWidget(covariant FeedPostCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.post.id != widget.post.id) {
      _liking = false;
      _deleting = false;
      _editing = false;
      _optimisticLiked = null;
      _optimisticLikesCount = null;
    }
  }

  Future<void> _toggleLike() async {
    if (_liking) return;
    final user = ref.read(currentUserProvider).asData?.value;
    if (widget.post.id == null) return;
    if (user == null) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.signInToContinueAction)));
      return;
    }

    final wasLiked = _optimisticLiked ?? widget.post.likes.contains(user.id);
    final prevCount =
        _optimisticLikesCount ??
        widget.post.likesCount ??
        widget.post.likes.length;

    setState(() {
      _optimisticLiked = !wasLiked;
      _optimisticLikesCount = wasLiked ? prevCount - 1 : prevCount + 1;
      _liking = true;
    });

    try {
      await runOptimisticMutation(
        ref.read(feedRepositoryProvider).toggleLike(widget.post.id!, user.id),
      );
      await AppHaptics.light();
      // No need to invalidate, optimistic state handles it
    } catch (e) {
      // Revert on error
      if (mounted) {
        setState(() {
          _optimisticLiked = wasLiked;
          _optimisticLikesCount = prevCount;
        });
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.errorWithDetails(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _liking = false);
    }
  }

  Future<void> _deletePost() async {
    if (_deleting || widget.post.id == null) return;

    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deletePostTitle),
        content: Text(l10n.deletePostContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _deleting = true);
    try {
      await ref.read(feedRepositoryProvider).deleteFeedPost(widget.post.id!);
      for (final filter in FeedFilter.values) {
        ref
            .read(pagedFeedPostsProvider(filter).notifier)
            .removePost(widget.post.id!);
      }
      ref
          .read(pagedUserFeedPostsProvider(widget.post.userId).notifier)
          .removePost(widget.post.id!);
      ref.invalidate(feedPostsProvider);
      ref.invalidate(filteredFeedPostsProvider(FeedFilter.public));
      ref.invalidate(filteredFeedPostsProvider(FeedFilter.following));
      ref.invalidate(filteredFeedPostsProvider(FeedFilter.mine));
      ref.invalidate(userFeedPostsProvider(widget.post.userId));
      ref.invalidate(liveSinglePostProvider(widget.post.id!));

      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.postDeleted)));
      if (!widget.openOnTap) {
        Navigator.of(context).maybePop();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _deleting = false);
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.couldNotDeletePost(e.toString()))),
        );
      }
    }
  }

  Future<void> _showEditPostSheet() async {
    final postId = widget.post.id;
    if (_editing || postId == null) return;

    final textController = TextEditingController(text: widget.post.text);
    final audioCreatorKey = GlobalKey<AudioPostCreatorState>();
    var imageUrl = widget.post.imageUrl;
    XFile? pickedImage;
    var audioUrl = widget.post.audioUrl;
    var audioObjectKey = widget.post.audioObjectKey;
    int? audioDurationMs = widget.post.audioDurationMs;
    int? audioSizeBytes = widget.post.audioSizeBytes;
    var audioMimeType = widget.post.audioMimeType;
    var audioCoverUrl = widget.post.audioCoverUrl;
    String? audioPath;
    String? uploadedAudioUrl;
    String? uploadedAudioObjectKey;
    XFile? audioCoverImage;
    Book? referredBook;
    var audioCoverTouched = false;
    var isAudioUploading = false;
    var isRecordingAudio = false;
    var audioUploadCommitted = false;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setModalState) {
          final l10n = AppLocalizations.of(context)!;
          final bottomInset = MediaQuery.of(context).viewInsets.bottom;
          final hasExistingAudio =
              audioUrl != null && audioUrl!.isNotEmpty && audioPath == null;
          final canSave = !_editing && !isAudioUploading && !isRecordingAudio;

          return Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, bottomInset + 16),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.editPost,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded, size: 20),
                        tooltip: l10n.close,
                        visualDensity: VisualDensity.compact,
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: textController,
                    minLines: 3,
                    maxLines: 8,
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      hintText: l10n.updateYourPost,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (pickedImage != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: FutureBuilder(
                        future: pickedImage!.readAsBytes(),
                        builder: (context, snapshot) {
                          if (!snapshot.hasData) {
                            return Container(
                              height: 150,
                              width: double.infinity,
                              color: Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                            );
                          }
                          return Image.memory(
                            snapshot.data!,
                            height: 150,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                  ] else if (imageUrl != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CachedNetworkImage(
                        imageUrl: optimizedImageUrl(
                          imageUrl!,
                          width: 600,
                          height: 300,
                          fit: 'cover',
                        ),
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          height: 150,
                          color: Theme.of(
                            context,
                          ).colorScheme.surfaceContainerHighest,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        errorWidget: (context, url, error) => const SizedBox(),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (hasExistingAudio) ...[
                    AudioPostPlayer(
                      post: widget.post.copyWith(
                        audioUrl: audioUrl,
                        audioObjectKey: audioObjectKey,
                        audioDurationMs: audioDurationMs,
                        audioSizeBytes: audioSizeBytes,
                        audioMimeType: audioMimeType,
                        audioCoverUrl: audioCoverUrl,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  AudioPostCreator(
                    key: audioCreatorKey,
                    onAudioChanged:
                        (file, durationMs, sizeBytes, mimeType) async {
                          setModalState(() {
                            audioPath = file?.path;
                            audioDurationMs = file == null
                                ? widget.post.audioDurationMs
                                : durationMs;
                            audioSizeBytes = file == null
                                ? widget.post.audioSizeBytes
                                : sizeBytes;
                            audioMimeType = file == null
                                ? widget.post.audioMimeType
                                : mimeType;
                          });

                          if (file == null) {
                            final keyToDelete = uploadedAudioObjectKey;
                            setModalState(() {
                              uploadedAudioUrl = null;
                              uploadedAudioObjectKey = null;
                              isAudioUploading = false;
                            });
                            if (keyToDelete != null) {
                              await ref
                                  .read(audioPostUploadServiceProvider)
                                  .deleteAudioPostObject(keyToDelete);
                            }
                            return;
                          }

                          final previousUploadedKey = uploadedAudioObjectKey;
                          setModalState(() {
                            uploadedAudioUrl = null;
                            uploadedAudioObjectKey = null;
                            isAudioUploading = true;
                          });
                          if (previousUploadedKey != null) {
                            await ref
                                .read(audioPostUploadServiceProvider)
                                .deleteAudioPostObject(previousUploadedKey);
                          }

                          try {
                            final user = await ref.read(
                              currentUserProvider.future,
                            );
                            if (user == null) {
                              throw Exception(
                                'Login is required to upload audio.',
                              );
                            }
                            final result = await ref
                                .read(audioPostUploadServiceProvider)
                                .uploadAudioPost(
                                  file: file,
                                  userId: user.id,
                                  mimeType: mimeType,
                                  durationMs: durationMs,
                                  sizeBytes: sizeBytes,
                                );
                            if (!sheetContext.mounted) {
                              await ref
                                  .read(audioPostUploadServiceProvider)
                                  .deleteAudioPostObject(result.audioObjectKey);
                              return;
                            }
                            setModalState(() {
                              uploadedAudioUrl = result.audioUrl;
                              uploadedAudioObjectKey = result.audioObjectKey;
                              audioObjectKey = result.audioObjectKey;
                              isAudioUploading = false;
                            });
                          } catch (e) {
                            if (sheetContext.mounted) {
                              setModalState(() => isAudioUploading = false);
                            }
                            if (mounted) {
                              ScaffoldMessenger.of(this.context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    l10n.audioUploadFailed(e.toString()),
                                  ),
                                ),
                              );
                            }
                          }
                        },
                    onCoverChanged: (cover) {
                      setModalState(() {
                        audioCoverTouched = true;
                        audioCoverImage = cover;
                      });
                    },
                    onBookReferred: (book) {
                      setModalState(() {
                        audioCoverTouched = true;
                        referredBook = book;
                      });
                    },
                    onRecordingStateChanged: (recording) {
                      setModalState(() => isRecordingAudio = recording);
                    },
                  ),
                  if (isAudioUploading) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          l10n.uploadingAudio,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () async {
                          final image = await ImagePicker().pickImage(
                            source: ImageSource.gallery,
                            imageQuality: 88,
                          );
                          if (image == null) return;
                          setModalState(() => pickedImage = image);
                        },
                        icon: const Icon(Icons.image_outlined),
                        label: Text(
                          imageUrl == null && pickedImage == null
                              ? l10n.addImage
                              : l10n.replaceImage,
                        ),
                      ),
                      if (imageUrl != null || pickedImage != null)
                        OutlinedButton.icon(
                          onPressed: () {
                            setModalState(() {
                              imageUrl = null;
                              pickedImage = null;
                            });
                          },
                          icon: const Icon(Icons.delete_outline_rounded),
                          label: Text(l10n.removeImage),
                        ),
                      OutlinedButton.icon(
                        onPressed: isRecordingAudio
                            ? null
                            : () => audioCreatorKey.currentState
                                  ?.startRecording(),
                        icon: const Icon(Icons.mic_none_outlined),
                        label: Text(l10n.recordAudio),
                      ),
                      OutlinedButton.icon(
                        onPressed: isRecordingAudio
                            ? null
                            : () =>
                                  audioCreatorKey.currentState?.pickAudioFile(),
                        icon: const Icon(Icons.upload_file_outlined),
                        label: Text(
                          audioUrl == null && audioPath == null
                              ? l10n.addAudio
                              : l10n.replaceAudio,
                        ),
                      ),
                      if (audioUrl != null || audioPath != null)
                        OutlinedButton.icon(
                          onPressed: () async {
                            final keyToDelete = uploadedAudioObjectKey;
                            await audioCreatorKey.currentState
                                ?.cancelRecording();
                            setModalState(() {
                              audioUrl = null;
                              audioObjectKey = null;
                              audioDurationMs = null;
                              audioSizeBytes = null;
                              audioMimeType = null;
                              audioCoverUrl = null;
                              audioPath = null;
                              uploadedAudioUrl = null;
                              uploadedAudioObjectKey = null;
                              audioCoverImage = null;
                              referredBook = null;
                              audioCoverTouched = false;
                              isAudioUploading = false;
                              isRecordingAudio = false;
                            });
                            if (keyToDelete != null) {
                              await ref
                                  .read(audioPostUploadServiceProvider)
                                  .deleteAudioPostObject(keyToDelete);
                            }
                          },
                          icon: const Icon(Icons.delete_outline_rounded),
                          label: Text(l10n.removeAudio),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: canSave
                        ? () async {
                            final text = textController.text.trim();
                            final nextAudioUrl = uploadedAudioUrl ?? audioUrl;
                            if (text.isEmpty &&
                                (nextAudioUrl == null ||
                                    nextAudioUrl.isEmpty)) {
                              return;
                            }
                            setState(() => _editing = true);
                            try {
                              var nextImageUrl = imageUrl;
                              if (pickedImage != null) {
                                final bytes = await pickedImage!.readAsBytes();
                                nextImageUrl = await ref
                                    .read(feedRepositoryProvider)
                                    .uploadPostImage(bytes, pickedImage!.name);
                              }

                              final isReplacingAudio = uploadedAudioUrl != null;
                              final nextAudioObjectKey = isReplacingAudio
                                  ? uploadedAudioObjectKey
                                  : (nextAudioUrl == null
                                        ? null
                                        : widget.post.audioObjectKey);
                              final nextAudioDurationMs = isReplacingAudio
                                  ? audioDurationMs
                                  : (nextAudioUrl == null
                                        ? null
                                        : widget.post.audioDurationMs);
                              final nextAudioSizeBytes = isReplacingAudio
                                  ? audioSizeBytes
                                  : (nextAudioUrl == null
                                        ? null
                                        : widget.post.audioSizeBytes);
                              final nextAudioMimeType = isReplacingAudio
                                  ? audioMimeType
                                  : (nextAudioUrl == null
                                        ? null
                                        : widget.post.audioMimeType);
                              var nextAudioCoverUrl = nextAudioUrl == null
                                  ? null
                                  : widget.post.audioCoverUrl;
                              if (isReplacingAudio) {
                                nextAudioCoverUrl = audioCoverUrl;
                                if (audioCoverImage != null) {
                                  final bytes = await audioCoverImage!
                                      .readAsBytes();
                                  nextAudioCoverUrl = await ref
                                      .read(feedRepositoryProvider)
                                      .uploadPostImage(
                                        bytes,
                                        audioCoverImage!.name,
                                      );
                                } else if (audioCoverTouched) {
                                  nextAudioCoverUrl = null;
                                }
                              }

                              final updates = <String, dynamic>{
                                'text': text,
                                'imageUrl': nextImageUrl,
                                'audioUrl': nextAudioUrl,
                                'audioObjectKey': nextAudioObjectKey,
                                'audioDurationMs': nextAudioDurationMs,
                                'audioSizeBytes': nextAudioSizeBytes,
                                'audioMimeType': nextAudioMimeType,
                                'audioCoverUrl': nextAudioCoverUrl,
                                'updatedAt':
                                    DateTime.now().millisecondsSinceEpoch,
                              };
                              if (isReplacingAudio && referredBook != null) {
                                updates.addAll({
                                  'bookId': referredBook!.id,
                                  'bookTitle': referredBook!.title,
                                  'bookAuthorName': referredBook!.authors
                                      .map((author) => author.name.trim())
                                      .where((name) => name.isNotEmpty)
                                      .join(', '),
                                  'bookCover': referredBook!.coverUrl,
                                });
                              }

                              await ref
                                  .read(feedRepositoryProvider)
                                  .updateFeedPost(postId, updates);
                              audioUploadCommitted = true;
                              final oldAudioObjectKey =
                                  widget.post.audioObjectKey;
                              if (oldAudioObjectKey != null &&
                                  oldAudioObjectKey != nextAudioObjectKey) {
                                await ref
                                    .read(audioPostUploadServiceProvider)
                                    .deleteAudioPostObject(oldAudioObjectKey);
                              }
                              _invalidateFeed(postId);
                              if (sheetContext.mounted) {
                                Navigator.of(sheetContext).pop();
                              }
                            } catch (e) {
                              if (mounted) {
                                final innerL10n = AppLocalizations.of(
                                  this.context,
                                )!;
                                ScaffoldMessenger.of(this.context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      innerL10n.couldNotDeletePost(
                                        e.toString(),
                                      ),
                                    ),
                                  ),
                                );
                              }
                            } finally {
                              if (mounted) setState(() => _editing = false);
                            }
                          }
                        : null,
                    icon: _editing
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.save_outlined),
                    label: Text(l10n.save),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    if (!audioUploadCommitted && uploadedAudioObjectKey != null) {
      await ref
          .read(audioPostUploadServiceProvider)
          .deleteAudioPostObject(uploadedAudioObjectKey!);
    }
    textController.dispose();
  }

  void _invalidateFeed(String postId) {
    ref.invalidate(feedPostsProvider);
    ref.invalidate(filteredFeedPostsProvider(FeedFilter.public));
    ref.invalidate(filteredFeedPostsProvider(FeedFilter.following));
    ref.invalidate(filteredFeedPostsProvider(FeedFilter.mine));
    ref.invalidate(userFeedPostsProvider(widget.post.userId));
    ref.invalidate(pagedFeedPostsProvider(FeedFilter.public));
    ref.invalidate(pagedFeedPostsProvider(FeedFilter.following));
    ref.invalidate(pagedFeedPostsProvider(FeedFilter.mine));
    ref.invalidate(pagedUserFeedPostsProvider(widget.post.userId));
    ref.invalidate(liveSinglePostProvider(postId));
  }

  FeedPost _postWithOptimisticLike(FeedPost post, String? userId) {
    final optimisticLiked = _optimisticLiked;
    if (userId == null || optimisticLiked == null) return post;

    final likes = List<String>.from(post.likes);
    final hasLike = likes.contains(userId);
    if (optimisticLiked && !hasLike) {
      likes.add(userId);
    } else if (!optimisticLiked && hasLike) {
      likes.removeWhere((id) => id == userId);
    }
    return post.copyWith(likes: likes);
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final accentColor = _typeColor(post.type, colorScheme);
    final typeLabel = _typeLabel(post.type, l10n);

    // Check if current user liked this post (with optimistic override)
    final currentUser = ref.watch(currentUserProvider).asData?.value;
    final isOwner = currentUser?.id == post.userId;
    final liked =
        _optimisticLiked ??
        (currentUser != null && post.likes.contains(currentUser.id));
    final likesCount =
        _optimisticLikesCount ?? post.likesCount ?? post.likes.length;
    final displayLikesCount = likesCount < 0 ? 0 : likesCount;
    final navigationPost = _postWithOptimisticLike(post, currentUser?.id);
    final commentsCount = post.commentCount ?? post.comments?.length ?? 0;
    final bookIdText = normalizeFeedBookId(post.bookId);
    final hasLinkedBook = bookIdText != null;
    final isPremiumCard =
        post.type.toLowerCase() == 'quote' ||
        (post.type.toLowerCase() == 'post' && hasLinkedBook) ||
        post.type.toLowerCase() == 'review';
    final isSharedReview =
        post.type.toLowerCase() == 'review' &&
        ((post.targetUserId != null &&
                post.targetUserId!.isNotEmpty &&
                post.targetUserId != post.userId) ||
            (post.targetUserDisplayName != null &&
                post.targetUserDisplayName!.trim().isNotEmpty) ||
            (post.targetUsername != null &&
                post.targetUsername!.trim().isNotEmpty &&
                post.targetUsername != post.username));
    final storedBookAuthorName = post.bookAuthorName?.trim() ?? '';
    final storedBookTitle = post.bookTitle?.trim() ?? '';
    final fallbackBookAsync =
        (storedBookAuthorName.isEmpty || storedBookTitle.isEmpty) &&
            hasLinkedBook
        ? ref.watch(bookDetailProvider(bookIdText))
        : null;
    final resolvedBookAuthorName = storedBookAuthorName.isNotEmpty
        ? storedBookAuthorName
        : fallbackBookAsync?.maybeWhen(
                data: (book) {
                  final author = book?.authors
                      .map((author) => author.name.trim())
                      .where((name) => name.isNotEmpty)
                      .join(', ');
                  return author == null || author.isEmpty ? null : author;
                },
                orElse: () => null,
              ) ??
              '';
    final resolvedBookTitle = storedBookTitle.isNotEmpty
        ? storedBookTitle
        : fallbackBookAsync?.maybeWhen(
                data: (book) {
                  final title = book?.title.trim();
                  return title == null || title.isEmpty ? null : title;
                },
                orElse: () => null,
              ) ??
              '';
    final postLinkPreview = firstSupportedWriterMediaInfoInText(post.text);

    final card = GlassSurface(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // â”€â”€â”€ Author row â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).pushNamed(
                        AppRoutes.publicProfile,
                        arguments: PublicProfileArguments(userId: post.userId),
                      );
                    },
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: post.userPhotoURL != null
                              ? CachedNetworkImageProvider(
                                  optimizedImageUrl(
                                    post.userPhotoURL!,
                                    width: 120,
                                    height: 120,
                                    fit: 'cover',
                                  ),
                                )
                              : null,
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.primaryContainer,
                          child: post.userPhotoURL == null
                              ? Text(
                                  post.publicName.isNotEmpty
                                      ? post.publicName[0].toUpperCase()
                                      : '?',
                                  style: TextStyle(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onPrimaryContainer,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                              : null,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                post.publicName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                FormatUtils.relativeTime(post.timestamp),
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Post type badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: accentColor.withValues(alpha: 0.18),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_typeIcon(post.type), size: 12, color: accentColor),
                      const SizedBox(width: 4),
                      Text(
                        typeLabel,
                        style: TextStyle(
                          color: accentColor,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                if (currentUser != null) ...[
                  const SizedBox(width: 4),
                  PopupMenuButton<String>(
                    icon: _deleting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Icon(
                            Icons.more_vert_rounded,
                            size: 18,
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurfaceVariant,
                          ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onSelected: (val) {
                      if (val == 'report') {
                        showDialog(
                          context: context,
                          builder: (context) => ReportDialog(
                            targetId: post.id!,
                            targetType: 'post',
                          ),
                        );
                      } else if (val == 'delete') {
                        _deletePost();
                      } else if (val == 'edit') {
                        _showEditPostSheet();
                      }
                    },
                    itemBuilder: (context) => [
                      if (isOwner)
                        PopupMenuItem(
                          value: 'edit',
                          child: Row(
                            children: [
                              const Icon(Icons.edit_outlined, size: 20),
                              const SizedBox(width: 8),
                              Text(l10n.editPost),
                            ],
                          ),
                        ),
                      if (isOwner)
                        PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(
                                Icons.delete_outline_rounded,
                                size: 20,
                                color: Theme.of(context).colorScheme.error,
                              ),
                              const SizedBox(width: 8),
                              Text(l10n.deletePostTitle),
                            ],
                          ),
                        )
                      else
                        PopupMenuItem(
                          value: 'report',
                          child: Row(
                            children: [
                              const Icon(
                                Icons.report_problem_outlined,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(l10n.reportPost),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),

            // â”€â”€â”€ Book reference â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
            if (!isPremiumCard &&
                (post.bookTitle?.trim().isNotEmpty == true ||
                    hasLinkedBook)) ...[
              const SizedBox(height: 10),
              InkWell(
                onTap: () {
                  if (bookIdText != null) {
                    Navigator.of(context).pushNamed(
                      AppRoutes.bookDetail,
                      arguments: BookDetailArguments(bookId: bookIdText),
                    );
                  }
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.primaryContainer.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      if (post.bookCover != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: CachedNetworkImage(
                            imageUrl: optimizedImageUrl(
                              post.bookCover!,
                              width: 72,
                              height: 104,
                              fit: 'cover',
                            ),
                            width: 36,
                            height: 52,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              width: 36,
                              height: 52,
                              color: colorScheme.surfaceContainerHighest,
                            ),
                            errorWidget: (_, _, _) => const SizedBox(),
                          ),
                        ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (resolvedBookTitle.isNotEmpty)
                              Text(
                                resolvedBookTitle,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            if (resolvedBookAuthorName.isNotEmpty &&
                                resolvedBookTitle.isNotEmpty)
                              const SizedBox(height: 2),
                            if (resolvedBookAuthorName.isNotEmpty)
                              Text(
                                resolvedBookAuthorName,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            const SizedBox(height: 10),

            // â”€â”€â”€ Question prompt (if present) â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
            if (post.question != null && post.question!.isNotEmpty) ...[
              GlassSurface(
                margin: const EdgeInsets.only(bottom: 8),
                borderRadius: BorderRadius.circular(14),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 3,
                        height: 36,
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color: colorScheme.primary,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              post.question!,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            GestureDetector(
                              onTap: () {
                                final bId = bookIdText ?? '';
                                final leafId = post.questionLeafId ?? '';
                                Navigator.of(context).pushNamed(
                                  AppRoutes.questionAnswers,
                                  arguments: QuestionLeafAnswersQuery(
                                    bookId: bId,
                                    leafId: leafId,
                                    question: post.question!,
                                  ),
                                );
                              },
                              child: Text(
                                l10n.viewAllAnswers,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.secondary,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (currentUser != null &&
                          widget.onReplyToQuestion != null) ...[
                        const SizedBox(width: 8),
                        GlassSurface(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () => widget.onReplyToQuestion!(post),
                          semanticButton: true,
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              Icons.reply_rounded,
                              size: 18,
                              color: colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],

            // â”€â”€â”€ Post text â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
            if (post.type.toLowerCase() == 'quote') ...[
              if (post.text.isNotEmpty &&
                  post.text.trim() != (post.quote ?? '').trim()) ...[
                _PostTextWithLinkPreview(
                  text: post.text,
                  previewInfo: postLinkPreview,
                ),
                const SizedBox(height: 10),
              ],
              GradientQuoteCard(
                quote: post.quote ?? post.text,
                bookTitle: resolvedBookTitle,
                bookCover: post.bookCover,
                bookAuthorName: resolvedBookAuthorName,
                chapterTitle: post.chapterTitle,
                onBookTap: () {
                  if (bookIdText != null) {
                    Navigator.of(context).pushNamed(
                      AppRoutes.bookDetail,
                      arguments: BookDetailArguments(bookId: bookIdText),
                    );
                  }
                },
              ),
            ] else if (post.type.toLowerCase() == 'post' &&
                hasLinkedBook &&
                post.audioUrl == null) ...[
              if (post.text.isNotEmpty) ...[
                _PostTextWithLinkPreview(
                  text: post.text,
                  previewInfo: postLinkPreview,
                ),
                const SizedBox(height: 10),
              ],
              GradientBookCard(
                bookTitle: resolvedBookTitle,
                bookCover: post.bookCover,
                bookAuthorName: resolvedBookAuthorName,
                chapterTitle: post.chapterTitle,
                onBookTap: () {
                  Navigator.of(context).pushNamed(
                    AppRoutes.bookDetail,
                    arguments: BookDetailArguments(bookId: bookIdText),
                  );
                },
              ),
            ] else if (post.type.toLowerCase() == 'review') ...[
              if (isSharedReview) ...[
                if (post.text.trim().isNotEmpty &&
                    post.text.trim() != (post.quote ?? '').trim()) ...[
                  _PostTextWithLinkPreview(
                    text: post.text,
                    previewInfo: postLinkPreview,
                  ),
                  const SizedBox(height: 10),
                ],
                SharedReviewCard(
                  post: post,
                  bookTitle: resolvedBookTitle,
                  bookAuthorName: resolvedBookAuthorName,
                  bookCover: post.bookCover,
                  onBookTap: () {
                    if (bookIdText != null) {
                      Navigator.of(context).pushNamed(
                        AppRoutes.bookDetail,
                        arguments: BookDetailArguments(bookId: bookIdText),
                      );
                    }
                  },
                  onReviewerTap:
                      post.targetUserId != null && post.targetUserId!.isNotEmpty
                          ? () {
                              Navigator.of(context).pushNamed(
                                AppRoutes.publicProfile,
                                arguments: PublicProfileArguments(
                                  userId: post.targetUserId!,
                                ),
                              );
                            }
                          : null,
                ),
              ] else ...[
                if (post.rating != null) ...[
                  Row(
                    children: List.generate(5, (index) {
                      return Icon(
                        index < post.rating!
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        color: Colors.amber,
                        size: 20,
                      );
                    }),
                  ),
                  const SizedBox(height: 8),
                ],
                if (post.text.isNotEmpty) ...[
                  _PostTextWithLinkPreview(
                    text: post.text,
                    previewInfo: postLinkPreview,
                  ),
                  const SizedBox(height: 10),
                ],
                if (post.rating != null)
                  GradientReviewCard(
                    rating: post.rating!,
                    bookTitle: resolvedBookTitle,
                    bookCover: post.bookCover,
                    bookAuthorName: resolvedBookAuthorName,
                    onBookTap: () {
                      if (bookIdText != null) {
                        Navigator.of(context).pushNamed(
                          AppRoutes.bookDetail,
                          arguments: BookDetailArguments(bookId: bookIdText),
                        );
                      }
                    },
                  ),
              ],
            ] else ...[
              _PostTextWithLinkPreview(
                text: post.text,
                previewInfo: postLinkPreview,
              ),
            ],

            if (post.audioUrl != null) ...[
              AudioPostPlayer(post: post, autoPlay: widget.autoPlayAudio),
              const SizedBox(height: 10),
            ],

            const SizedBox(height: 10),

            // â”€â”€â”€ Post image â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
            if (post.imageUrl != null) ...[
              GestureDetector(
                onTap: () {
                  final optimizedUrl = optimizedImageUrl(
                    post.imageUrl!,
                    width: 1000,
                    quality: 90,
                    fit: 'cover',
                  );
                  _showZoomableImage(context, optimizedUrl);
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: optimizedImageUrl(
                      post.imageUrl!,
                      width: 1000,
                      quality: 90,
                      fit: 'cover',
                    ),
                    placeholder: (context, url) => Container(
                      height: 200,
                      color: colorScheme.surfaceContainerHighest,
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (context, url, error) => const SizedBox(),
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],

            // â”€â”€â”€ Actions â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
            Row(
              children: [
                // Like
                _ActionButton(
                  icon: liked
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  iconColor: liked ? Colors.red : null,
                  label: displayLikesCount > 0
                      ? displayLikesCount.toString()
                      : '',
                  semanticLabel: liked ? l10n.unlikePost : l10n.likePost,
                  onTap: _toggleLike,
                ),
                const SizedBox(width: 8),
                // Comment
                _ActionButton(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: commentsCount.toString(),
                  semanticLabel: l10n.showComments,
                  onTap: () => _showComments(context),
                ),
                const Spacer(),
                // Share
                IconButton(
                  icon: const Icon(Icons.share_outlined, size: 18),
                  tooltip: l10n.sharePost,
                  color: colorScheme.onSurfaceVariant,
                  onPressed: () async {
                    if (post.id != null) {
                      await AppHaptics.selection();
                      Share.share(
                        l10n.checkOutPostOnWreadom(
                          AppLinkHelper.post(post.id!),
                        ),
                        subject: l10n.wreadomPost,
                      );
                    }
                  },
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (!widget.openOnTap || post.id == null) return card;
    return InkWell(
      onTap: () => Navigator.of(context).pushNamed(
        AppRoutes.postDetail,
        arguments: PostDetailArguments(postId: post.id!, post: navigationPost),
      ),
      child: card,
    );
  }

  void _showComments(BuildContext context) {
    showFeedPostCommentsSheet(context, widget.post);
  }
}

Future<void> showFeedPostCommentsSheet(
  BuildContext context,
  FeedPost post, {
  bool darkReel = false,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    backgroundColor: darkReel ? const Color(0xFF101010) : null,
    builder: (_) => _CommentsSheet(post: post, darkReel: darkReel),
  );
}

// â”€â”€â”€ Action button â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
class _PostTextWithLinkPreview extends StatelessWidget {
  const _PostTextWithLinkPreview({
    required this.text,
    required this.previewInfo,
  });

  final String text;
  final WriterMediaInfo? previewInfo;

  @override
  Widget build(BuildContext context) {
    final preview = previewInfo;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(text, style: const TextStyle(fontSize: 14, height: 1.45)),
        if (preview != null) ...[
          const SizedBox(height: 8),
          FeedMediaPlayableCard(url: preview.originalUrl),
        ],
      ],
    );
  }
}

// --- Action button ------------------------------------------------------------
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final String label;
  final VoidCallback onTap;
  final String semanticLabel;

  const _ActionButton({
    required this.icon,
    this.iconColor,
    required this.label,
    required this.onTap,
    required this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: semanticLabel,
      value: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              Icon(
                icon,
                size: 18,
                color: iconColor ?? colorScheme.onSurfaceVariant,
              ),
              if (label.isNotEmpty) ...[
                const SizedBox(width: 4),
                Text(
                  label,
                  style: TextStyle(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// â”€â”€â”€ Comments sheet â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
class _CommentsSheet extends ConsumerStatefulWidget {
  final FeedPost post;
  final bool darkReel;
  const _CommentsSheet({required this.post, this.darkReel = false});

  @override
  ConsumerState<_CommentsSheet> createState() => _CommentsSheetState();
}

class _CommentsSheetState extends ConsumerState<_CommentsSheet>
    with RestorationMixin {
  final _ctrl = RestorableTextEditingController();
  final _commentFocusNode = FocusNode();
  bool _submitting = false;
  Comment? _replyingTo;

  @override
  String? get restorationId => 'feed_comments_${widget.post.id ?? 'unknown'}';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(_ctrl, 'comment_text');
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _commentFocusNode.dispose();
    super.dispose();
  }

  Future<void> _submitComment() async {
    if (_submitting) return;
    final text = _ctrl.value.text.trim();
    final postId = widget.post.id;
    if (text.isEmpty || postId == null) return;

    final user = ref.read(currentUserProvider).asData?.value;
    if (user == null) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.signInToContinueAction)));
      return;
    }

    final replyingTo = _replyingTo;
    if (replyingTo != null && replyingTo.id == null) return;
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final reply = replyingTo == null
        ? null
        : CommentReply(
            userId: user.id,
            username: user.username,
            displayName: user.displayName,
            penName: user.penName,
            userPhotoURL: user.photoURL,
            text: text,
            timestamp: timestamp,
          );
    final comment = replyingTo != null
        ? null
        : Comment(
            userId: user.id,
            username: user.username,
            displayName: user.displayName,
            penName: user.penName,
            userPhotoURL: user.photoURL,
            text: text,
            timestamp: timestamp,
            feedPostId: postId,
          );

    _ctrl.value.clear();
    setState(() {
      _submitting = true;
      _replyingTo = null;
    });
    final localComments = ref.read(failedCommentsProvider.notifier);
    final localId = localComments.addPendingComment(
      targetId: postId,
      target: FailedCommentTarget.feedPost,
      parentCommentId: replyingTo?.id,
      comment: comment,
      reply: reply,
    );

    try {
      if (reply != null) {
        await runOptimisticMutation(
          ref
              .read(feedRepositoryProvider)
              .addCommentReply(postId, replyingTo!.id!, reply),
        );
      } else {
        await runOptimisticMutation(
          ref.read(feedRepositoryProvider).addComment(postId, {
            'userId': user.id,
            'username': user.username,
            'displayName': user.displayName,
            'penName': user.penName,
            'userPhotoURL': user.photoURL,
            'text': text,
          }),
        );
      }
      localComments.removeFailedComment(localId);
      AnalyticsService.logCommentCreate(targetType: 'feed_post');

      ref.invalidate(liveFeedPostCommentsProvider(postId));
      ref.invalidate(liveSinglePostProvider(postId));
      ref.invalidate(feedPostsProvider);
      ref.invalidate(filteredFeedPostsProvider(FeedFilter.following));
      ref.invalidate(filteredFeedPostsProvider(FeedFilter.public));
      ref.invalidate(filteredFeedPostsProvider(FeedFilter.mine));
      ref.invalidate(pagedFeedPostsProvider(FeedFilter.following));
      ref.invalidate(pagedFeedPostsProvider(FeedFilter.public));
      ref.invalidate(pagedFeedPostsProvider(FeedFilter.mine));
      ref.invalidate(pagedUserFeedPostsProvider(widget.post.userId));
      await AppHaptics.light();
    } catch (error) {
      localComments.markFailed(localId, error.toString());
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.errorSubmittingComment(error.toString())),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final commentsAsync = ref.watch(
      liveFeedPostCommentsProvider(widget.post.id!),
    );
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final foreground = widget.darkReel ? Colors.white : null;
    final secondary = widget.darkReel ? Colors.white70 : null;
    final inputFill = widget.darkReel
        ? const Color(0xFF252525)
        : Theme.of(context).colorScheme.surfaceContainerHighest;

    return DefaultTextStyle.merge(
      style: TextStyle(color: foreground),
      child: IconTheme.merge(
        data: IconThemeData(color: foreground),
        child: Padding(
          padding: EdgeInsets.fromLTRB(0, 12, 0, bottomInset),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        commentsAsync.when(
                          data: (comments) =>
                              l10n.commentsCount(comments.length),
                          loading: () => l10n.commentsLoading,
                          error: (_, _) => l10n.comments,
                        ),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      tooltip: l10n.close,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Flexible(
                child: commentsAsync.when(
                  data: (comments) {
                    final failedItems = ref
                        .watch(failedCommentsProvider)
                        .where(
                          (item) =>
                              item.target == FailedCommentTarget.feedPost &&
                              item.targetId == widget.post.id! &&
                              item.parentCommentId == null &&
                              item.comment != null,
                        )
                        .toList();

                    if (comments.isEmpty && failedItems.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        child: Center(
                          child: Text(
                            l10n.noCommentsYet,
                            style: TextStyle(
                              color:
                                  secondary ??
                                  Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      );
                    }

                    final int failedCount = failedItems.length;
                    final int totalCount = comments.length + failedCount;
                    return ListView.builder(
                      itemCount: totalCount,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemBuilder: (context, i) {
                        if (i < failedCount) {
                          final failedItem = failedItems[i];
                          return CommentTile(
                            key: ValueKey(
                              'failed-feed-comment-${failedItem.localId}',
                            ),
                            comment: failedItem.comment!,
                            textColor: foreground,
                            metadataColor: secondary,
                            actionColor: secondary,
                            isFailed: !failedItem.isPending,
                            onReply: () {},
                            onRetry: () async {
                              try {
                                await ref
                                    .read(failedCommentsProvider.notifier)
                                    .retryComment(failedItem.localId);
                              } catch (e) {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        l10n.retryFailed(e.toString()),
                                      ),
                                    ),
                                  );
                                }
                              }
                            },
                            onDeleteLocal: () => ref
                                .read(failedCommentsProvider.notifier)
                                .removeFailedComment(failedItem.localId),
                          );
                        }
                        final c = comments[(i - failedCount).toInt()];
                        return CommentTile(
                          key: ValueKey('feed-comment-${c.id ?? c.timestamp}'),
                          comment: c,
                          textColor: foreground,
                          metadataColor: secondary,
                          actionColor: secondary,
                          onReply: () {
                            setState(() => _replyingTo = c);
                          },
                        );
                      },
                    );
                  },
                  loading: () => const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (e, _) => Padding(
                    padding: const EdgeInsets.all(32),
                    child: Center(
                      child: Text(l10n.errorLoadingComments(e.toString())),
                    ),
                  ),
                ),
              ),
              if (_replyingTo != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.replyingTo(
                            _replyingTo!.publicName,
                          ),
                          style: TextStyle(
                            fontSize: 12,
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      IconButton(tooltip: AppLocalizations.of(context)!.close,
                        icon: const Icon(Icons.close, size: 16),
                        onPressed: () => setState(() => _replyingTo = null),
                      ),
                    ],
                  ),
                ),
              const Divider(height: 1),
              // Comment input
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: HindiInputWrapper(
                        controller: _ctrl.value,
                        focusNode: _commentFocusNode,
                        centerVertically: true,
                        rightOffset: 12.0,
                        child: TextField(
                          controller: _ctrl.value,
                          focusNode: _commentFocusNode,
                          decoration: InputDecoration(
                            hintText: _replyingTo != null
                                ? l10n.addAReply
                                : l10n.addAComment,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: inputFill,
                            hintStyle: TextStyle(color: secondary),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                          ),
                          style: TextStyle(color: foreground),
                          cursorColor: widget.darkReel ? Colors.white : null,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(tooltip: AppLocalizations.of(context)!.send,
                      icon: const Icon(Icons.send_rounded),
                      onPressed: _submitComment,
                      color: widget.darkReel
                          ? Colors.white
                          : Theme.of(context).colorScheme.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _showZoomableImage(BuildContext context, String url) {
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(tooltip: AppLocalizations.of(context)!.back,
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: Center(
          child: InteractiveViewer(
            minScale: 0.8,
            maxScale: 4.0,
            child: CachedNetworkImage(
              imageUrl: url,
              fit: BoxFit.contain,
              placeholder: (context, url) =>
                  const Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => const Icon(
                Icons.broken_image_outlined,
                color: Colors.white,
                size: 40,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
