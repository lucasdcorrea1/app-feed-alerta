import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TradeSignal {
  final String pair, signal, note, event;
  final int confidence;
  final DateTime startTime;
  final Duration duration;

  TradeSignal({
    required this.pair,
    required this.signal,
    required this.note,
    required this.event,
    required this.confidence,
    required this.startTime,
    required this.duration,
  });

  Duration get timeUntilStart {
    final diff = startTime.difference(DateTime.now());
    return diff.isNegative ? Duration.zero : diff;
  }

  Duration get timeUntilEnd {
    final end = startTime.add(duration);
    final diff = end.difference(DateTime.now());
    return diff.isNegative ? Duration.zero : diff;
  }

  bool get hasStarted => DateTime.now().isAfter(startTime);
  bool get isFinished => DateTime.now().isAfter(startTime.add(duration));

  double get progress {
    final total = duration.inSeconds;
    if (!hasStarted) {
      final remaining = timeUntilStart.inSeconds;
      return (1 - remaining / total).clamp(0.0, 1.0);
    } else {
      final elapsed = duration.inSeconds - timeUntilEnd.inSeconds;
      return (elapsed / total).clamp(0.0, 1.0);
    }
  }
}

class TradeSignalsScreen extends StatefulWidget {
  const TradeSignalsScreen({Key? key}) : super(key: key);
  @override
  _TradeSignalsScreenState createState() => _TradeSignalsScreenState();
}

class _TradeSignalsScreenState extends State<TradeSignalsScreen> {
  final List<TradeSignal> _signals = [];
  String _filter = 'ALL', _search = '';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _load();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

 void _load() {
  final now = DateTime.now();
  _signals
    ..clear()
    ..addAll([
      // segundos
      TradeSignal(pair: 'AAA/BBB', signal: 'BUY',  note: 'Explosão rápida',        event: 'Explosão',       confidence: 50, startTime: now.add(Duration(seconds:5)),   duration: Duration(seconds:10)),
      TradeSignal(pair: 'CCC/DDD', signal: 'SELL', note: 'Reversão instantânea',   event: 'Reversão',        confidence: 60, startTime: now.add(Duration(seconds:10)),  duration: Duration(seconds:15)),
      TradeSignal(pair: 'EEE/FFF', signal: 'BUY',  note: 'Spike de volume',        event: 'Volume',          confidence: 70, startTime: now.add(Duration(seconds:15)),  duration: Duration(seconds:20)),
      TradeSignal(pair: 'GGG/HHH', signal: 'SELL', note: 'Teste de volatilidade',   event: 'Volatilidade',    confidence: 55, startTime: now.add(Duration(seconds:20)),  duration: Duration(seconds:25)),
      // 1–59 minutos
      TradeSignal(pair: 'III/JKL', signal: 'BUY',  note: 'Suporte em 1m',           event: 'Suporte',         confidence: 65, startTime: now.add(Duration(minutes:1)),   duration: Duration(minutes:2)),
      TradeSignal(pair: 'MMM/NNN', signal: 'SELL', note: 'Resistência em 3m',       event: 'Resistência',     confidence: 45, startTime: now.add(Duration(minutes:3)),   duration: Duration(minutes:3)),
      TradeSignal(pair: 'OOO/PPP', signal: 'BUY',  note: 'Pullback em 5m',         event: 'Pullback',        confidence: 75, startTime: now.add(Duration(minutes:5)),   duration: Duration(minutes:5)),
      TradeSignal(pair: 'QQQ/RRR', signal: 'SELL', note: 'Padrão de reversão 10m',  event: 'Reversão',        confidence: 35, startTime: now.add(Duration(minutes:10)),  duration: Duration(minutes:10)),
      TradeSignal(pair: 'SSS/TTT', signal: 'BUY',  note: 'Tendência em 15m',       event: 'Tendência',       confidence: 85, startTime: now.add(Duration(minutes:15)),  duration: Duration(minutes:15)),
      TradeSignal(pair: 'UUU/VVV', signal: 'SELL', note: 'Canal lateral 20m',       event: 'Canal',           confidence: 40, startTime: now.add(Duration(minutes:20)),  duration: Duration(minutes:20)),
      TradeSignal(pair: 'WWW/XXX', signal: 'BUY',  note: 'Rompimento em 30m',      event: 'Rompimento',      confidence: 90, startTime: now.add(Duration(minutes:30)),  duration: Duration(minutes:30)),
      // 1–23 horas
      TradeSignal(pair: 'YYY/ZZZ', signal: 'SELL', note: 'Correção em 1h',          event: 'Correção',        confidence: 60, startTime: now.add(Duration(hours:1)),     duration: Duration(hours:1)),
      TradeSignal(pair: 'ABC/DEF', signal: 'BUY',  note: 'Suporte em 2h',           event: 'Suporte',         confidence: 70, startTime: now.add(Duration(hours:2)),     duration: Duration(hours:2)),
      TradeSignal(pair: 'GHI/JKL', signal: 'SELL', note: 'Resistência em 3h',       event: 'Resistência',     confidence: 50, startTime: now.add(Duration(hours:3)),     duration: Duration(hours:3)),
      TradeSignal(pair: 'MNO/PQR', signal: 'BUY',  note: 'Tendência em 6h',        event: 'Tendência',       confidence: 80, startTime: now.add(Duration(hours:6)),     duration: Duration(hours:6)),
      TradeSignal(pair: 'STU/VWX', signal: 'SELL', note: 'Topo duplo em 12h',       event: 'Topo Duplo',      confidence: 45, startTime: now.add(Duration(hours:12)),    duration: Duration(hours:12)),
      // 1–6 dias
      TradeSignal(pair: 'LMN/OPQ', signal: 'BUY',  note: 'Padrão diário',           event: 'Padrão',          confidence: 95, startTime: now.add(Duration(days:1)),      duration: Duration(days:1)),
      TradeSignal(pair: 'RST/UVW', signal: 'SELL', note: 'Fechamento semanal',      event: 'Fechamento',      confidence: 55, startTime: now.add(Duration(days:2)),      duration: Duration(days:2)),
      TradeSignal(pair: 'XYZ/ABC', signal: 'BUY',  note: 'Reteste de canal',        event: 'Canal',           confidence: 65, startTime: now.add(Duration(days:3)),      duration: Duration(days:3)),
      TradeSignal(pair: 'DEF/GHI', signal: 'SELL', note: 'Puxão final 5d',          event: 'Pullback',        confidence: 35, startTime: now.add(Duration(days:5)),      duration: Duration(days:5)),
      TradeSignal(pair: 'JKL/MNO', signal: 'BUY',  note: 'Ciclo mensal',           event: 'Ciclo',           confidence: 75, startTime: now.add(Duration(days:30)),     duration: Duration(days:10)),
    ]);
}

  List<TradeSignal> get _filtered {
    var list = _filter == 'ALL'
        ? _signals
        : _signals.where((s) => s.signal == _filter).toList();
    if (_search.isNotEmpty) {
      list = list
          .where((s) => s.pair.toLowerCase().contains(_search.toLowerCase()))
          .toList();
    }
    return list;
  }

  void _showFilterMenu() async {
    final choice = await showMenu<String>(
      context: context,
      position: const RelativeRect.fromLTRB(100, 80, 0, 0),
      items: ['ALL', 'BUY', 'SELL']
          .map((f) => PopupMenuItem(value: f, child: Text(f)))
          .toList(),
    );
    if (choice != null) setState(() => _filter = choice);
  }

  @override
  Widget build(BuildContext context) {
    final buyColor = Colors.greenAccent.shade400;
    final sellColor = Colors.redAccent.shade400;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterMenu,
          )
        ],
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Buscar par…',
              prefixIcon: const Icon(Icons.search),
              fillColor: Theme.of(context).colorScheme.surface,
              filled: true,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none),
            ),
            onChanged: (v) => setState(() => _search = v),
          ),
        ),
Expanded(
  child: AnimatedSwitcher(
    duration: const Duration(milliseconds: 500),
    transitionBuilder: (Widget child, Animation<double> animation) {
      return FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.1),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        ),
      );
    },
    child: ListView.builder(
      key: ValueKey<String>(_filter + _search), // atualiza animação ao mudar filtro/busca
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: _filtered.length,
      itemBuilder: (ctx, i) {
        final s = _filtered[i];
        final col = s.signal == 'BUY' ? buyColor : sellColor;
        return Opacity(
          opacity: s.isFinished ? 0.5 : 1.0,
          child: TradeSignalCard(signal: s, accent: col),
        );
      },
    ),
  ),
),

      ]),
    );
  }
}

class TradeSignalCard extends StatefulWidget {
  final TradeSignal signal;
  final Color accent;
  const TradeSignalCard({required this.signal, required this.accent, Key? key})
      : super(key: key);
  @override
  _TradeSignalCardState createState() => _TradeSignalCardState();
}

class _TradeSignalCardState extends State<TradeSignalCard> {
  bool _liked = false, _disliked = false;

  String formatDuration(Duration duration) {
    if (duration.inDays >= 1) {
      return '${duration.inDays}d ${duration.inHours.remainder(24)}h';
    } else if (duration.inHours >= 1) {
      return '${duration.inHours}h ${duration.inMinutes.remainder(60)}m';
    } else if (duration.inMinutes >= 1) {
      return '${duration.inMinutes}m ${duration.inSeconds.remainder(60)}s';
    } else {
      return '${duration.inSeconds}s';
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.signal;
    final col = widget.accent;
    final until = s.hasStarted ? s.timeUntilEnd : s.timeUntilStart;
    final arrowColor = col;
    final timerColor = s.hasStarted ? Colors.yellow : Colors.blueAccent;

    return Card(
      color: col.withOpacity(0.05),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            '${s.pair} – ${DateFormat.Hm().format(s.startTime)} – ${s.event}',
            style: const TextStyle(color: Colors.yellow, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Row(children: [
            CircleAvatar(
              backgroundColor: arrowColor.withOpacity(0.2),
              child: Icon(
                s.signal == 'BUY' ? Icons.arrow_upward : Icons.arrow_downward,
                color: arrowColor,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(s.note, style: const TextStyle(color: Colors.white70)),
            ),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            SizedBox(
              width: 48,
              height: 48,
              child: Stack(alignment: Alignment.center, children: [
                CircularProgressIndicator(
                  value: s.progress,
                  strokeWidth: 5,
                  backgroundColor: Colors.white10,
                  valueColor: AlwaysStoppedAnimation(timerColor),
                ),
                Text(
                  formatDuration(until),
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ]),
            ),
            
            const SizedBox(width: 12),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: s.confidence / 100,
                  minHeight: 6,
                  backgroundColor: Colors.white10,
                  valueColor: AlwaysStoppedAnimation(col),
                ),
              ),
            ),
            IconButton(
              icon: Icon(Icons.thumb_up,
                  color: _liked ? Colors.blue : Colors.white54),
              onPressed: () {
                setState(() {
                  _liked = !_liked;
                  if (_liked) _disliked = false;
                });
              },
            ),
            IconButton(
              icon: Icon(Icons.thumb_down,
                  color: _disliked ? Colors.redAccent : Colors.white54),
              onPressed: () {
                setState(() {
                  _disliked = !_disliked;
                  if (_disliked) _liked = false;
                });
              },
            ),
          ]),
        ]),
      ),
    );
  }
}
