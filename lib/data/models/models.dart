import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../../core/money.dart';

/// 数据来源。bank 侧记录常与 wechat/alipay 绑卡支付重复，见去重规则。
enum Source { wechat, alipay, bank, manual, ocr, voice }

/// 方向。transfer / repayment 一律不计收支；refund 为支出冲减。
enum Direction { expense, income, transfer, refund, repayment }

/// 落账状态。AI/OCR 识别结果先进 pending，用户确认后才参与统计。
enum TxnStatus { confirmed, pending, linked, reconciled }

extension DirectionX on Direction {
  bool get countsAsExpense => this == Direction.expense;
  bool get countsAsIncome => this == Direction.income;
  bool get isNeutral =>
      this == Direction.transfer || this == Direction.repayment;

  static Direction fromCode(String code) => switch (code) {
        'expense' => Direction.expense,
        'income' => Direction.income,
        'transfer' => Direction.transfer,
        'refund' => Direction.refund,
        'repayment' => Direction.repayment,
        _ => throw ArgumentError('未知方向: $code'),
      };
}

extension SourceX on Source {
  String get code => name;
  static Source fromCode(String code) => Source.values.firstWhere(
        (e) => e.name == code,
        orElse: () => throw ArgumentError('未知来源: $code'),
      );
}

/// 归一化后的中间记录。所有 adapter 都产出它，再由 Normalizer 落入数据库。
class RawRecord {
  final Source source;
  final String sourceTxnId;
  final String? merchantOrderId;
  final DateTime occurredAt;
  final Direction direction;
  final int amountCents; // 恒为正
  final String merchant;
  final String productDesc;
  final String? paymentMethod;
  final String? cardTail;
  final bool isHuabei;
  final String? status;
  final String? rawType;
  final String? note;
  final String rawLine;

  RawRecord({
    required this.source,
    required this.sourceTxnId,
    this.merchantOrderId,
    required this.occurredAt,
    required this.direction,
    required this.amountCents,
    required this.merchant,
    required this.productDesc,
    this.paymentMethod,
    this.cardTail,
    this.isHuabei = false,
    this.status,
    this.rawType,
    this.note,
    required this.rawLine,
  }) : assert(amountCents >= 0, 'amountCents 必须为非负，方向由 direction 表达');

  /// 增量导入幂等键：同渠道单号优先，无单号回退整行哈希。
  String get idempotencyKey => sourceTxnId.trim().isEmpty
      ? '${source.code}:hash:$rawHash'
      : '${source.code}:$sourceTxnId';

  /// 关键业务字段的 SHA-256。不含 rawLine，避免无关格式变动导致重复导入。
  String get rawHash => sha256
      .convert(utf8.encode([
        source.code,
        sourceTxnId,
        merchantOrderId ?? '',
        occurredAt.toIso8601String(),
        direction.name,
        amountCents.toString(),
        merchant,
        productDesc,
        paymentMethod ?? '',
      ].join('|')))
      .toString();

  Map<String, dynamic> toJson() => {
        'source': source.code,
        'sourceTxnId': sourceTxnId,
        'merchantOrderId': merchantOrderId,
        'occurredAt': occurredAt.toIso8601String(),
        'direction': direction.name,
        'amountCents': amountCents,
        'amountYuan': Money.formatYuan(amountCents),
        'merchant': merchant,
        'productDesc': productDesc,
        'paymentMethod': paymentMethod,
        'cardTail': cardTail,
        'isHuabei': isHuabei,
        'status': status,
        'rawType': rawType,
        'note': note,
        'rawHash': rawHash,
      };
}

/// 账户：花呗是负债账户，不是消费渠道。
enum AccountType { asset, liability }

class Account {
  final String id;
  final String name;
  final AccountType type;
  final String? cardTail;
  final int? creditLimitCents; // 花呗总额度
  final int? billDay; // 出账日（几号）
  final int repaymentDay; // 还款日（次月几号）
  final int balanceCents;

  const Account({
    required this.id,
    required this.name,
    required this.type,
    this.cardTail,
    this.creditLimitCents,
    this.billDay,
    this.repaymentDay = 8,
    this.balanceCents = 0,
  });

  bool get isLiability => type == AccountType.liability;
}

/// 钱包 = 虚拟信封额度（不是真实账户余额）。类别挂在钱包之下。
class Wallet {
  final String id;
  final String name;
  final int monthlyQuotaCents;
  final bool carryOver;

  const Wallet({
    required this.id,
    required this.name,
    required this.monthlyQuotaCents,
    this.carryOver = true,
  });

  static const defaults = [
    Wallet(id: 'food', name: '饮食支出', monthlyQuotaCents: 0),
    Wallet(id: 'travel', name: '旅游钱包', monthlyQuotaCents: 0),
    Wallet(id: 'clothes', name: '买衣服', monthlyQuotaCents: 0),
    Wallet(id: 'love', name: '恋爱钱包', monthlyQuotaCents: 0),
  ];
}
