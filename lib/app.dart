import 'dart:math';

import 'package:flutter/material.dart';
import 'package:hw_43/app_config.dart';

class MyApp extends StatelessWidget {
  final AppConfig config;

  const MyApp({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: config.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: CardGameScreen(config: config),
    );
  }
}

class CardGameScreen extends StatefulWidget {
  final AppConfig config;

  const CardGameScreen({super.key, required this.config});

  @override
  State<CardGameScreen> createState() => _CardGameScreenState();
}

class _CardGameScreenState extends State<CardGameScreen> {
  static const int _roundsToWin = 5;

  final Deck _deck = Deck();
  PlayingCard? _playerCard;
  PlayingCard? _cpuCard;
  int _playerScore = 0;
  int _cpuScore = 0;
  String _status = 'Нажмите "Раздать карты", чтобы начать';
  bool _isMatchFinished = false;

  @override
  void initState() {
    super.initState();
    _deck.reset();
  }

  void _dealRound() {
    if (_isMatchFinished) {
      return;
    }

    if (_deck.remaining < 2) {
      _deck.reset();
    }

    final PlayingCard player = _deck.draw();
    final PlayingCard cpu = _deck.draw();

    String roundResult;
    if (player.power > cpu.power) {
      _playerScore++;
      roundResult = 'Раунд за вами';
    } else if (player.power < cpu.power) {
      _cpuScore++;
      roundResult = 'Раунд за соперником';
    } else {
      roundResult = 'Ничья в раунде';
    }

    if (_playerScore >= _roundsToWin || _cpuScore >= _roundsToWin) {
      _isMatchFinished = true;
      if (_playerScore > _cpuScore) {
        _status = 'Победа! Итоговый счет: $_playerScore : $_cpuScore';
      } else {
        _status = 'Поражение. Итоговый счет: $_playerScore : $_cpuScore';
      }
    } else {
      _status = '$roundResult. Текущий счет: $_playerScore : $_cpuScore';
    }

    setState(() {
      _playerCard = player;
      _cpuCard = cpu;
    });
  }

  void _resetGame() {
    _deck.reset();
    setState(() {
      _playerCard = null;
      _cpuCard = null;
      _playerScore = 0;
      _cpuScore = 0;
      _isMatchFinished = false;
      _status = 'Новая партия. Раздайте карты!';
    });
  }

  @override
  Widget build(BuildContext context) {
    final String envLabel = widget.config.isDev ? 'DEV' : 'PROD';

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.config.appTitle} [$envLabel]'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text(
                'Карточная игра: старшая карта',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: _CardView(
                        title: 'Вы',
                        card: _playerCard,
                        score: _playerScore,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _CardView(
                        title: 'Соперник',
                        card: _cpuCard,
                        score: _cpuScore,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _status,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _isMatchFinished ? null : _dealRound,
                icon: const Icon(Icons.style),
                label: const Text('Раздать карты'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _resetGame,
                icon: const Icon(Icons.replay),
                label: const Text('Новая партия'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardView extends StatelessWidget {
  final String title;
  final PlayingCard? card;
  final int score;

  const _CardView({
    required this.title,
    required this.card,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              'Очки: $score',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 18),
            Text(
              card?.label ?? '---',
              style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(card?.suitSymbol ?? ''),
          ],
        ),
      ),
    );
  }
}

class Deck {
  final List<PlayingCard> _cards = <PlayingCard>[];
  final Random _random = Random();

  int get remaining => _cards.length;

  void reset() {
    _cards
      ..clear()
      ..addAll(_createDeck());
    _cards.shuffle(_random);
  }

  PlayingCard draw() {
    if (_cards.isEmpty) {
      reset();
    }
    return _cards.removeLast();
  }

  List<PlayingCard> _createDeck() {
    const List<CardSuit> suits = <CardSuit>[
      CardSuit.hearts,
      CardSuit.diamonds,
      CardSuit.clubs,
      CardSuit.spades,
    ];

    const List<CardRank> ranks = <CardRank>[
      CardRank.two,
      CardRank.three,
      CardRank.four,
      CardRank.five,
      CardRank.six,
      CardRank.seven,
      CardRank.eight,
      CardRank.nine,
      CardRank.ten,
      CardRank.jack,
      CardRank.queen,
      CardRank.king,
      CardRank.ace,
    ];

    return <PlayingCard>[
      for (final CardSuit suit in suits)
        for (final CardRank rank in ranks) PlayingCard(rank: rank, suit: suit),
    ];
  }
}

class PlayingCard {
  final CardRank rank;
  final CardSuit suit;

  const PlayingCard({required this.rank, required this.suit});

  int get power => rank.power;

  String get label => rank.shortName;

  String get suitSymbol => suit.symbol;
}

enum CardRank {
  two('2', 2),
  three('3', 3),
  four('4', 4),
  five('5', 5),
  six('6', 6),
  seven('7', 7),
  eight('8', 8),
  nine('9', 9),
  ten('10', 10),
  jack('J', 11),
  queen('Q', 12),
  king('K', 13),
  ace('A', 14);

  final String shortName;
  final int power;

  const CardRank(this.shortName, this.power);
}

enum CardSuit {
  hearts('H'),
  diamonds('D'),
  clubs('C'),
  spades('S');

  final String symbol;

  const CardSuit(this.symbol);
}
