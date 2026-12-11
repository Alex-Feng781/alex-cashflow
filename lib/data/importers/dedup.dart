import '../models/models.dart';

class DedupResult {
  /// 可落账的记录（含被关联后标记 linked 的记录，由调用方决定如何展示）。
  final List<RawRecord> kept;

  /// 被判为重复而合并的 (重复记录, 保留记录) 对。
  final List<({RawRecord duplicate, RawRecord kept})> merged;

  /// 跨渠道关联（银行侧 → 支付侧），银行侧不计第二条支出。
  final List<({RawRecord bankSide, RawRecord paymentSide})> linked;

  const DedupResult(this.kept, this.merged, this.linked);

  int get duplicateCount => merged.length;
  int get crossChannelCount => linked.length;
}

/// 去重与对账。
///
/// 1. 同渠道：`(source, sourceTxnId)` 幂等；无单号用 rawHash。
///    **这一层始终启用**，否则重复导入同一份账单会重复记账。
/// 2. 跨渠道：绑卡支付时，微信/支付宝账单与银行卡流水是同一笔钱。
///    优先交易单号精确匹配，否则 金额相等 + |Δt|≤3天 + 商户相似度≥0.75
///    且一侧带卡尾号。命中后银行侧标 linked，不产生第二条支出。
///
/// ⚠️ 2026-11-10 用户明确「不用银行流水去重，只关注支付宝账单」：
/// [AppDefaults.crossChannelDedupEnabled] = false，编排层会以
/// `enableCrossChannel: false` 调用本类。代码与测试保留、不删除，
/// 将来恢复多源时只需把开关改回 true。
class Deduplicator {
  final Duration window;
  final double merchantThreshold;

  const Deduplicator({
    this.window = const Duration(days: 3),
    this.merchantThreshold = 0.75,
  });

  DedupResult run(Iterable<RawRecord> input,
      {bool enableCrossChannel = true}) {
    final rows = input.toList()
      ..sort((a, b) => a.occurredAt.compareTo(b.occurredAt));

    final seen = <String, RawRecord>{};
    final kept = <RawRecord>[];
    final merged = <({RawRecord duplicate, RawRecord kept})>[];

    for (final r in rows) {
      final existing = seen[r.idempotencyKey];
      if (existing != null) {
        merged.add((duplicate: r, kept: existing));
        continue;
      }
      seen[r.idempotencyKey] = r;
      kept.add(r);
    }

    final linked = <({RawRecord bankSide, RawRecord paymentSide})>[];
    if (enableCrossChannel) {
      for (var i = 0; i < kept.length; i++) {
        final bank = kept[i];
        if (bank.source != Source.bank || !bank.direction.countsAsExpense) {
          continue;
        }
        for (var j = 0; j < kept.length; j++) {
          if (i == j) continue;
          final pay = kept[j];
          if (pay.source != Source.wechat && pay.source != Source.alipay) {
            continue;
          }
          if (!pay.direction.countsAsExpense) continue;
          if (_isSameMoney(bank, pay)) {
            linked.add((bankSide: bank, paymentSide: pay));
            break;
          }
        }
      }
    }
    return DedupResult(kept, merged, linked);
  }

  bool _isSameMoney(RawRecord a, RawRecord b) {
    if (a.amountCents != b.amountCents) return false;
    if (a.occurredAt.difference(b.occurredAt).abs() > window) return false;

    // 单号精确匹配（商户单号常用于跨渠道对账）
    if (a.merchantOrderId != null &&
        a.merchantOrderId == b.merchantOrderId &&
        a.merchantOrderId!.isNotEmpty) {
      return true;
    }
    if (a.sourceTxnId.isNotEmpty && a.sourceTxnId == b.sourceTxnId) return true;

    final hasCard = (a.cardTail != null && a.cardTail == b.cardTail) ||
        a.cardTail != null ||
        b.cardTail != null;
    if (!hasCard) return false;
    return _similarity(a.merchant, b.merchant) >= merchantThreshold;
  }

  /// 基于 bigram 的 Dice 系数，中文商户名不做分词也能比较。
  static double _similarity(String a, String b) {
    final x = a.replaceAll(RegExp(r'\s+'), '');
    final y = b.replaceAll(RegExp(r'\s+'), '');
    if (x == y) return 1;
    if (x.length < 2 || y.length < 2) return 0;
    final grams = <String, int>{};
    for (var i = 0; i < x.length - 1; i++) {
      final g = x.substring(i, i + 2);
      grams[g] = (grams[g] ?? 0) + 1;
    }
    var hit = 0;
    for (var i = 0; i < y.length - 1; i++) {
      final g = y.substring(i, i + 2);
      final c = grams[g] ?? 0;
      if (c > 0) {
        hit++;
        grams[g] = c - 1;
      }
    }
    return 2.0 * hit / (x.length - 1 + y.length - 1);
  }
}
