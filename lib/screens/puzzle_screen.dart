import 'dart:math';
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_theme.dart';
import '../utils/audio_manager.dart';
import '../utils/puzzle_data.dart';
import '../widgets/animated_widgets.dart';
import 'celebration_screen.dart';

class PuzzleScreen extends StatefulWidget {
  final int puzzleIndex;

  const PuzzleScreen({super.key, required this.puzzleIndex});

  @override
  State<PuzzleScreen> createState() => _PuzzleScreenState();
}

class _PuzzleScreenState extends State<PuzzleScreen>
    with TickerProviderStateMixin {
  late PuzzleItem _puzzle;
  late List<int> _shuffledOrder; // Shuffled piece indices
  late List<int?> _boardState; // Which piece is placed in each slot (null = empty)
  late List<int> _trayPieces; // Pieces still in the tray
  int _correctCount = 0;
  bool _isComplete = false;

  late AnimationController _hintController;
  late Animation<double> _hintAnimation;
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;
  int _shakingSlot = -1;

  @override
  void initState() {
    super.initState();
    _puzzle = PuzzleData.puzzles[widget.puzzleIndex];
    _initPuzzle();

    _hintController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _hintAnimation = Tween<double>(begin: 0.3, end: 0.8).animate(
      CurvedAnimation(parent: _hintController, curve: Curves.easeInOut),
    );

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _shakeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
    );
  }

  void _initPuzzle() {
    // Generate shuffled order ensuring it's not already solved
    _shuffledOrder = [0, 1, 2, 3];
    do {
      _shuffledOrder.shuffle(Random());
    } while (_isSolved(_shuffledOrder));

    _boardState = [null, null, null, null];
    _trayPieces = List.from(_shuffledOrder);
    _correctCount = 0;
    _isComplete = false;
  }

  bool _isSolved(List<int?> order) {
    for (int i = 0; i < order.length; i++) {
      if (order[i] != i) return false;
    }
    return true;
  }

  void _onPiecePlaced(int pieceIndex, int slotIndex) {
    if (_isComplete) return;
    if (_boardState[slotIndex] != null) return; // Slot already occupied

    setState(() {
      _trayPieces.remove(pieceIndex);
      _boardState[slotIndex] = pieceIndex;

      if (pieceIndex == slotIndex) {
        // Correct placement!
        _correctCount++;
        AudioManager.playCorrect();

        if (_correctCount == 4) {
          _isComplete = true;
          AudioManager.playWin();
          Future.delayed(const Duration(milliseconds: 800), () {
            if (mounted) {
              Navigator.of(context).pushReplacement(
                PageRouteBuilder(
                  transitionDuration: const Duration(milliseconds: 600),
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      CelebrationScreen(puzzle: _puzzle),
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) {
                    return FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(
                        scale: Tween<double>(begin: 0.5, end: 1.0).animate(
                          CurvedAnimation(
                              parent: animation, curve: Curves.easeOutBack),
                        ),
                        child: child,
                      ),
                    );
                  },
                ),
              );
            }
          });
        }
      } else {
        // Wrong placement - shake and return to tray
        _shakingSlot = slotIndex;
        AudioManager.playWrong();
        _shakeController.forward(from: 0).then((_) {
          if (mounted) {
            setState(() {
              _boardState[slotIndex] = null;
              _trayPieces.add(pieceIndex);
              _shakingSlot = -1;
            });
          }
        });
      }
    });
  }



  @override
  void dispose() {
    _hintController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_puzzle.bgColor, _puzzle.bgColor.withValues(alpha: 0.5)],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Calculate puzzle board size based on available space
              final totalHeight = constraints.maxHeight;
              final headerHeight = 80.0; // header + progress bar + spacing
              final labelHeight = 50.0; // label + spacing
              final trayMinHeight = 120.0; // minimum space for piece tray
              final paddings = 60.0; // various SizedBox spacings

              final availableForBoard = totalHeight - headerHeight - labelHeight - trayMinHeight - paddings;
              final maxWidth = constraints.maxWidth - 48;
              final puzzleSize = [availableForBoard, maxWidth, 360.0].reduce((a, b) => a < b ? a : b);
              final pieceSize = (puzzleSize - 8) / 2;

              return Column(
                children: [
                  const SizedBox(height: 8),
                  _buildHeader(),
                  const SizedBox(height: 4),
                  _buildProgressBar(),
                  const SizedBox(height: 8),
                  // Puzzle board
                  _buildPuzzleBoard(puzzleSize, pieceSize),
                  const SizedBox(height: 8),
                  // Label
                  Text(
                    '⬆️ Taruh potongan di atas!',
                    style: AppTheme.bodyLarge.copyWith(
                      color: AppColors.textDark.withValues(alpha: 0.5),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Tray with pieces to drag
                  Expanded(child: _buildPieceTray(pieceSize)),
                  const SizedBox(height: 8),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          BouncingWidget(
            onTap: () {
              AudioManager.playTap();
              Navigator.pop(context);
            },
            child: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadow.withValues(alpha: 0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(Icons.arrow_back_rounded,
                  color: AppColors.primary, size: 26),
            ),
          ),
          const Spacer(),
          Text(
            '${_puzzle.emoji} ${_puzzle.name}',
            style: AppTheme.titleSmall.copyWith(fontSize: 26),
          ),
          const Spacer(),
          // Reset button
          BouncingWidget(
            onTap: () {
              AudioManager.playTap();
              setState(() => _initPuzzle());
            },
            child: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadow.withValues(alpha: 0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(Icons.refresh_rounded,
                  color: AppColors.secondary, size: 26),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(4, (i) {
              final isCorrect = i < _correctCount;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                child: Icon(
                  isCorrect ? Icons.star_rounded : Icons.star_border_rounded,
                  color: isCorrect ? AppColors.accent : AppColors.textDark.withValues(alpha: 0.2),
                  size: 32,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildPuzzleBoard(double boardSize, double pieceSize) {
    return Center(
      child: Container(
        width: boardSize,
        height: boardSize,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _puzzle.color.withValues(alpha: 0.4), width: 3),
          boxShadow: [
            BoxShadow(
              color: _puzzle.color.withValues(alpha: 0.2),
              blurRadius: 20,
              spreadRadius: 3,
            ),
          ],
        ),
        padding: const EdgeInsets.all(4),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 4,
            mainAxisSpacing: 4,
          ),
          itemCount: 4,
          itemBuilder: (context, index) {
            return _buildSlot(index, pieceSize);
          },
        ),
      ),
    );
  }

  Widget _buildSlot(int slotIndex, double size) {
    final placedPiece = _boardState[slotIndex];
    final isCorrect = placedPiece != null && placedPiece == slotIndex;
    final isShaking = _shakingSlot == slotIndex;

    return DragTarget<int>(
      onWillAcceptWithDetails: (details) => _boardState[slotIndex] == null,
      onAcceptWithDetails: (details) => _onPiecePlaced(details.data, slotIndex),
      builder: (context, candidateData, rejectedData) {
        final isHovered = candidateData.isNotEmpty;

        Widget slotWidget = AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: isCorrect
                ? _puzzle.color.withValues(alpha: 0.3)
                : isHovered
                    ? _puzzle.color.withValues(alpha: 0.15)
                    : Colors.grey.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isCorrect
                  ? AppColors.success
                  : isHovered
                      ? _puzzle.color
                      : Colors.grey.withValues(alpha: 0.2),
              width: isCorrect ? 3 : 2,
              strokeAlign: BorderSide.strokeAlignInside,
            ),
          ),
          child: placedPiece != null
              ? _buildPieceImage(placedPiece, isCorrect: isCorrect)
              : AnimatedBuilder(
                  animation: _hintAnimation,
                  builder: (context, child) {
                    return Center(
                      child: Icon(
                        Icons.add_rounded,
                        size: 40,
                        color: Colors.grey.withValues(alpha: _hintAnimation.value * 0.5),
                      ),
                    );
                  },
                ),
        );

        if (isShaking) {
          return AnimatedBuilder(
            animation: _shakeAnimation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(
                  sin(_shakeAnimation.value * pi * 4) * 8,
                  0,
                ),
                child: child,
              );
            },
            child: slotWidget,
          );
        }

        if (isCorrect) {
          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 1.15, end: 1.0),
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutBack,
            builder: (context, scale, child) {
              return Transform.scale(scale: scale, child: child);
            },
            child: slotWidget,
          );
        }

        return slotWidget;
      },
    );
  }

  Widget _buildPieceTray(double pieceSize) {
    if (_trayPieces.isEmpty) {
      return const SizedBox.shrink();
    }

    final trayPieceSize = pieceSize * 0.75;

    return Center(
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        alignment: WrapAlignment.center,
        children: _trayPieces.map((pieceIndex) {
          return Draggable<int>(
            data: pieceIndex,
            feedback: Material(
              color: Colors.transparent,
              child: SizedBox(
                width: trayPieceSize,
                height: trayPieceSize,
                child: _buildPieceContent(pieceIndex, isDragging: true),
              ),
            ),
            childWhenDragging: SizedBox(
              width: trayPieceSize,
              height: trayPieceSize,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey.withValues(alpha: 0.2),
                    width: 2,
                    strokeAlign: BorderSide.strokeAlignInside,
                  ),
                ),
              ),
            ),
            child: SizedBox(
              width: trayPieceSize,
              height: trayPieceSize,
              child: _buildPieceContent(pieceIndex),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPieceContent(int pieceIndex, {bool isDragging = false}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _puzzle.color.withValues(alpha: 0.6),
          width: 2,
        ),
        boxShadow: isDragging
            ? [
                BoxShadow(
                  color: _puzzle.color.withValues(alpha: 0.4),
                  blurRadius: 16,
                  spreadRadius: 2,
                ),
              ]
            : [
                BoxShadow(
                  color: AppColors.shadow.withValues(alpha: 0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: _buildPieceImage(pieceIndex),
      ),
    );
  }

  Widget _buildPieceImage(int pieceIndex, {bool isCorrect = false}) {
    // Show a cropped portion of the image for this piece
    // Piece 0 = top-left, 1 = top-right, 2 = bottom-left, 3 = bottom-right
    final row = pieceIndex ~/ 2;
    final col = pieceIndex % 2;

    return Stack(
      fit: StackFit.expand,
      children: [
        ClipRect(
          child: OverflowBox(
            maxWidth: double.infinity,
            maxHeight: double.infinity,
            alignment: Alignment(
              col == 0 ? -1.0 : 1.0,
              row == 0 ? -1.0 : 1.0,
            ),
            child: SizedBox(
              width: 400,
              height: 400,
              child: Image.asset(
                _puzzle.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback: show emoji quarter with colored background
                  return Container(
                    color: _puzzle.color.withValues(alpha: 0.2 + (pieceIndex * 0.15)),
                    child: Center(
                      child: Text(
                        _puzzle.emoji,
                        style: TextStyle(fontSize: 60),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        // Piece number indicator
        Positioned(
          top: 4,
          left: 4,
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: isCorrect
                  ? AppColors.success
                  : _puzzle.color.withValues(alpha: 0.8),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '${pieceIndex + 1}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ),
        if (isCorrect)
          Positioned(
            bottom: 4,
            right: 4,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: AppColors.success,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 18),
            ),
          ),
      ],
    );
  }
}
