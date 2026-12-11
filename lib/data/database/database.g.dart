// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, Transaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
      'source', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sourceTxnIdMeta =
      const VerificationMeta('sourceTxnId');
  @override
  late final GeneratedColumn<String> sourceTxnId = GeneratedColumn<String>(
      'source_txn_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _merchantOrderIdMeta =
      const VerificationMeta('merchantOrderId');
  @override
  late final GeneratedColumn<String> merchantOrderId = GeneratedColumn<String>(
      'merchant_order_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _rawHashMeta =
      const VerificationMeta('rawHash');
  @override
  late final GeneratedColumn<String> rawHash = GeneratedColumn<String>(
      'raw_hash', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _occurredAtMeta =
      const VerificationMeta('occurredAt');
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
      'occurred_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _postedAtMeta =
      const VerificationMeta('postedAt');
  @override
  late final GeneratedColumn<DateTime> postedAt = GeneratedColumn<DateTime>(
      'posted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _directionMeta =
      const VerificationMeta('direction');
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
      'direction', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountCentsMeta =
      const VerificationMeta('amountCents');
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
      'amount_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _currencyMeta =
      const VerificationMeta('currency');
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
      'currency', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('CNY'));
  static const VerificationMeta _merchantMeta =
      const VerificationMeta('merchant');
  @override
  late final GeneratedColumn<String> merchant = GeneratedColumn<String>(
      'merchant', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _productDescMeta =
      const VerificationMeta('productDesc');
  @override
  late final GeneratedColumn<String> productDesc = GeneratedColumn<String>(
      'product_desc', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _paymentMethodMeta =
      const VerificationMeta('paymentMethod');
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
      'payment_method', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cardTailMeta =
      const VerificationMeta('cardTail');
  @override
  late final GeneratedColumn<String> cardTail = GeneratedColumn<String>(
      'card_tail', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isHuabeiMeta =
      const VerificationMeta('isHuabei');
  @override
  late final GeneratedColumn<bool> isHuabei = GeneratedColumn<bool>(
      'is_huabei', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_huabei" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _walletIdMeta =
      const VerificationMeta('walletId');
  @override
  late final GeneratedColumn<String> walletId = GeneratedColumn<String>(
      'wallet_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
      'category_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _accountIdMeta =
      const VerificationMeta('accountId');
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
      'account_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _counterpartAccountIdMeta =
      const VerificationMeta('counterpartAccountId');
  @override
  late final GeneratedColumn<String> counterpartAccountId =
      GeneratedColumn<String>('counterpart_account_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('confirmed'));
  static const VerificationMeta _rawTypeMeta =
      const VerificationMeta('rawType');
  @override
  late final GeneratedColumn<String> rawType = GeneratedColumn<String>(
      'raw_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _tagsMeta = const VerificationMeta('tags');
  @override
  late final GeneratedColumn<String> tags = GeneratedColumn<String>(
      'tags', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _mainCategoryIdMeta =
      const VerificationMeta('mainCategoryId');
  @override
  late final GeneratedColumn<String> mainCategoryId = GeneratedColumn<String>(
      'main_category_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _subCategoryIdMeta =
      const VerificationMeta('subCategoryId');
  @override
  late final GeneratedColumn<String> subCategoryId = GeneratedColumn<String>(
      'sub_category_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _methodIdMeta =
      const VerificationMeta('methodId');
  @override
  late final GeneratedColumn<String> methodId = GeneratedColumn<String>(
      'method_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _purposeMeta =
      const VerificationMeta('purpose');
  @override
  late final GeneratedColumn<String> purpose = GeneratedColumn<String>(
      'purpose', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _counterpartyMeta =
      const VerificationMeta('counterparty');
  @override
  late final GeneratedColumn<String> counterparty = GeneratedColumn<String>(
      'counterparty', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _excludedFromBaselineMeta =
      const VerificationMeta('excludedFromBaseline');
  @override
  late final GeneratedColumn<bool> excludedFromBaseline = GeneratedColumn<bool>(
      'excluded_from_baseline', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("excluded_from_baseline" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        source,
        sourceTxnId,
        merchantOrderId,
        rawHash,
        occurredAt,
        postedAt,
        direction,
        amountCents,
        currency,
        merchant,
        productDesc,
        paymentMethod,
        cardTail,
        isHuabei,
        walletId,
        categoryId,
        accountId,
        counterpartAccountId,
        status,
        rawType,
        note,
        tags,
        mainCategoryId,
        subCategoryId,
        methodId,
        purpose,
        counterparty,
        excludedFromBaseline,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(Insertable<Transaction> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('source')) {
      context.handle(_sourceMeta,
          source.isAcceptableOrUnknown(data['source']!, _sourceMeta));
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('source_txn_id')) {
      context.handle(
          _sourceTxnIdMeta,
          sourceTxnId.isAcceptableOrUnknown(
              data['source_txn_id']!, _sourceTxnIdMeta));
    } else if (isInserting) {
      context.missing(_sourceTxnIdMeta);
    }
    if (data.containsKey('merchant_order_id')) {
      context.handle(
          _merchantOrderIdMeta,
          merchantOrderId.isAcceptableOrUnknown(
              data['merchant_order_id']!, _merchantOrderIdMeta));
    }
    if (data.containsKey('raw_hash')) {
      context.handle(_rawHashMeta,
          rawHash.isAcceptableOrUnknown(data['raw_hash']!, _rawHashMeta));
    } else if (isInserting) {
      context.missing(_rawHashMeta);
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
          _occurredAtMeta,
          occurredAt.isAcceptableOrUnknown(
              data['occurred_at']!, _occurredAtMeta));
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    if (data.containsKey('posted_at')) {
      context.handle(_postedAtMeta,
          postedAt.isAcceptableOrUnknown(data['posted_at']!, _postedAtMeta));
    }
    if (data.containsKey('direction')) {
      context.handle(_directionMeta,
          direction.isAcceptableOrUnknown(data['direction']!, _directionMeta));
    } else if (isInserting) {
      context.missing(_directionMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
          _amountCentsMeta,
          amountCents.isAcceptableOrUnknown(
              data['amount_cents']!, _amountCentsMeta));
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(_currencyMeta,
          currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta));
    }
    if (data.containsKey('merchant')) {
      context.handle(_merchantMeta,
          merchant.isAcceptableOrUnknown(data['merchant']!, _merchantMeta));
    } else if (isInserting) {
      context.missing(_merchantMeta);
    }
    if (data.containsKey('product_desc')) {
      context.handle(
          _productDescMeta,
          productDesc.isAcceptableOrUnknown(
              data['product_desc']!, _productDescMeta));
    } else if (isInserting) {
      context.missing(_productDescMeta);
    }
    if (data.containsKey('payment_method')) {
      context.handle(
          _paymentMethodMeta,
          paymentMethod.isAcceptableOrUnknown(
              data['payment_method']!, _paymentMethodMeta));
    }
    if (data.containsKey('card_tail')) {
      context.handle(_cardTailMeta,
          cardTail.isAcceptableOrUnknown(data['card_tail']!, _cardTailMeta));
    }
    if (data.containsKey('is_huabei')) {
      context.handle(_isHuabeiMeta,
          isHuabei.isAcceptableOrUnknown(data['is_huabei']!, _isHuabeiMeta));
    }
    if (data.containsKey('wallet_id')) {
      context.handle(_walletIdMeta,
          walletId.isAcceptableOrUnknown(data['wallet_id']!, _walletIdMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    }
    if (data.containsKey('account_id')) {
      context.handle(_accountIdMeta,
          accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta));
    }
    if (data.containsKey('counterpart_account_id')) {
      context.handle(
          _counterpartAccountIdMeta,
          counterpartAccountId.isAcceptableOrUnknown(
              data['counterpart_account_id']!, _counterpartAccountIdMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('raw_type')) {
      context.handle(_rawTypeMeta,
          rawType.isAcceptableOrUnknown(data['raw_type']!, _rawTypeMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('tags')) {
      context.handle(
          _tagsMeta, tags.isAcceptableOrUnknown(data['tags']!, _tagsMeta));
    }
    if (data.containsKey('main_category_id')) {
      context.handle(
          _mainCategoryIdMeta,
          mainCategoryId.isAcceptableOrUnknown(
              data['main_category_id']!, _mainCategoryIdMeta));
    }
    if (data.containsKey('sub_category_id')) {
      context.handle(
          _subCategoryIdMeta,
          subCategoryId.isAcceptableOrUnknown(
              data['sub_category_id']!, _subCategoryIdMeta));
    }
    if (data.containsKey('method_id')) {
      context.handle(_methodIdMeta,
          methodId.isAcceptableOrUnknown(data['method_id']!, _methodIdMeta));
    }
    if (data.containsKey('purpose')) {
      context.handle(_purposeMeta,
          purpose.isAcceptableOrUnknown(data['purpose']!, _purposeMeta));
    }
    if (data.containsKey('counterparty')) {
      context.handle(
          _counterpartyMeta,
          counterparty.isAcceptableOrUnknown(
              data['counterparty']!, _counterpartyMeta));
    }
    if (data.containsKey('excluded_from_baseline')) {
      context.handle(
          _excludedFromBaselineMeta,
          excludedFromBaseline.isAcceptableOrUnknown(
              data['excluded_from_baseline']!, _excludedFromBaselineMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {source, sourceTxnId},
      ];
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      source: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source'])!,
      sourceTxnId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_txn_id'])!,
      merchantOrderId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}merchant_order_id']),
      rawHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}raw_hash'])!,
      occurredAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}occurred_at'])!,
      postedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}posted_at']),
      direction: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}direction'])!,
      amountCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_cents'])!,
      currency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency'])!,
      merchant: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}merchant'])!,
      productDesc: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_desc'])!,
      paymentMethod: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_method']),
      cardTail: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}card_tail']),
      isHuabei: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_huabei'])!,
      walletId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}wallet_id']),
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category_id']),
      accountId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_id']),
      counterpartAccountId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}counterpart_account_id']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      rawType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}raw_type']),
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      tags: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tags']),
      mainCategoryId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}main_category_id']),
      subCategoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sub_category_id']),
      methodId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}method_id']),
      purpose: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}purpose']),
      counterparty: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}counterparty']),
      excludedFromBaseline: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}excluded_from_baseline'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final int id;
  final String source;
  final String sourceTxnId;
  final String? merchantOrderId;
  final String rawHash;
  final DateTime occurredAt;
  final DateTime? postedAt;
  final String direction;
  final int amountCents;
  final String currency;
  final String merchant;
  final String productDesc;
  final String? paymentMethod;
  final String? cardTail;
  final bool isHuabei;
  final String? walletId;
  final String? categoryId;
  final String? accountId;
  final String? counterpartAccountId;
  final String status;
  final String? rawType;
  final String? note;
  final String? tags;
  final String? mainCategoryId;
  final String? subCategoryId;
  final String? methodId;
  final String? purpose;
  final String? counterparty;
  final bool excludedFromBaseline;
  final DateTime createdAt;
  const Transaction(
      {required this.id,
      required this.source,
      required this.sourceTxnId,
      this.merchantOrderId,
      required this.rawHash,
      required this.occurredAt,
      this.postedAt,
      required this.direction,
      required this.amountCents,
      required this.currency,
      required this.merchant,
      required this.productDesc,
      this.paymentMethod,
      this.cardTail,
      required this.isHuabei,
      this.walletId,
      this.categoryId,
      this.accountId,
      this.counterpartAccountId,
      required this.status,
      this.rawType,
      this.note,
      this.tags,
      this.mainCategoryId,
      this.subCategoryId,
      this.methodId,
      this.purpose,
      this.counterparty,
      required this.excludedFromBaseline,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['source'] = Variable<String>(source);
    map['source_txn_id'] = Variable<String>(sourceTxnId);
    if (!nullToAbsent || merchantOrderId != null) {
      map['merchant_order_id'] = Variable<String>(merchantOrderId);
    }
    map['raw_hash'] = Variable<String>(rawHash);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    if (!nullToAbsent || postedAt != null) {
      map['posted_at'] = Variable<DateTime>(postedAt);
    }
    map['direction'] = Variable<String>(direction);
    map['amount_cents'] = Variable<int>(amountCents);
    map['currency'] = Variable<String>(currency);
    map['merchant'] = Variable<String>(merchant);
    map['product_desc'] = Variable<String>(productDesc);
    if (!nullToAbsent || paymentMethod != null) {
      map['payment_method'] = Variable<String>(paymentMethod);
    }
    if (!nullToAbsent || cardTail != null) {
      map['card_tail'] = Variable<String>(cardTail);
    }
    map['is_huabei'] = Variable<bool>(isHuabei);
    if (!nullToAbsent || walletId != null) {
      map['wallet_id'] = Variable<String>(walletId);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<String>(categoryId);
    }
    if (!nullToAbsent || accountId != null) {
      map['account_id'] = Variable<String>(accountId);
    }
    if (!nullToAbsent || counterpartAccountId != null) {
      map['counterpart_account_id'] = Variable<String>(counterpartAccountId);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || rawType != null) {
      map['raw_type'] = Variable<String>(rawType);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || tags != null) {
      map['tags'] = Variable<String>(tags);
    }
    if (!nullToAbsent || mainCategoryId != null) {
      map['main_category_id'] = Variable<String>(mainCategoryId);
    }
    if (!nullToAbsent || subCategoryId != null) {
      map['sub_category_id'] = Variable<String>(subCategoryId);
    }
    if (!nullToAbsent || methodId != null) {
      map['method_id'] = Variable<String>(methodId);
    }
    if (!nullToAbsent || purpose != null) {
      map['purpose'] = Variable<String>(purpose);
    }
    if (!nullToAbsent || counterparty != null) {
      map['counterparty'] = Variable<String>(counterparty);
    }
    map['excluded_from_baseline'] = Variable<bool>(excludedFromBaseline);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      source: Value(source),
      sourceTxnId: Value(sourceTxnId),
      merchantOrderId: merchantOrderId == null && nullToAbsent
          ? const Value.absent()
          : Value(merchantOrderId),
      rawHash: Value(rawHash),
      occurredAt: Value(occurredAt),
      postedAt: postedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(postedAt),
      direction: Value(direction),
      amountCents: Value(amountCents),
      currency: Value(currency),
      merchant: Value(merchant),
      productDesc: Value(productDesc),
      paymentMethod: paymentMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentMethod),
      cardTail: cardTail == null && nullToAbsent
          ? const Value.absent()
          : Value(cardTail),
      isHuabei: Value(isHuabei),
      walletId: walletId == null && nullToAbsent
          ? const Value.absent()
          : Value(walletId),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      accountId: accountId == null && nullToAbsent
          ? const Value.absent()
          : Value(accountId),
      counterpartAccountId: counterpartAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(counterpartAccountId),
      status: Value(status),
      rawType: rawType == null && nullToAbsent
          ? const Value.absent()
          : Value(rawType),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      tags: tags == null && nullToAbsent ? const Value.absent() : Value(tags),
      mainCategoryId: mainCategoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(mainCategoryId),
      subCategoryId: subCategoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(subCategoryId),
      methodId: methodId == null && nullToAbsent
          ? const Value.absent()
          : Value(methodId),
      purpose: purpose == null && nullToAbsent
          ? const Value.absent()
          : Value(purpose),
      counterparty: counterparty == null && nullToAbsent
          ? const Value.absent()
          : Value(counterparty),
      excludedFromBaseline: Value(excludedFromBaseline),
      createdAt: Value(createdAt),
    );
  }

  factory Transaction.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      id: serializer.fromJson<int>(json['id']),
      source: serializer.fromJson<String>(json['source']),
      sourceTxnId: serializer.fromJson<String>(json['sourceTxnId']),
      merchantOrderId: serializer.fromJson<String?>(json['merchantOrderId']),
      rawHash: serializer.fromJson<String>(json['rawHash']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      postedAt: serializer.fromJson<DateTime?>(json['postedAt']),
      direction: serializer.fromJson<String>(json['direction']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      currency: serializer.fromJson<String>(json['currency']),
      merchant: serializer.fromJson<String>(json['merchant']),
      productDesc: serializer.fromJson<String>(json['productDesc']),
      paymentMethod: serializer.fromJson<String?>(json['paymentMethod']),
      cardTail: serializer.fromJson<String?>(json['cardTail']),
      isHuabei: serializer.fromJson<bool>(json['isHuabei']),
      walletId: serializer.fromJson<String?>(json['walletId']),
      categoryId: serializer.fromJson<String?>(json['categoryId']),
      accountId: serializer.fromJson<String?>(json['accountId']),
      counterpartAccountId:
          serializer.fromJson<String?>(json['counterpartAccountId']),
      status: serializer.fromJson<String>(json['status']),
      rawType: serializer.fromJson<String?>(json['rawType']),
      note: serializer.fromJson<String?>(json['note']),
      tags: serializer.fromJson<String?>(json['tags']),
      mainCategoryId: serializer.fromJson<String?>(json['mainCategoryId']),
      subCategoryId: serializer.fromJson<String?>(json['subCategoryId']),
      methodId: serializer.fromJson<String?>(json['methodId']),
      purpose: serializer.fromJson<String?>(json['purpose']),
      counterparty: serializer.fromJson<String?>(json['counterparty']),
      excludedFromBaseline:
          serializer.fromJson<bool>(json['excludedFromBaseline']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'source': serializer.toJson<String>(source),
      'sourceTxnId': serializer.toJson<String>(sourceTxnId),
      'merchantOrderId': serializer.toJson<String?>(merchantOrderId),
      'rawHash': serializer.toJson<String>(rawHash),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'postedAt': serializer.toJson<DateTime?>(postedAt),
      'direction': serializer.toJson<String>(direction),
      'amountCents': serializer.toJson<int>(amountCents),
      'currency': serializer.toJson<String>(currency),
      'merchant': serializer.toJson<String>(merchant),
      'productDesc': serializer.toJson<String>(productDesc),
      'paymentMethod': serializer.toJson<String?>(paymentMethod),
      'cardTail': serializer.toJson<String?>(cardTail),
      'isHuabei': serializer.toJson<bool>(isHuabei),
      'walletId': serializer.toJson<String?>(walletId),
      'categoryId': serializer.toJson<String?>(categoryId),
      'accountId': serializer.toJson<String?>(accountId),
      'counterpartAccountId': serializer.toJson<String?>(counterpartAccountId),
      'status': serializer.toJson<String>(status),
      'rawType': serializer.toJson<String?>(rawType),
      'note': serializer.toJson<String?>(note),
      'tags': serializer.toJson<String?>(tags),
      'mainCategoryId': serializer.toJson<String?>(mainCategoryId),
      'subCategoryId': serializer.toJson<String?>(subCategoryId),
      'methodId': serializer.toJson<String?>(methodId),
      'purpose': serializer.toJson<String?>(purpose),
      'counterparty': serializer.toJson<String?>(counterparty),
      'excludedFromBaseline': serializer.toJson<bool>(excludedFromBaseline),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Transaction copyWith(
          {int? id,
          String? source,
          String? sourceTxnId,
          Value<String?> merchantOrderId = const Value.absent(),
          String? rawHash,
          DateTime? occurredAt,
          Value<DateTime?> postedAt = const Value.absent(),
          String? direction,
          int? amountCents,
          String? currency,
          String? merchant,
          String? productDesc,
          Value<String?> paymentMethod = const Value.absent(),
          Value<String?> cardTail = const Value.absent(),
          bool? isHuabei,
          Value<String?> walletId = const Value.absent(),
          Value<String?> categoryId = const Value.absent(),
          Value<String?> accountId = const Value.absent(),
          Value<String?> counterpartAccountId = const Value.absent(),
          String? status,
          Value<String?> rawType = const Value.absent(),
          Value<String?> note = const Value.absent(),
          Value<String?> tags = const Value.absent(),
          Value<String?> mainCategoryId = const Value.absent(),
          Value<String?> subCategoryId = const Value.absent(),
          Value<String?> methodId = const Value.absent(),
          Value<String?> purpose = const Value.absent(),
          Value<String?> counterparty = const Value.absent(),
          bool? excludedFromBaseline,
          DateTime? createdAt}) =>
      Transaction(
        id: id ?? this.id,
        source: source ?? this.source,
        sourceTxnId: sourceTxnId ?? this.sourceTxnId,
        merchantOrderId: merchantOrderId.present
            ? merchantOrderId.value
            : this.merchantOrderId,
        rawHash: rawHash ?? this.rawHash,
        occurredAt: occurredAt ?? this.occurredAt,
        postedAt: postedAt.present ? postedAt.value : this.postedAt,
        direction: direction ?? this.direction,
        amountCents: amountCents ?? this.amountCents,
        currency: currency ?? this.currency,
        merchant: merchant ?? this.merchant,
        productDesc: productDesc ?? this.productDesc,
        paymentMethod:
            paymentMethod.present ? paymentMethod.value : this.paymentMethod,
        cardTail: cardTail.present ? cardTail.value : this.cardTail,
        isHuabei: isHuabei ?? this.isHuabei,
        walletId: walletId.present ? walletId.value : this.walletId,
        categoryId: categoryId.present ? categoryId.value : this.categoryId,
        accountId: accountId.present ? accountId.value : this.accountId,
        counterpartAccountId: counterpartAccountId.present
            ? counterpartAccountId.value
            : this.counterpartAccountId,
        status: status ?? this.status,
        rawType: rawType.present ? rawType.value : this.rawType,
        note: note.present ? note.value : this.note,
        tags: tags.present ? tags.value : this.tags,
        mainCategoryId:
            mainCategoryId.present ? mainCategoryId.value : this.mainCategoryId,
        subCategoryId:
            subCategoryId.present ? subCategoryId.value : this.subCategoryId,
        methodId: methodId.present ? methodId.value : this.methodId,
        purpose: purpose.present ? purpose.value : this.purpose,
        counterparty:
            counterparty.present ? counterparty.value : this.counterparty,
        excludedFromBaseline: excludedFromBaseline ?? this.excludedFromBaseline,
        createdAt: createdAt ?? this.createdAt,
      );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      id: data.id.present ? data.id.value : this.id,
      source: data.source.present ? data.source.value : this.source,
      sourceTxnId:
          data.sourceTxnId.present ? data.sourceTxnId.value : this.sourceTxnId,
      merchantOrderId: data.merchantOrderId.present
          ? data.merchantOrderId.value
          : this.merchantOrderId,
      rawHash: data.rawHash.present ? data.rawHash.value : this.rawHash,
      occurredAt:
          data.occurredAt.present ? data.occurredAt.value : this.occurredAt,
      postedAt: data.postedAt.present ? data.postedAt.value : this.postedAt,
      direction: data.direction.present ? data.direction.value : this.direction,
      amountCents:
          data.amountCents.present ? data.amountCents.value : this.amountCents,
      currency: data.currency.present ? data.currency.value : this.currency,
      merchant: data.merchant.present ? data.merchant.value : this.merchant,
      productDesc:
          data.productDesc.present ? data.productDesc.value : this.productDesc,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      cardTail: data.cardTail.present ? data.cardTail.value : this.cardTail,
      isHuabei: data.isHuabei.present ? data.isHuabei.value : this.isHuabei,
      walletId: data.walletId.present ? data.walletId.value : this.walletId,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      counterpartAccountId: data.counterpartAccountId.present
          ? data.counterpartAccountId.value
          : this.counterpartAccountId,
      status: data.status.present ? data.status.value : this.status,
      rawType: data.rawType.present ? data.rawType.value : this.rawType,
      note: data.note.present ? data.note.value : this.note,
      tags: data.tags.present ? data.tags.value : this.tags,
      mainCategoryId: data.mainCategoryId.present
          ? data.mainCategoryId.value
          : this.mainCategoryId,
      subCategoryId: data.subCategoryId.present
          ? data.subCategoryId.value
          : this.subCategoryId,
      methodId: data.methodId.present ? data.methodId.value : this.methodId,
      purpose: data.purpose.present ? data.purpose.value : this.purpose,
      counterparty: data.counterparty.present
          ? data.counterparty.value
          : this.counterparty,
      excludedFromBaseline: data.excludedFromBaseline.present
          ? data.excludedFromBaseline.value
          : this.excludedFromBaseline,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('sourceTxnId: $sourceTxnId, ')
          ..write('merchantOrderId: $merchantOrderId, ')
          ..write('rawHash: $rawHash, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('postedAt: $postedAt, ')
          ..write('direction: $direction, ')
          ..write('amountCents: $amountCents, ')
          ..write('currency: $currency, ')
          ..write('merchant: $merchant, ')
          ..write('productDesc: $productDesc, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('cardTail: $cardTail, ')
          ..write('isHuabei: $isHuabei, ')
          ..write('walletId: $walletId, ')
          ..write('categoryId: $categoryId, ')
          ..write('accountId: $accountId, ')
          ..write('counterpartAccountId: $counterpartAccountId, ')
          ..write('status: $status, ')
          ..write('rawType: $rawType, ')
          ..write('note: $note, ')
          ..write('tags: $tags, ')
          ..write('mainCategoryId: $mainCategoryId, ')
          ..write('subCategoryId: $subCategoryId, ')
          ..write('methodId: $methodId, ')
          ..write('purpose: $purpose, ')
          ..write('counterparty: $counterparty, ')
          ..write('excludedFromBaseline: $excludedFromBaseline, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        source,
        sourceTxnId,
        merchantOrderId,
        rawHash,
        occurredAt,
        postedAt,
        direction,
        amountCents,
        currency,
        merchant,
        productDesc,
        paymentMethod,
        cardTail,
        isHuabei,
        walletId,
        categoryId,
        accountId,
        counterpartAccountId,
        status,
        rawType,
        note,
        tags,
        mainCategoryId,
        subCategoryId,
        methodId,
        purpose,
        counterparty,
        excludedFromBaseline,
        createdAt
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.id == this.id &&
          other.source == this.source &&
          other.sourceTxnId == this.sourceTxnId &&
          other.merchantOrderId == this.merchantOrderId &&
          other.rawHash == this.rawHash &&
          other.occurredAt == this.occurredAt &&
          other.postedAt == this.postedAt &&
          other.direction == this.direction &&
          other.amountCents == this.amountCents &&
          other.currency == this.currency &&
          other.merchant == this.merchant &&
          other.productDesc == this.productDesc &&
          other.paymentMethod == this.paymentMethod &&
          other.cardTail == this.cardTail &&
          other.isHuabei == this.isHuabei &&
          other.walletId == this.walletId &&
          other.categoryId == this.categoryId &&
          other.accountId == this.accountId &&
          other.counterpartAccountId == this.counterpartAccountId &&
          other.status == this.status &&
          other.rawType == this.rawType &&
          other.note == this.note &&
          other.tags == this.tags &&
          other.mainCategoryId == this.mainCategoryId &&
          other.subCategoryId == this.subCategoryId &&
          other.methodId == this.methodId &&
          other.purpose == this.purpose &&
          other.counterparty == this.counterparty &&
          other.excludedFromBaseline == this.excludedFromBaseline &&
          other.createdAt == this.createdAt);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<int> id;
  final Value<String> source;
  final Value<String> sourceTxnId;
  final Value<String?> merchantOrderId;
  final Value<String> rawHash;
  final Value<DateTime> occurredAt;
  final Value<DateTime?> postedAt;
  final Value<String> direction;
  final Value<int> amountCents;
  final Value<String> currency;
  final Value<String> merchant;
  final Value<String> productDesc;
  final Value<String?> paymentMethod;
  final Value<String?> cardTail;
  final Value<bool> isHuabei;
  final Value<String?> walletId;
  final Value<String?> categoryId;
  final Value<String?> accountId;
  final Value<String?> counterpartAccountId;
  final Value<String> status;
  final Value<String?> rawType;
  final Value<String?> note;
  final Value<String?> tags;
  final Value<String?> mainCategoryId;
  final Value<String?> subCategoryId;
  final Value<String?> methodId;
  final Value<String?> purpose;
  final Value<String?> counterparty;
  final Value<bool> excludedFromBaseline;
  final Value<DateTime> createdAt;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.source = const Value.absent(),
    this.sourceTxnId = const Value.absent(),
    this.merchantOrderId = const Value.absent(),
    this.rawHash = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.postedAt = const Value.absent(),
    this.direction = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.currency = const Value.absent(),
    this.merchant = const Value.absent(),
    this.productDesc = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.cardTail = const Value.absent(),
    this.isHuabei = const Value.absent(),
    this.walletId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.accountId = const Value.absent(),
    this.counterpartAccountId = const Value.absent(),
    this.status = const Value.absent(),
    this.rawType = const Value.absent(),
    this.note = const Value.absent(),
    this.tags = const Value.absent(),
    this.mainCategoryId = const Value.absent(),
    this.subCategoryId = const Value.absent(),
    this.methodId = const Value.absent(),
    this.purpose = const Value.absent(),
    this.counterparty = const Value.absent(),
    this.excludedFromBaseline = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TransactionsCompanion.insert({
    this.id = const Value.absent(),
    required String source,
    required String sourceTxnId,
    this.merchantOrderId = const Value.absent(),
    required String rawHash,
    required DateTime occurredAt,
    this.postedAt = const Value.absent(),
    required String direction,
    required int amountCents,
    this.currency = const Value.absent(),
    required String merchant,
    required String productDesc,
    this.paymentMethod = const Value.absent(),
    this.cardTail = const Value.absent(),
    this.isHuabei = const Value.absent(),
    this.walletId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.accountId = const Value.absent(),
    this.counterpartAccountId = const Value.absent(),
    this.status = const Value.absent(),
    this.rawType = const Value.absent(),
    this.note = const Value.absent(),
    this.tags = const Value.absent(),
    this.mainCategoryId = const Value.absent(),
    this.subCategoryId = const Value.absent(),
    this.methodId = const Value.absent(),
    this.purpose = const Value.absent(),
    this.counterparty = const Value.absent(),
    this.excludedFromBaseline = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : source = Value(source),
        sourceTxnId = Value(sourceTxnId),
        rawHash = Value(rawHash),
        occurredAt = Value(occurredAt),
        direction = Value(direction),
        amountCents = Value(amountCents),
        merchant = Value(merchant),
        productDesc = Value(productDesc);
  static Insertable<Transaction> custom({
    Expression<int>? id,
    Expression<String>? source,
    Expression<String>? sourceTxnId,
    Expression<String>? merchantOrderId,
    Expression<String>? rawHash,
    Expression<DateTime>? occurredAt,
    Expression<DateTime>? postedAt,
    Expression<String>? direction,
    Expression<int>? amountCents,
    Expression<String>? currency,
    Expression<String>? merchant,
    Expression<String>? productDesc,
    Expression<String>? paymentMethod,
    Expression<String>? cardTail,
    Expression<bool>? isHuabei,
    Expression<String>? walletId,
    Expression<String>? categoryId,
    Expression<String>? accountId,
    Expression<String>? counterpartAccountId,
    Expression<String>? status,
    Expression<String>? rawType,
    Expression<String>? note,
    Expression<String>? tags,
    Expression<String>? mainCategoryId,
    Expression<String>? subCategoryId,
    Expression<String>? methodId,
    Expression<String>? purpose,
    Expression<String>? counterparty,
    Expression<bool>? excludedFromBaseline,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (source != null) 'source': source,
      if (sourceTxnId != null) 'source_txn_id': sourceTxnId,
      if (merchantOrderId != null) 'merchant_order_id': merchantOrderId,
      if (rawHash != null) 'raw_hash': rawHash,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (postedAt != null) 'posted_at': postedAt,
      if (direction != null) 'direction': direction,
      if (amountCents != null) 'amount_cents': amountCents,
      if (currency != null) 'currency': currency,
      if (merchant != null) 'merchant': merchant,
      if (productDesc != null) 'product_desc': productDesc,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (cardTail != null) 'card_tail': cardTail,
      if (isHuabei != null) 'is_huabei': isHuabei,
      if (walletId != null) 'wallet_id': walletId,
      if (categoryId != null) 'category_id': categoryId,
      if (accountId != null) 'account_id': accountId,
      if (counterpartAccountId != null)
        'counterpart_account_id': counterpartAccountId,
      if (status != null) 'status': status,
      if (rawType != null) 'raw_type': rawType,
      if (note != null) 'note': note,
      if (tags != null) 'tags': tags,
      if (mainCategoryId != null) 'main_category_id': mainCategoryId,
      if (subCategoryId != null) 'sub_category_id': subCategoryId,
      if (methodId != null) 'method_id': methodId,
      if (purpose != null) 'purpose': purpose,
      if (counterparty != null) 'counterparty': counterparty,
      if (excludedFromBaseline != null)
        'excluded_from_baseline': excludedFromBaseline,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TransactionsCompanion copyWith(
      {Value<int>? id,
      Value<String>? source,
      Value<String>? sourceTxnId,
      Value<String?>? merchantOrderId,
      Value<String>? rawHash,
      Value<DateTime>? occurredAt,
      Value<DateTime?>? postedAt,
      Value<String>? direction,
      Value<int>? amountCents,
      Value<String>? currency,
      Value<String>? merchant,
      Value<String>? productDesc,
      Value<String?>? paymentMethod,
      Value<String?>? cardTail,
      Value<bool>? isHuabei,
      Value<String?>? walletId,
      Value<String?>? categoryId,
      Value<String?>? accountId,
      Value<String?>? counterpartAccountId,
      Value<String>? status,
      Value<String?>? rawType,
      Value<String?>? note,
      Value<String?>? tags,
      Value<String?>? mainCategoryId,
      Value<String?>? subCategoryId,
      Value<String?>? methodId,
      Value<String?>? purpose,
      Value<String?>? counterparty,
      Value<bool>? excludedFromBaseline,
      Value<DateTime>? createdAt}) {
    return TransactionsCompanion(
      id: id ?? this.id,
      source: source ?? this.source,
      sourceTxnId: sourceTxnId ?? this.sourceTxnId,
      merchantOrderId: merchantOrderId ?? this.merchantOrderId,
      rawHash: rawHash ?? this.rawHash,
      occurredAt: occurredAt ?? this.occurredAt,
      postedAt: postedAt ?? this.postedAt,
      direction: direction ?? this.direction,
      amountCents: amountCents ?? this.amountCents,
      currency: currency ?? this.currency,
      merchant: merchant ?? this.merchant,
      productDesc: productDesc ?? this.productDesc,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      cardTail: cardTail ?? this.cardTail,
      isHuabei: isHuabei ?? this.isHuabei,
      walletId: walletId ?? this.walletId,
      categoryId: categoryId ?? this.categoryId,
      accountId: accountId ?? this.accountId,
      counterpartAccountId: counterpartAccountId ?? this.counterpartAccountId,
      status: status ?? this.status,
      rawType: rawType ?? this.rawType,
      note: note ?? this.note,
      tags: tags ?? this.tags,
      mainCategoryId: mainCategoryId ?? this.mainCategoryId,
      subCategoryId: subCategoryId ?? this.subCategoryId,
      methodId: methodId ?? this.methodId,
      purpose: purpose ?? this.purpose,
      counterparty: counterparty ?? this.counterparty,
      excludedFromBaseline: excludedFromBaseline ?? this.excludedFromBaseline,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (sourceTxnId.present) {
      map['source_txn_id'] = Variable<String>(sourceTxnId.value);
    }
    if (merchantOrderId.present) {
      map['merchant_order_id'] = Variable<String>(merchantOrderId.value);
    }
    if (rawHash.present) {
      map['raw_hash'] = Variable<String>(rawHash.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (postedAt.present) {
      map['posted_at'] = Variable<DateTime>(postedAt.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (merchant.present) {
      map['merchant'] = Variable<String>(merchant.value);
    }
    if (productDesc.present) {
      map['product_desc'] = Variable<String>(productDesc.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (cardTail.present) {
      map['card_tail'] = Variable<String>(cardTail.value);
    }
    if (isHuabei.present) {
      map['is_huabei'] = Variable<bool>(isHuabei.value);
    }
    if (walletId.present) {
      map['wallet_id'] = Variable<String>(walletId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (counterpartAccountId.present) {
      map['counterpart_account_id'] =
          Variable<String>(counterpartAccountId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rawType.present) {
      map['raw_type'] = Variable<String>(rawType.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(tags.value);
    }
    if (mainCategoryId.present) {
      map['main_category_id'] = Variable<String>(mainCategoryId.value);
    }
    if (subCategoryId.present) {
      map['sub_category_id'] = Variable<String>(subCategoryId.value);
    }
    if (methodId.present) {
      map['method_id'] = Variable<String>(methodId.value);
    }
    if (purpose.present) {
      map['purpose'] = Variable<String>(purpose.value);
    }
    if (counterparty.present) {
      map['counterparty'] = Variable<String>(counterparty.value);
    }
    if (excludedFromBaseline.present) {
      map['excluded_from_baseline'] =
          Variable<bool>(excludedFromBaseline.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('sourceTxnId: $sourceTxnId, ')
          ..write('merchantOrderId: $merchantOrderId, ')
          ..write('rawHash: $rawHash, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('postedAt: $postedAt, ')
          ..write('direction: $direction, ')
          ..write('amountCents: $amountCents, ')
          ..write('currency: $currency, ')
          ..write('merchant: $merchant, ')
          ..write('productDesc: $productDesc, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('cardTail: $cardTail, ')
          ..write('isHuabei: $isHuabei, ')
          ..write('walletId: $walletId, ')
          ..write('categoryId: $categoryId, ')
          ..write('accountId: $accountId, ')
          ..write('counterpartAccountId: $counterpartAccountId, ')
          ..write('status: $status, ')
          ..write('rawType: $rawType, ')
          ..write('note: $note, ')
          ..write('tags: $tags, ')
          ..write('mainCategoryId: $mainCategoryId, ')
          ..write('subCategoryId: $subCategoryId, ')
          ..write('methodId: $methodId, ')
          ..write('purpose: $purpose, ')
          ..write('counterparty: $counterparty, ')
          ..write('excludedFromBaseline: $excludedFromBaseline, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AccountsTable extends Accounts with TableInfo<$AccountsTable, Account> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cardTailMeta =
      const VerificationMeta('cardTail');
  @override
  late final GeneratedColumn<String> cardTail = GeneratedColumn<String>(
      'card_tail', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _creditLimitCentsMeta =
      const VerificationMeta('creditLimitCents');
  @override
  late final GeneratedColumn<int> creditLimitCents = GeneratedColumn<int>(
      'credit_limit_cents', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _billDayMeta =
      const VerificationMeta('billDay');
  @override
  late final GeneratedColumn<int> billDay = GeneratedColumn<int>(
      'bill_day', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _repaymentDayMeta =
      const VerificationMeta('repaymentDay');
  @override
  late final GeneratedColumn<int> repaymentDay = GeneratedColumn<int>(
      'repayment_day', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(8));
  static const VerificationMeta _cycleStartDayMeta =
      const VerificationMeta('cycleStartDay');
  @override
  late final GeneratedColumn<int> cycleStartDay = GeneratedColumn<int>(
      'cycle_start_day', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _cycleEndDayMeta =
      const VerificationMeta('cycleEndDay');
  @override
  late final GeneratedColumn<int> cycleEndDay = GeneratedColumn<int>(
      'cycle_end_day', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(30));
  static const VerificationMeta _lastDayPolicyMeta =
      const VerificationMeta('lastDayPolicy');
  @override
  late final GeneratedColumn<String> lastDayPolicy = GeneratedColumn<String>(
      'last_day_policy', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('nextCycle'));
  static const VerificationMeta _balanceCentsMeta =
      const VerificationMeta('balanceCents');
  @override
  late final GeneratedColumn<int> balanceCents = GeneratedColumn<int>(
      'balance_cents', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        type,
        cardTail,
        creditLimitCents,
        billDay,
        repaymentDay,
        cycleStartDay,
        cycleEndDay,
        lastDayPolicy,
        balanceCents
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts';
  @override
  VerificationContext validateIntegrity(Insertable<Account> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('card_tail')) {
      context.handle(_cardTailMeta,
          cardTail.isAcceptableOrUnknown(data['card_tail']!, _cardTailMeta));
    }
    if (data.containsKey('credit_limit_cents')) {
      context.handle(
          _creditLimitCentsMeta,
          creditLimitCents.isAcceptableOrUnknown(
              data['credit_limit_cents']!, _creditLimitCentsMeta));
    }
    if (data.containsKey('bill_day')) {
      context.handle(_billDayMeta,
          billDay.isAcceptableOrUnknown(data['bill_day']!, _billDayMeta));
    }
    if (data.containsKey('repayment_day')) {
      context.handle(
          _repaymentDayMeta,
          repaymentDay.isAcceptableOrUnknown(
              data['repayment_day']!, _repaymentDayMeta));
    }
    if (data.containsKey('cycle_start_day')) {
      context.handle(
          _cycleStartDayMeta,
          cycleStartDay.isAcceptableOrUnknown(
              data['cycle_start_day']!, _cycleStartDayMeta));
    }
    if (data.containsKey('cycle_end_day')) {
      context.handle(
          _cycleEndDayMeta,
          cycleEndDay.isAcceptableOrUnknown(
              data['cycle_end_day']!, _cycleEndDayMeta));
    }
    if (data.containsKey('last_day_policy')) {
      context.handle(
          _lastDayPolicyMeta,
          lastDayPolicy.isAcceptableOrUnknown(
              data['last_day_policy']!, _lastDayPolicyMeta));
    }
    if (data.containsKey('balance_cents')) {
      context.handle(
          _balanceCentsMeta,
          balanceCents.isAcceptableOrUnknown(
              data['balance_cents']!, _balanceCentsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Account map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Account(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      cardTail: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}card_tail']),
      creditLimitCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}credit_limit_cents']),
      billDay: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}bill_day']),
      repaymentDay: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}repayment_day'])!,
      cycleStartDay: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}cycle_start_day'])!,
      cycleEndDay: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}cycle_end_day'])!,
      lastDayPolicy: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}last_day_policy'])!,
      balanceCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}balance_cents'])!,
    );
  }

  @override
  $AccountsTable createAlias(String alias) {
    return $AccountsTable(attachedDatabase, alias);
  }
}

class Account extends DataClass implements Insertable<Account> {
  final String id;
  final String name;
  final String type;
  final String? cardTail;
  final int? creditLimitCents;
  final int? billDay;
  final int repaymentDay;
  final int cycleStartDay;
  final int cycleEndDay;
  final String lastDayPolicy;
  final int balanceCents;
  const Account(
      {required this.id,
      required this.name,
      required this.type,
      this.cardTail,
      this.creditLimitCents,
      this.billDay,
      required this.repaymentDay,
      required this.cycleStartDay,
      required this.cycleEndDay,
      required this.lastDayPolicy,
      required this.balanceCents});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || cardTail != null) {
      map['card_tail'] = Variable<String>(cardTail);
    }
    if (!nullToAbsent || creditLimitCents != null) {
      map['credit_limit_cents'] = Variable<int>(creditLimitCents);
    }
    if (!nullToAbsent || billDay != null) {
      map['bill_day'] = Variable<int>(billDay);
    }
    map['repayment_day'] = Variable<int>(repaymentDay);
    map['cycle_start_day'] = Variable<int>(cycleStartDay);
    map['cycle_end_day'] = Variable<int>(cycleEndDay);
    map['last_day_policy'] = Variable<String>(lastDayPolicy);
    map['balance_cents'] = Variable<int>(balanceCents);
    return map;
  }

  AccountsCompanion toCompanion(bool nullToAbsent) {
    return AccountsCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      cardTail: cardTail == null && nullToAbsent
          ? const Value.absent()
          : Value(cardTail),
      creditLimitCents: creditLimitCents == null && nullToAbsent
          ? const Value.absent()
          : Value(creditLimitCents),
      billDay: billDay == null && nullToAbsent
          ? const Value.absent()
          : Value(billDay),
      repaymentDay: Value(repaymentDay),
      cycleStartDay: Value(cycleStartDay),
      cycleEndDay: Value(cycleEndDay),
      lastDayPolicy: Value(lastDayPolicy),
      balanceCents: Value(balanceCents),
    );
  }

  factory Account.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Account(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      cardTail: serializer.fromJson<String?>(json['cardTail']),
      creditLimitCents: serializer.fromJson<int?>(json['creditLimitCents']),
      billDay: serializer.fromJson<int?>(json['billDay']),
      repaymentDay: serializer.fromJson<int>(json['repaymentDay']),
      cycleStartDay: serializer.fromJson<int>(json['cycleStartDay']),
      cycleEndDay: serializer.fromJson<int>(json['cycleEndDay']),
      lastDayPolicy: serializer.fromJson<String>(json['lastDayPolicy']),
      balanceCents: serializer.fromJson<int>(json['balanceCents']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'cardTail': serializer.toJson<String?>(cardTail),
      'creditLimitCents': serializer.toJson<int?>(creditLimitCents),
      'billDay': serializer.toJson<int?>(billDay),
      'repaymentDay': serializer.toJson<int>(repaymentDay),
      'cycleStartDay': serializer.toJson<int>(cycleStartDay),
      'cycleEndDay': serializer.toJson<int>(cycleEndDay),
      'lastDayPolicy': serializer.toJson<String>(lastDayPolicy),
      'balanceCents': serializer.toJson<int>(balanceCents),
    };
  }

  Account copyWith(
          {String? id,
          String? name,
          String? type,
          Value<String?> cardTail = const Value.absent(),
          Value<int?> creditLimitCents = const Value.absent(),
          Value<int?> billDay = const Value.absent(),
          int? repaymentDay,
          int? cycleStartDay,
          int? cycleEndDay,
          String? lastDayPolicy,
          int? balanceCents}) =>
      Account(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        cardTail: cardTail.present ? cardTail.value : this.cardTail,
        creditLimitCents: creditLimitCents.present
            ? creditLimitCents.value
            : this.creditLimitCents,
        billDay: billDay.present ? billDay.value : this.billDay,
        repaymentDay: repaymentDay ?? this.repaymentDay,
        cycleStartDay: cycleStartDay ?? this.cycleStartDay,
        cycleEndDay: cycleEndDay ?? this.cycleEndDay,
        lastDayPolicy: lastDayPolicy ?? this.lastDayPolicy,
        balanceCents: balanceCents ?? this.balanceCents,
      );
  Account copyWithCompanion(AccountsCompanion data) {
    return Account(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      cardTail: data.cardTail.present ? data.cardTail.value : this.cardTail,
      creditLimitCents: data.creditLimitCents.present
          ? data.creditLimitCents.value
          : this.creditLimitCents,
      billDay: data.billDay.present ? data.billDay.value : this.billDay,
      repaymentDay: data.repaymentDay.present
          ? data.repaymentDay.value
          : this.repaymentDay,
      cycleStartDay: data.cycleStartDay.present
          ? data.cycleStartDay.value
          : this.cycleStartDay,
      cycleEndDay:
          data.cycleEndDay.present ? data.cycleEndDay.value : this.cycleEndDay,
      lastDayPolicy: data.lastDayPolicy.present
          ? data.lastDayPolicy.value
          : this.lastDayPolicy,
      balanceCents: data.balanceCents.present
          ? data.balanceCents.value
          : this.balanceCents,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Account(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('cardTail: $cardTail, ')
          ..write('creditLimitCents: $creditLimitCents, ')
          ..write('billDay: $billDay, ')
          ..write('repaymentDay: $repaymentDay, ')
          ..write('cycleStartDay: $cycleStartDay, ')
          ..write('cycleEndDay: $cycleEndDay, ')
          ..write('lastDayPolicy: $lastDayPolicy, ')
          ..write('balanceCents: $balanceCents')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      type,
      cardTail,
      creditLimitCents,
      billDay,
      repaymentDay,
      cycleStartDay,
      cycleEndDay,
      lastDayPolicy,
      balanceCents);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Account &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.cardTail == this.cardTail &&
          other.creditLimitCents == this.creditLimitCents &&
          other.billDay == this.billDay &&
          other.repaymentDay == this.repaymentDay &&
          other.cycleStartDay == this.cycleStartDay &&
          other.cycleEndDay == this.cycleEndDay &&
          other.lastDayPolicy == this.lastDayPolicy &&
          other.balanceCents == this.balanceCents);
}

class AccountsCompanion extends UpdateCompanion<Account> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String?> cardTail;
  final Value<int?> creditLimitCents;
  final Value<int?> billDay;
  final Value<int> repaymentDay;
  final Value<int> cycleStartDay;
  final Value<int> cycleEndDay;
  final Value<String> lastDayPolicy;
  final Value<int> balanceCents;
  final Value<int> rowid;
  const AccountsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.cardTail = const Value.absent(),
    this.creditLimitCents = const Value.absent(),
    this.billDay = const Value.absent(),
    this.repaymentDay = const Value.absent(),
    this.cycleStartDay = const Value.absent(),
    this.cycleEndDay = const Value.absent(),
    this.lastDayPolicy = const Value.absent(),
    this.balanceCents = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountsCompanion.insert({
    required String id,
    required String name,
    required String type,
    this.cardTail = const Value.absent(),
    this.creditLimitCents = const Value.absent(),
    this.billDay = const Value.absent(),
    this.repaymentDay = const Value.absent(),
    this.cycleStartDay = const Value.absent(),
    this.cycleEndDay = const Value.absent(),
    this.lastDayPolicy = const Value.absent(),
    this.balanceCents = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        type = Value(type);
  static Insertable<Account> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? cardTail,
    Expression<int>? creditLimitCents,
    Expression<int>? billDay,
    Expression<int>? repaymentDay,
    Expression<int>? cycleStartDay,
    Expression<int>? cycleEndDay,
    Expression<String>? lastDayPolicy,
    Expression<int>? balanceCents,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (cardTail != null) 'card_tail': cardTail,
      if (creditLimitCents != null) 'credit_limit_cents': creditLimitCents,
      if (billDay != null) 'bill_day': billDay,
      if (repaymentDay != null) 'repayment_day': repaymentDay,
      if (cycleStartDay != null) 'cycle_start_day': cycleStartDay,
      if (cycleEndDay != null) 'cycle_end_day': cycleEndDay,
      if (lastDayPolicy != null) 'last_day_policy': lastDayPolicy,
      if (balanceCents != null) 'balance_cents': balanceCents,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? type,
      Value<String?>? cardTail,
      Value<int?>? creditLimitCents,
      Value<int?>? billDay,
      Value<int>? repaymentDay,
      Value<int>? cycleStartDay,
      Value<int>? cycleEndDay,
      Value<String>? lastDayPolicy,
      Value<int>? balanceCents,
      Value<int>? rowid}) {
    return AccountsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      cardTail: cardTail ?? this.cardTail,
      creditLimitCents: creditLimitCents ?? this.creditLimitCents,
      billDay: billDay ?? this.billDay,
      repaymentDay: repaymentDay ?? this.repaymentDay,
      cycleStartDay: cycleStartDay ?? this.cycleStartDay,
      cycleEndDay: cycleEndDay ?? this.cycleEndDay,
      lastDayPolicy: lastDayPolicy ?? this.lastDayPolicy,
      balanceCents: balanceCents ?? this.balanceCents,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (cardTail.present) {
      map['card_tail'] = Variable<String>(cardTail.value);
    }
    if (creditLimitCents.present) {
      map['credit_limit_cents'] = Variable<int>(creditLimitCents.value);
    }
    if (billDay.present) {
      map['bill_day'] = Variable<int>(billDay.value);
    }
    if (repaymentDay.present) {
      map['repayment_day'] = Variable<int>(repaymentDay.value);
    }
    if (cycleStartDay.present) {
      map['cycle_start_day'] = Variable<int>(cycleStartDay.value);
    }
    if (cycleEndDay.present) {
      map['cycle_end_day'] = Variable<int>(cycleEndDay.value);
    }
    if (lastDayPolicy.present) {
      map['last_day_policy'] = Variable<String>(lastDayPolicy.value);
    }
    if (balanceCents.present) {
      map['balance_cents'] = Variable<int>(balanceCents.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('cardTail: $cardTail, ')
          ..write('creditLimitCents: $creditLimitCents, ')
          ..write('billDay: $billDay, ')
          ..write('repaymentDay: $repaymentDay, ')
          ..write('cycleStartDay: $cycleStartDay, ')
          ..write('cycleEndDay: $cycleEndDay, ')
          ..write('lastDayPolicy: $lastDayPolicy, ')
          ..write('balanceCents: $balanceCents, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WalletsTable extends Wallets with TableInfo<$WalletsTable, Wallet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WalletsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _monthlyQuotaCentsMeta =
      const VerificationMeta('monthlyQuotaCents');
  @override
  late final GeneratedColumn<int> monthlyQuotaCents = GeneratedColumn<int>(
      'monthly_quota_cents', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _carryOverMeta =
      const VerificationMeta('carryOver');
  @override
  late final GeneratedColumn<bool> carryOver = GeneratedColumn<bool>(
      'carry_over', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("carry_over" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, monthlyQuotaCents, carryOver];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wallets';
  @override
  VerificationContext validateIntegrity(Insertable<Wallet> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('monthly_quota_cents')) {
      context.handle(
          _monthlyQuotaCentsMeta,
          monthlyQuotaCents.isAcceptableOrUnknown(
              data['monthly_quota_cents']!, _monthlyQuotaCentsMeta));
    }
    if (data.containsKey('carry_over')) {
      context.handle(_carryOverMeta,
          carryOver.isAcceptableOrUnknown(data['carry_over']!, _carryOverMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Wallet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Wallet(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      monthlyQuotaCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}monthly_quota_cents'])!,
      carryOver: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}carry_over'])!,
    );
  }

  @override
  $WalletsTable createAlias(String alias) {
    return $WalletsTable(attachedDatabase, alias);
  }
}

class Wallet extends DataClass implements Insertable<Wallet> {
  final String id;
  final String name;
  final int monthlyQuotaCents;
  final bool carryOver;
  const Wallet(
      {required this.id,
      required this.name,
      required this.monthlyQuotaCents,
      required this.carryOver});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['monthly_quota_cents'] = Variable<int>(monthlyQuotaCents);
    map['carry_over'] = Variable<bool>(carryOver);
    return map;
  }

  WalletsCompanion toCompanion(bool nullToAbsent) {
    return WalletsCompanion(
      id: Value(id),
      name: Value(name),
      monthlyQuotaCents: Value(monthlyQuotaCents),
      carryOver: Value(carryOver),
    );
  }

  factory Wallet.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Wallet(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      monthlyQuotaCents: serializer.fromJson<int>(json['monthlyQuotaCents']),
      carryOver: serializer.fromJson<bool>(json['carryOver']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'monthlyQuotaCents': serializer.toJson<int>(monthlyQuotaCents),
      'carryOver': serializer.toJson<bool>(carryOver),
    };
  }

  Wallet copyWith(
          {String? id,
          String? name,
          int? monthlyQuotaCents,
          bool? carryOver}) =>
      Wallet(
        id: id ?? this.id,
        name: name ?? this.name,
        monthlyQuotaCents: monthlyQuotaCents ?? this.monthlyQuotaCents,
        carryOver: carryOver ?? this.carryOver,
      );
  Wallet copyWithCompanion(WalletsCompanion data) {
    return Wallet(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      monthlyQuotaCents: data.monthlyQuotaCents.present
          ? data.monthlyQuotaCents.value
          : this.monthlyQuotaCents,
      carryOver: data.carryOver.present ? data.carryOver.value : this.carryOver,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Wallet(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('monthlyQuotaCents: $monthlyQuotaCents, ')
          ..write('carryOver: $carryOver')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, monthlyQuotaCents, carryOver);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Wallet &&
          other.id == this.id &&
          other.name == this.name &&
          other.monthlyQuotaCents == this.monthlyQuotaCents &&
          other.carryOver == this.carryOver);
}

class WalletsCompanion extends UpdateCompanion<Wallet> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> monthlyQuotaCents;
  final Value<bool> carryOver;
  final Value<int> rowid;
  const WalletsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.monthlyQuotaCents = const Value.absent(),
    this.carryOver = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WalletsCompanion.insert({
    required String id,
    required String name,
    this.monthlyQuotaCents = const Value.absent(),
    this.carryOver = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name);
  static Insertable<Wallet> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? monthlyQuotaCents,
    Expression<bool>? carryOver,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (monthlyQuotaCents != null) 'monthly_quota_cents': monthlyQuotaCents,
      if (carryOver != null) 'carry_over': carryOver,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WalletsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<int>? monthlyQuotaCents,
      Value<bool>? carryOver,
      Value<int>? rowid}) {
    return WalletsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      monthlyQuotaCents: monthlyQuotaCents ?? this.monthlyQuotaCents,
      carryOver: carryOver ?? this.carryOver,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (monthlyQuotaCents.present) {
      map['monthly_quota_cents'] = Variable<int>(monthlyQuotaCents.value);
    }
    if (carryOver.present) {
      map['carry_over'] = Variable<bool>(carryOver.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WalletsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('monthlyQuotaCents: $monthlyQuotaCents, ')
          ..write('carryOver: $carryOver, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _walletIdMeta =
      const VerificationMeta('walletId');
  @override
  late final GeneratedColumn<String> walletId = GeneratedColumn<String>(
      'wallet_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _parentIdMeta =
      const VerificationMeta('parentId');
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
      'parent_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, walletId, name, parentId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(Insertable<Category> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('wallet_id')) {
      context.handle(_walletIdMeta,
          walletId.isAcceptableOrUnknown(data['wallet_id']!, _walletIdMeta));
    } else if (isInserting) {
      context.missing(_walletIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(_parentIdMeta,
          parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      walletId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}wallet_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      parentId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}parent_id']),
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final String id;
  final String walletId;
  final String name;
  final String? parentId;
  const Category(
      {required this.id,
      required this.walletId,
      required this.name,
      this.parentId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['wallet_id'] = Variable<String>(walletId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      walletId: Value(walletId),
      name: Value(name),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
    );
  }

  factory Category.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<String>(json['id']),
      walletId: serializer.fromJson<String>(json['walletId']),
      name: serializer.fromJson<String>(json['name']),
      parentId: serializer.fromJson<String?>(json['parentId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'walletId': serializer.toJson<String>(walletId),
      'name': serializer.toJson<String>(name),
      'parentId': serializer.toJson<String?>(parentId),
    };
  }

  Category copyWith(
          {String? id,
          String? walletId,
          String? name,
          Value<String?> parentId = const Value.absent()}) =>
      Category(
        id: id ?? this.id,
        walletId: walletId ?? this.walletId,
        name: name ?? this.name,
        parentId: parentId.present ? parentId.value : this.parentId,
      );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      walletId: data.walletId.present ? data.walletId.value : this.walletId,
      name: data.name.present ? data.name.value : this.name,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('walletId: $walletId, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, walletId, name, parentId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.walletId == this.walletId &&
          other.name == this.name &&
          other.parentId == this.parentId);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<String> id;
  final Value<String> walletId;
  final Value<String> name;
  final Value<String?> parentId;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.walletId = const Value.absent(),
    this.name = const Value.absent(),
    this.parentId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    required String id,
    required String walletId,
    required String name,
    this.parentId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        walletId = Value(walletId),
        name = Value(name);
  static Insertable<Category> custom({
    Expression<String>? id,
    Expression<String>? walletId,
    Expression<String>? name,
    Expression<String>? parentId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (walletId != null) 'wallet_id': walletId,
      if (name != null) 'name': name,
      if (parentId != null) 'parent_id': parentId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? walletId,
      Value<String>? name,
      Value<String?>? parentId,
      Value<int>? rowid}) {
    return CategoriesCompanion(
      id: id ?? this.id,
      walletId: walletId ?? this.walletId,
      name: name ?? this.name,
      parentId: parentId ?? this.parentId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (walletId.present) {
      map['wallet_id'] = Variable<String>(walletId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('walletId: $walletId, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoryDimTable extends CategoryDim
    with TableInfo<$CategoryDimTable, CategoryDimData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoryDimTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _layerMeta = const VerificationMeta('layer');
  @override
  late final GeneratedColumn<String> layer = GeneratedColumn<String>(
      'layer', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _directionMeta =
      const VerificationMeta('direction');
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
      'direction', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _colorValueMeta =
      const VerificationMeta('colorValue');
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
      'color_value', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0xFF9AA3AE));
  static const VerificationMeta _isBuiltinMeta =
      const VerificationMeta('isBuiltin');
  @override
  late final GeneratedColumn<bool> isBuiltin = GeneratedColumn<bool>(
      'is_builtin', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_builtin" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, layer, direction, name, sortOrder, colorValue, isBuiltin];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'category_dim';
  @override
  VerificationContext validateIntegrity(Insertable<CategoryDimData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('layer')) {
      context.handle(
          _layerMeta, layer.isAcceptableOrUnknown(data['layer']!, _layerMeta));
    } else if (isInserting) {
      context.missing(_layerMeta);
    }
    if (data.containsKey('direction')) {
      context.handle(_directionMeta,
          direction.isAcceptableOrUnknown(data['direction']!, _directionMeta));
    } else if (isInserting) {
      context.missing(_directionMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    if (data.containsKey('color_value')) {
      context.handle(
          _colorValueMeta,
          colorValue.isAcceptableOrUnknown(
              data['color_value']!, _colorValueMeta));
    }
    if (data.containsKey('is_builtin')) {
      context.handle(_isBuiltinMeta,
          isBuiltin.isAcceptableOrUnknown(data['is_builtin']!, _isBuiltinMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoryDimData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryDimData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      layer: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}layer'])!,
      direction: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}direction'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
      colorValue: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color_value'])!,
      isBuiltin: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_builtin'])!,
    );
  }

  @override
  $CategoryDimTable createAlias(String alias) {
    return $CategoryDimTable(attachedDatabase, alias);
  }
}

class CategoryDimData extends DataClass implements Insertable<CategoryDimData> {
  final String id;
  final String layer;
  final String direction;
  final String name;
  final int sortOrder;
  final int colorValue;
  final bool isBuiltin;
  const CategoryDimData(
      {required this.id,
      required this.layer,
      required this.direction,
      required this.name,
      required this.sortOrder,
      required this.colorValue,
      required this.isBuiltin});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['layer'] = Variable<String>(layer);
    map['direction'] = Variable<String>(direction);
    map['name'] = Variable<String>(name);
    map['sort_order'] = Variable<int>(sortOrder);
    map['color_value'] = Variable<int>(colorValue);
    map['is_builtin'] = Variable<bool>(isBuiltin);
    return map;
  }

  CategoryDimCompanion toCompanion(bool nullToAbsent) {
    return CategoryDimCompanion(
      id: Value(id),
      layer: Value(layer),
      direction: Value(direction),
      name: Value(name),
      sortOrder: Value(sortOrder),
      colorValue: Value(colorValue),
      isBuiltin: Value(isBuiltin),
    );
  }

  factory CategoryDimData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryDimData(
      id: serializer.fromJson<String>(json['id']),
      layer: serializer.fromJson<String>(json['layer']),
      direction: serializer.fromJson<String>(json['direction']),
      name: serializer.fromJson<String>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      isBuiltin: serializer.fromJson<bool>(json['isBuiltin']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'layer': serializer.toJson<String>(layer),
      'direction': serializer.toJson<String>(direction),
      'name': serializer.toJson<String>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'colorValue': serializer.toJson<int>(colorValue),
      'isBuiltin': serializer.toJson<bool>(isBuiltin),
    };
  }

  CategoryDimData copyWith(
          {String? id,
          String? layer,
          String? direction,
          String? name,
          int? sortOrder,
          int? colorValue,
          bool? isBuiltin}) =>
      CategoryDimData(
        id: id ?? this.id,
        layer: layer ?? this.layer,
        direction: direction ?? this.direction,
        name: name ?? this.name,
        sortOrder: sortOrder ?? this.sortOrder,
        colorValue: colorValue ?? this.colorValue,
        isBuiltin: isBuiltin ?? this.isBuiltin,
      );
  CategoryDimData copyWithCompanion(CategoryDimCompanion data) {
    return CategoryDimData(
      id: data.id.present ? data.id.value : this.id,
      layer: data.layer.present ? data.layer.value : this.layer,
      direction: data.direction.present ? data.direction.value : this.direction,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      colorValue:
          data.colorValue.present ? data.colorValue.value : this.colorValue,
      isBuiltin: data.isBuiltin.present ? data.isBuiltin.value : this.isBuiltin,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryDimData(')
          ..write('id: $id, ')
          ..write('layer: $layer, ')
          ..write('direction: $direction, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('colorValue: $colorValue, ')
          ..write('isBuiltin: $isBuiltin')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, layer, direction, name, sortOrder, colorValue, isBuiltin);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryDimData &&
          other.id == this.id &&
          other.layer == this.layer &&
          other.direction == this.direction &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder &&
          other.colorValue == this.colorValue &&
          other.isBuiltin == this.isBuiltin);
}

class CategoryDimCompanion extends UpdateCompanion<CategoryDimData> {
  final Value<String> id;
  final Value<String> layer;
  final Value<String> direction;
  final Value<String> name;
  final Value<int> sortOrder;
  final Value<int> colorValue;
  final Value<bool> isBuiltin;
  final Value<int> rowid;
  const CategoryDimCompanion({
    this.id = const Value.absent(),
    this.layer = const Value.absent(),
    this.direction = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.isBuiltin = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoryDimCompanion.insert({
    required String id,
    required String layer,
    required String direction,
    required String name,
    this.sortOrder = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.isBuiltin = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        layer = Value(layer),
        direction = Value(direction),
        name = Value(name);
  static Insertable<CategoryDimData> custom({
    Expression<String>? id,
    Expression<String>? layer,
    Expression<String>? direction,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<int>? colorValue,
    Expression<bool>? isBuiltin,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (layer != null) 'layer': layer,
      if (direction != null) 'direction': direction,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (colorValue != null) 'color_value': colorValue,
      if (isBuiltin != null) 'is_builtin': isBuiltin,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoryDimCompanion copyWith(
      {Value<String>? id,
      Value<String>? layer,
      Value<String>? direction,
      Value<String>? name,
      Value<int>? sortOrder,
      Value<int>? colorValue,
      Value<bool>? isBuiltin,
      Value<int>? rowid}) {
    return CategoryDimCompanion(
      id: id ?? this.id,
      layer: layer ?? this.layer,
      direction: direction ?? this.direction,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      colorValue: colorValue ?? this.colorValue,
      isBuiltin: isBuiltin ?? this.isBuiltin,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (layer.present) {
      map['layer'] = Variable<String>(layer.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (isBuiltin.present) {
      map['is_builtin'] = Variable<bool>(isBuiltin.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoryDimCompanion(')
          ..write('id: $id, ')
          ..write('layer: $layer, ')
          ..write('direction: $direction, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('colorValue: $colorValue, ')
          ..write('isBuiltin: $isBuiltin, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DailyAggsTable extends DailyAggs
    with TableInfo<$DailyAggsTable, DailyAgg> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyAggsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
      'day', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _expenseCentsMeta =
      const VerificationMeta('expenseCents');
  @override
  late final GeneratedColumn<int> expenseCents = GeneratedColumn<int>(
      'expense_cents', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _incomeCentsMeta =
      const VerificationMeta('incomeCents');
  @override
  late final GeneratedColumn<int> incomeCents = GeneratedColumn<int>(
      'income_cents', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _txnCountMeta =
      const VerificationMeta('txnCount');
  @override
  late final GeneratedColumn<int> txnCount = GeneratedColumn<int>(
      'txn_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _markMeta = const VerificationMeta('mark');
  @override
  late final GeneratedColumn<String> mark = GeneratedColumn<String>(
      'mark', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('none'));
  static const VerificationMeta _redAlertSentMeta =
      const VerificationMeta('redAlertSent');
  @override
  late final GeneratedColumn<bool> redAlertSent = GeneratedColumn<bool>(
      'red_alert_sent', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("red_alert_sent" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [day, expenseCents, incomeCents, txnCount, mark, redAlertSent];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_aggs';
  @override
  VerificationContext validateIntegrity(Insertable<DailyAgg> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
          _dayMeta, day.isAcceptableOrUnknown(data['day']!, _dayMeta));
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('expense_cents')) {
      context.handle(
          _expenseCentsMeta,
          expenseCents.isAcceptableOrUnknown(
              data['expense_cents']!, _expenseCentsMeta));
    }
    if (data.containsKey('income_cents')) {
      context.handle(
          _incomeCentsMeta,
          incomeCents.isAcceptableOrUnknown(
              data['income_cents']!, _incomeCentsMeta));
    }
    if (data.containsKey('txn_count')) {
      context.handle(_txnCountMeta,
          txnCount.isAcceptableOrUnknown(data['txn_count']!, _txnCountMeta));
    }
    if (data.containsKey('mark')) {
      context.handle(
          _markMeta, mark.isAcceptableOrUnknown(data['mark']!, _markMeta));
    }
    if (data.containsKey('red_alert_sent')) {
      context.handle(
          _redAlertSentMeta,
          redAlertSent.isAcceptableOrUnknown(
              data['red_alert_sent']!, _redAlertSentMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day};
  @override
  DailyAgg map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyAgg(
      day: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}day'])!,
      expenseCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}expense_cents'])!,
      incomeCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}income_cents'])!,
      txnCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}txn_count'])!,
      mark: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mark'])!,
      redAlertSent: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}red_alert_sent'])!,
    );
  }

  @override
  $DailyAggsTable createAlias(String alias) {
    return $DailyAggsTable(attachedDatabase, alias);
  }
}

class DailyAgg extends DataClass implements Insertable<DailyAgg> {
  final String day;
  final int expenseCents;
  final int incomeCents;
  final int txnCount;
  final String mark;
  final bool redAlertSent;
  const DailyAgg(
      {required this.day,
      required this.expenseCents,
      required this.incomeCents,
      required this.txnCount,
      required this.mark,
      required this.redAlertSent});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<String>(day);
    map['expense_cents'] = Variable<int>(expenseCents);
    map['income_cents'] = Variable<int>(incomeCents);
    map['txn_count'] = Variable<int>(txnCount);
    map['mark'] = Variable<String>(mark);
    map['red_alert_sent'] = Variable<bool>(redAlertSent);
    return map;
  }

  DailyAggsCompanion toCompanion(bool nullToAbsent) {
    return DailyAggsCompanion(
      day: Value(day),
      expenseCents: Value(expenseCents),
      incomeCents: Value(incomeCents),
      txnCount: Value(txnCount),
      mark: Value(mark),
      redAlertSent: Value(redAlertSent),
    );
  }

  factory DailyAgg.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyAgg(
      day: serializer.fromJson<String>(json['day']),
      expenseCents: serializer.fromJson<int>(json['expenseCents']),
      incomeCents: serializer.fromJson<int>(json['incomeCents']),
      txnCount: serializer.fromJson<int>(json['txnCount']),
      mark: serializer.fromJson<String>(json['mark']),
      redAlertSent: serializer.fromJson<bool>(json['redAlertSent']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'day': serializer.toJson<String>(day),
      'expenseCents': serializer.toJson<int>(expenseCents),
      'incomeCents': serializer.toJson<int>(incomeCents),
      'txnCount': serializer.toJson<int>(txnCount),
      'mark': serializer.toJson<String>(mark),
      'redAlertSent': serializer.toJson<bool>(redAlertSent),
    };
  }

  DailyAgg copyWith(
          {String? day,
          int? expenseCents,
          int? incomeCents,
          int? txnCount,
          String? mark,
          bool? redAlertSent}) =>
      DailyAgg(
        day: day ?? this.day,
        expenseCents: expenseCents ?? this.expenseCents,
        incomeCents: incomeCents ?? this.incomeCents,
        txnCount: txnCount ?? this.txnCount,
        mark: mark ?? this.mark,
        redAlertSent: redAlertSent ?? this.redAlertSent,
      );
  DailyAgg copyWithCompanion(DailyAggsCompanion data) {
    return DailyAgg(
      day: data.day.present ? data.day.value : this.day,
      expenseCents: data.expenseCents.present
          ? data.expenseCents.value
          : this.expenseCents,
      incomeCents:
          data.incomeCents.present ? data.incomeCents.value : this.incomeCents,
      txnCount: data.txnCount.present ? data.txnCount.value : this.txnCount,
      mark: data.mark.present ? data.mark.value : this.mark,
      redAlertSent: data.redAlertSent.present
          ? data.redAlertSent.value
          : this.redAlertSent,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyAgg(')
          ..write('day: $day, ')
          ..write('expenseCents: $expenseCents, ')
          ..write('incomeCents: $incomeCents, ')
          ..write('txnCount: $txnCount, ')
          ..write('mark: $mark, ')
          ..write('redAlertSent: $redAlertSent')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(day, expenseCents, incomeCents, txnCount, mark, redAlertSent);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyAgg &&
          other.day == this.day &&
          other.expenseCents == this.expenseCents &&
          other.incomeCents == this.incomeCents &&
          other.txnCount == this.txnCount &&
          other.mark == this.mark &&
          other.redAlertSent == this.redAlertSent);
}

class DailyAggsCompanion extends UpdateCompanion<DailyAgg> {
  final Value<String> day;
  final Value<int> expenseCents;
  final Value<int> incomeCents;
  final Value<int> txnCount;
  final Value<String> mark;
  final Value<bool> redAlertSent;
  final Value<int> rowid;
  const DailyAggsCompanion({
    this.day = const Value.absent(),
    this.expenseCents = const Value.absent(),
    this.incomeCents = const Value.absent(),
    this.txnCount = const Value.absent(),
    this.mark = const Value.absent(),
    this.redAlertSent = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyAggsCompanion.insert({
    required String day,
    this.expenseCents = const Value.absent(),
    this.incomeCents = const Value.absent(),
    this.txnCount = const Value.absent(),
    this.mark = const Value.absent(),
    this.redAlertSent = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : day = Value(day);
  static Insertable<DailyAgg> custom({
    Expression<String>? day,
    Expression<int>? expenseCents,
    Expression<int>? incomeCents,
    Expression<int>? txnCount,
    Expression<String>? mark,
    Expression<bool>? redAlertSent,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (expenseCents != null) 'expense_cents': expenseCents,
      if (incomeCents != null) 'income_cents': incomeCents,
      if (txnCount != null) 'txn_count': txnCount,
      if (mark != null) 'mark': mark,
      if (redAlertSent != null) 'red_alert_sent': redAlertSent,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyAggsCompanion copyWith(
      {Value<String>? day,
      Value<int>? expenseCents,
      Value<int>? incomeCents,
      Value<int>? txnCount,
      Value<String>? mark,
      Value<bool>? redAlertSent,
      Value<int>? rowid}) {
    return DailyAggsCompanion(
      day: day ?? this.day,
      expenseCents: expenseCents ?? this.expenseCents,
      incomeCents: incomeCents ?? this.incomeCents,
      txnCount: txnCount ?? this.txnCount,
      mark: mark ?? this.mark,
      redAlertSent: redAlertSent ?? this.redAlertSent,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (expenseCents.present) {
      map['expense_cents'] = Variable<int>(expenseCents.value);
    }
    if (incomeCents.present) {
      map['income_cents'] = Variable<int>(incomeCents.value);
    }
    if (txnCount.present) {
      map['txn_count'] = Variable<int>(txnCount.value);
    }
    if (mark.present) {
      map['mark'] = Variable<String>(mark.value);
    }
    if (redAlertSent.present) {
      map['red_alert_sent'] = Variable<bool>(redAlertSent.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyAggsCompanion(')
          ..write('day: $day, ')
          ..write('expenseCents: $expenseCents, ')
          ..write('incomeCents: $incomeCents, ')
          ..write('txnCount: $txnCount, ')
          ..write('mark: $mark, ')
          ..write('redAlertSent: $redAlertSent, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GoalsTable extends Goals with TableInfo<$GoalsTable, Goal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetCentsMeta =
      const VerificationMeta('targetCents');
  @override
  late final GeneratedColumn<int> targetCents = GeneratedColumn<int>(
      'target_cents', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _savedCentsMeta =
      const VerificationMeta('savedCents');
  @override
  late final GeneratedColumn<int> savedCents = GeneratedColumn<int>(
      'saved_cents', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _deadlineMeta =
      const VerificationMeta('deadline');
  @override
  late final GeneratedColumn<DateTime> deadline = GeneratedColumn<DateTime>(
      'deadline', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _coverAssetMeta =
      const VerificationMeta('coverAsset');
  @override
  late final GeneratedColumn<String> coverAsset = GeneratedColumn<String>(
      'cover_asset', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, targetCents, savedCents, deadline, coverAsset];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goals';
  @override
  VerificationContext validateIntegrity(Insertable<Goal> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('target_cents')) {
      context.handle(
          _targetCentsMeta,
          targetCents.isAcceptableOrUnknown(
              data['target_cents']!, _targetCentsMeta));
    }
    if (data.containsKey('saved_cents')) {
      context.handle(
          _savedCentsMeta,
          savedCents.isAcceptableOrUnknown(
              data['saved_cents']!, _savedCentsMeta));
    }
    if (data.containsKey('deadline')) {
      context.handle(_deadlineMeta,
          deadline.isAcceptableOrUnknown(data['deadline']!, _deadlineMeta));
    }
    if (data.containsKey('cover_asset')) {
      context.handle(
          _coverAssetMeta,
          coverAsset.isAcceptableOrUnknown(
              data['cover_asset']!, _coverAssetMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Goal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Goal(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      targetCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_cents']),
      savedCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}saved_cents'])!,
      deadline: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deadline']),
      coverAsset: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cover_asset']),
    );
  }

  @override
  $GoalsTable createAlias(String alias) {
    return $GoalsTable(attachedDatabase, alias);
  }
}

class Goal extends DataClass implements Insertable<Goal> {
  final String id;
  final String name;

  /// 改版 v3：目标金额可空（纯存钱罐，不显示进度条 / 百分比）。
  final int? targetCents;
  final int savedCents;
  final DateTime? deadline;
  final String? coverAsset;
  const Goal(
      {required this.id,
      required this.name,
      this.targetCents,
      required this.savedCents,
      this.deadline,
      this.coverAsset});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || targetCents != null) {
      map['target_cents'] = Variable<int>(targetCents);
    }
    map['saved_cents'] = Variable<int>(savedCents);
    if (!nullToAbsent || deadline != null) {
      map['deadline'] = Variable<DateTime>(deadline);
    }
    if (!nullToAbsent || coverAsset != null) {
      map['cover_asset'] = Variable<String>(coverAsset);
    }
    return map;
  }

  GoalsCompanion toCompanion(bool nullToAbsent) {
    return GoalsCompanion(
      id: Value(id),
      name: Value(name),
      targetCents: targetCents == null && nullToAbsent
          ? const Value.absent()
          : Value(targetCents),
      savedCents: Value(savedCents),
      deadline: deadline == null && nullToAbsent
          ? const Value.absent()
          : Value(deadline),
      coverAsset: coverAsset == null && nullToAbsent
          ? const Value.absent()
          : Value(coverAsset),
    );
  }

  factory Goal.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Goal(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      targetCents: serializer.fromJson<int?>(json['targetCents']),
      savedCents: serializer.fromJson<int>(json['savedCents']),
      deadline: serializer.fromJson<DateTime?>(json['deadline']),
      coverAsset: serializer.fromJson<String?>(json['coverAsset']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'targetCents': serializer.toJson<int?>(targetCents),
      'savedCents': serializer.toJson<int>(savedCents),
      'deadline': serializer.toJson<DateTime?>(deadline),
      'coverAsset': serializer.toJson<String?>(coverAsset),
    };
  }

  Goal copyWith(
          {String? id,
          String? name,
          Value<int?> targetCents = const Value.absent(),
          int? savedCents,
          Value<DateTime?> deadline = const Value.absent(),
          Value<String?> coverAsset = const Value.absent()}) =>
      Goal(
        id: id ?? this.id,
        name: name ?? this.name,
        targetCents: targetCents.present ? targetCents.value : this.targetCents,
        savedCents: savedCents ?? this.savedCents,
        deadline: deadline.present ? deadline.value : this.deadline,
        coverAsset: coverAsset.present ? coverAsset.value : this.coverAsset,
      );
  Goal copyWithCompanion(GoalsCompanion data) {
    return Goal(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      targetCents:
          data.targetCents.present ? data.targetCents.value : this.targetCents,
      savedCents:
          data.savedCents.present ? data.savedCents.value : this.savedCents,
      deadline: data.deadline.present ? data.deadline.value : this.deadline,
      coverAsset:
          data.coverAsset.present ? data.coverAsset.value : this.coverAsset,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Goal(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('targetCents: $targetCents, ')
          ..write('savedCents: $savedCents, ')
          ..write('deadline: $deadline, ')
          ..write('coverAsset: $coverAsset')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, targetCents, savedCents, deadline, coverAsset);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Goal &&
          other.id == this.id &&
          other.name == this.name &&
          other.targetCents == this.targetCents &&
          other.savedCents == this.savedCents &&
          other.deadline == this.deadline &&
          other.coverAsset == this.coverAsset);
}

class GoalsCompanion extends UpdateCompanion<Goal> {
  final Value<String> id;
  final Value<String> name;
  final Value<int?> targetCents;
  final Value<int> savedCents;
  final Value<DateTime?> deadline;
  final Value<String?> coverAsset;
  final Value<int> rowid;
  const GoalsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.targetCents = const Value.absent(),
    this.savedCents = const Value.absent(),
    this.deadline = const Value.absent(),
    this.coverAsset = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GoalsCompanion.insert({
    required String id,
    required String name,
    this.targetCents = const Value.absent(),
    this.savedCents = const Value.absent(),
    this.deadline = const Value.absent(),
    this.coverAsset = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name);
  static Insertable<Goal> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? targetCents,
    Expression<int>? savedCents,
    Expression<DateTime>? deadline,
    Expression<String>? coverAsset,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (targetCents != null) 'target_cents': targetCents,
      if (savedCents != null) 'saved_cents': savedCents,
      if (deadline != null) 'deadline': deadline,
      if (coverAsset != null) 'cover_asset': coverAsset,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GoalsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<int?>? targetCents,
      Value<int>? savedCents,
      Value<DateTime?>? deadline,
      Value<String?>? coverAsset,
      Value<int>? rowid}) {
    return GoalsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      targetCents: targetCents ?? this.targetCents,
      savedCents: savedCents ?? this.savedCents,
      deadline: deadline ?? this.deadline,
      coverAsset: coverAsset ?? this.coverAsset,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (targetCents.present) {
      map['target_cents'] = Variable<int>(targetCents.value);
    }
    if (savedCents.present) {
      map['saved_cents'] = Variable<int>(savedCents.value);
    }
    if (deadline.present) {
      map['deadline'] = Variable<DateTime>(deadline.value);
    }
    if (coverAsset.present) {
      map['cover_asset'] = Variable<String>(coverAsset.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('targetCents: $targetCents, ')
          ..write('savedCents: $savedCents, ')
          ..write('deadline: $deadline, ')
          ..write('coverAsset: $coverAsset, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoryRulesTable extends CategoryRules
    with TableInfo<$CategoryRulesTable, CategoryRule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoryRulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _keywordMeta =
      const VerificationMeta('keyword');
  @override
  late final GeneratedColumn<String> keyword = GeneratedColumn<String>(
      'keyword', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _walletIdMeta =
      const VerificationMeta('walletId');
  @override
  late final GeneratedColumn<String> walletId = GeneratedColumn<String>(
      'wallet_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
      'category_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _hitCountMeta =
      const VerificationMeta('hitCount');
  @override
  late final GeneratedColumn<int> hitCount = GeneratedColumn<int>(
      'hit_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, keyword, walletId, categoryId, hitCount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'category_rules';
  @override
  VerificationContext validateIntegrity(Insertable<CategoryRule> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('keyword')) {
      context.handle(_keywordMeta,
          keyword.isAcceptableOrUnknown(data['keyword']!, _keywordMeta));
    } else if (isInserting) {
      context.missing(_keywordMeta);
    }
    if (data.containsKey('wallet_id')) {
      context.handle(_walletIdMeta,
          walletId.isAcceptableOrUnknown(data['wallet_id']!, _walletIdMeta));
    } else if (isInserting) {
      context.missing(_walletIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('hit_count')) {
      context.handle(_hitCountMeta,
          hitCount.isAcceptableOrUnknown(data['hit_count']!, _hitCountMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoryRule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryRule(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      keyword: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}keyword'])!,
      walletId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}wallet_id'])!,
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category_id'])!,
      hitCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}hit_count'])!,
    );
  }

  @override
  $CategoryRulesTable createAlias(String alias) {
    return $CategoryRulesTable(attachedDatabase, alias);
  }
}

class CategoryRule extends DataClass implements Insertable<CategoryRule> {
  final int id;
  final String keyword;
  final String walletId;
  final String categoryId;
  final int hitCount;
  const CategoryRule(
      {required this.id,
      required this.keyword,
      required this.walletId,
      required this.categoryId,
      required this.hitCount});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['keyword'] = Variable<String>(keyword);
    map['wallet_id'] = Variable<String>(walletId);
    map['category_id'] = Variable<String>(categoryId);
    map['hit_count'] = Variable<int>(hitCount);
    return map;
  }

  CategoryRulesCompanion toCompanion(bool nullToAbsent) {
    return CategoryRulesCompanion(
      id: Value(id),
      keyword: Value(keyword),
      walletId: Value(walletId),
      categoryId: Value(categoryId),
      hitCount: Value(hitCount),
    );
  }

  factory CategoryRule.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryRule(
      id: serializer.fromJson<int>(json['id']),
      keyword: serializer.fromJson<String>(json['keyword']),
      walletId: serializer.fromJson<String>(json['walletId']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      hitCount: serializer.fromJson<int>(json['hitCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'keyword': serializer.toJson<String>(keyword),
      'walletId': serializer.toJson<String>(walletId),
      'categoryId': serializer.toJson<String>(categoryId),
      'hitCount': serializer.toJson<int>(hitCount),
    };
  }

  CategoryRule copyWith(
          {int? id,
          String? keyword,
          String? walletId,
          String? categoryId,
          int? hitCount}) =>
      CategoryRule(
        id: id ?? this.id,
        keyword: keyword ?? this.keyword,
        walletId: walletId ?? this.walletId,
        categoryId: categoryId ?? this.categoryId,
        hitCount: hitCount ?? this.hitCount,
      );
  CategoryRule copyWithCompanion(CategoryRulesCompanion data) {
    return CategoryRule(
      id: data.id.present ? data.id.value : this.id,
      keyword: data.keyword.present ? data.keyword.value : this.keyword,
      walletId: data.walletId.present ? data.walletId.value : this.walletId,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      hitCount: data.hitCount.present ? data.hitCount.value : this.hitCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryRule(')
          ..write('id: $id, ')
          ..write('keyword: $keyword, ')
          ..write('walletId: $walletId, ')
          ..write('categoryId: $categoryId, ')
          ..write('hitCount: $hitCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, keyword, walletId, categoryId, hitCount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryRule &&
          other.id == this.id &&
          other.keyword == this.keyword &&
          other.walletId == this.walletId &&
          other.categoryId == this.categoryId &&
          other.hitCount == this.hitCount);
}

class CategoryRulesCompanion extends UpdateCompanion<CategoryRule> {
  final Value<int> id;
  final Value<String> keyword;
  final Value<String> walletId;
  final Value<String> categoryId;
  final Value<int> hitCount;
  const CategoryRulesCompanion({
    this.id = const Value.absent(),
    this.keyword = const Value.absent(),
    this.walletId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.hitCount = const Value.absent(),
  });
  CategoryRulesCompanion.insert({
    this.id = const Value.absent(),
    required String keyword,
    required String walletId,
    required String categoryId,
    this.hitCount = const Value.absent(),
  })  : keyword = Value(keyword),
        walletId = Value(walletId),
        categoryId = Value(categoryId);
  static Insertable<CategoryRule> custom({
    Expression<int>? id,
    Expression<String>? keyword,
    Expression<String>? walletId,
    Expression<String>? categoryId,
    Expression<int>? hitCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (keyword != null) 'keyword': keyword,
      if (walletId != null) 'wallet_id': walletId,
      if (categoryId != null) 'category_id': categoryId,
      if (hitCount != null) 'hit_count': hitCount,
    });
  }

  CategoryRulesCompanion copyWith(
      {Value<int>? id,
      Value<String>? keyword,
      Value<String>? walletId,
      Value<String>? categoryId,
      Value<int>? hitCount}) {
    return CategoryRulesCompanion(
      id: id ?? this.id,
      keyword: keyword ?? this.keyword,
      walletId: walletId ?? this.walletId,
      categoryId: categoryId ?? this.categoryId,
      hitCount: hitCount ?? this.hitCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (keyword.present) {
      map['keyword'] = Variable<String>(keyword.value);
    }
    if (walletId.present) {
      map['wallet_id'] = Variable<String>(walletId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (hitCount.present) {
      map['hit_count'] = Variable<int>(hitCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoryRulesCompanion(')
          ..write('id: $id, ')
          ..write('keyword: $keyword, ')
          ..write('walletId: $walletId, ')
          ..write('categoryId: $categoryId, ')
          ..write('hitCount: $hitCount')
          ..write(')'))
        .toString();
  }
}

class $DayThresholdsTable extends DayThresholds
    with TableInfo<$DayThresholdsTable, DayThreshold> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DayThresholdsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _upperCentsMeta =
      const VerificationMeta('upperCents');
  @override
  late final GeneratedColumn<int> upperCents = GeneratedColumn<int>(
      'upper_cents', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lowerCentsMeta =
      const VerificationMeta('lowerCents');
  @override
  late final GeneratedColumn<int> lowerCents = GeneratedColumn<int>(
      'lower_cents', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, upperCents, lowerCents];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'day_thresholds';
  @override
  VerificationContext validateIntegrity(Insertable<DayThreshold> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('upper_cents')) {
      context.handle(
          _upperCentsMeta,
          upperCents.isAcceptableOrUnknown(
              data['upper_cents']!, _upperCentsMeta));
    }
    if (data.containsKey('lower_cents')) {
      context.handle(
          _lowerCentsMeta,
          lowerCents.isAcceptableOrUnknown(
              data['lower_cents']!, _lowerCentsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DayThreshold map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DayThreshold(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      upperCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}upper_cents']),
      lowerCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}lower_cents']),
    );
  }

  @override
  $DayThresholdsTable createAlias(String alias) {
    return $DayThresholdsTable(attachedDatabase, alias);
  }
}

class DayThreshold extends DataClass implements Insertable<DayThreshold> {
  final int id;
  final int? upperCents;
  final int? lowerCents;
  const DayThreshold({required this.id, this.upperCents, this.lowerCents});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || upperCents != null) {
      map['upper_cents'] = Variable<int>(upperCents);
    }
    if (!nullToAbsent || lowerCents != null) {
      map['lower_cents'] = Variable<int>(lowerCents);
    }
    return map;
  }

  DayThresholdsCompanion toCompanion(bool nullToAbsent) {
    return DayThresholdsCompanion(
      id: Value(id),
      upperCents: upperCents == null && nullToAbsent
          ? const Value.absent()
          : Value(upperCents),
      lowerCents: lowerCents == null && nullToAbsent
          ? const Value.absent()
          : Value(lowerCents),
    );
  }

  factory DayThreshold.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DayThreshold(
      id: serializer.fromJson<int>(json['id']),
      upperCents: serializer.fromJson<int?>(json['upperCents']),
      lowerCents: serializer.fromJson<int?>(json['lowerCents']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'upperCents': serializer.toJson<int?>(upperCents),
      'lowerCents': serializer.toJson<int?>(lowerCents),
    };
  }

  DayThreshold copyWith(
          {int? id,
          Value<int?> upperCents = const Value.absent(),
          Value<int?> lowerCents = const Value.absent()}) =>
      DayThreshold(
        id: id ?? this.id,
        upperCents: upperCents.present ? upperCents.value : this.upperCents,
        lowerCents: lowerCents.present ? lowerCents.value : this.lowerCents,
      );
  DayThreshold copyWithCompanion(DayThresholdsCompanion data) {
    return DayThreshold(
      id: data.id.present ? data.id.value : this.id,
      upperCents:
          data.upperCents.present ? data.upperCents.value : this.upperCents,
      lowerCents:
          data.lowerCents.present ? data.lowerCents.value : this.lowerCents,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DayThreshold(')
          ..write('id: $id, ')
          ..write('upperCents: $upperCents, ')
          ..write('lowerCents: $lowerCents')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, upperCents, lowerCents);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DayThreshold &&
          other.id == this.id &&
          other.upperCents == this.upperCents &&
          other.lowerCents == this.lowerCents);
}

class DayThresholdsCompanion extends UpdateCompanion<DayThreshold> {
  final Value<int> id;
  final Value<int?> upperCents;
  final Value<int?> lowerCents;
  const DayThresholdsCompanion({
    this.id = const Value.absent(),
    this.upperCents = const Value.absent(),
    this.lowerCents = const Value.absent(),
  });
  DayThresholdsCompanion.insert({
    this.id = const Value.absent(),
    this.upperCents = const Value.absent(),
    this.lowerCents = const Value.absent(),
  });
  static Insertable<DayThreshold> custom({
    Expression<int>? id,
    Expression<int>? upperCents,
    Expression<int>? lowerCents,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (upperCents != null) 'upper_cents': upperCents,
      if (lowerCents != null) 'lower_cents': lowerCents,
    });
  }

  DayThresholdsCompanion copyWith(
      {Value<int>? id, Value<int?>? upperCents, Value<int?>? lowerCents}) {
    return DayThresholdsCompanion(
      id: id ?? this.id,
      upperCents: upperCents ?? this.upperCents,
      lowerCents: lowerCents ?? this.lowerCents,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (upperCents.present) {
      map['upper_cents'] = Variable<int>(upperCents.value);
    }
    if (lowerCents.present) {
      map['lower_cents'] = Variable<int>(lowerCents.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DayThresholdsCompanion(')
          ..write('id: $id, ')
          ..write('upperCents: $upperCents, ')
          ..write('lowerCents: $lowerCents')
          ..write(')'))
        .toString();
  }
}

class $MonthlyBudgetsTable extends MonthlyBudgets
    with TableInfo<$MonthlyBudgetsTable, MonthlyBudget> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MonthlyBudgetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<String> month = GeneratedColumn<String>(
      'month', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _budgetCentsMeta =
      const VerificationMeta('budgetCents');
  @override
  late final GeneratedColumn<int> budgetCents = GeneratedColumn<int>(
      'budget_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [month, budgetCents];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'monthly_budgets';
  @override
  VerificationContext validateIntegrity(Insertable<MonthlyBudget> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('month')) {
      context.handle(
          _monthMeta, month.isAcceptableOrUnknown(data['month']!, _monthMeta));
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('budget_cents')) {
      context.handle(
          _budgetCentsMeta,
          budgetCents.isAcceptableOrUnknown(
              data['budget_cents']!, _budgetCentsMeta));
    } else if (isInserting) {
      context.missing(_budgetCentsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {month};
  @override
  MonthlyBudget map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MonthlyBudget(
      month: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}month'])!,
      budgetCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}budget_cents'])!,
    );
  }

  @override
  $MonthlyBudgetsTable createAlias(String alias) {
    return $MonthlyBudgetsTable(attachedDatabase, alias);
  }
}

class MonthlyBudget extends DataClass implements Insertable<MonthlyBudget> {
  final String month;
  final int budgetCents;
  const MonthlyBudget({required this.month, required this.budgetCents});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['month'] = Variable<String>(month);
    map['budget_cents'] = Variable<int>(budgetCents);
    return map;
  }

  MonthlyBudgetsCompanion toCompanion(bool nullToAbsent) {
    return MonthlyBudgetsCompanion(
      month: Value(month),
      budgetCents: Value(budgetCents),
    );
  }

  factory MonthlyBudget.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MonthlyBudget(
      month: serializer.fromJson<String>(json['month']),
      budgetCents: serializer.fromJson<int>(json['budgetCents']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'month': serializer.toJson<String>(month),
      'budgetCents': serializer.toJson<int>(budgetCents),
    };
  }

  MonthlyBudget copyWith({String? month, int? budgetCents}) => MonthlyBudget(
        month: month ?? this.month,
        budgetCents: budgetCents ?? this.budgetCents,
      );
  MonthlyBudget copyWithCompanion(MonthlyBudgetsCompanion data) {
    return MonthlyBudget(
      month: data.month.present ? data.month.value : this.month,
      budgetCents:
          data.budgetCents.present ? data.budgetCents.value : this.budgetCents,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyBudget(')
          ..write('month: $month, ')
          ..write('budgetCents: $budgetCents')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(month, budgetCents);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MonthlyBudget &&
          other.month == this.month &&
          other.budgetCents == this.budgetCents);
}

class MonthlyBudgetsCompanion extends UpdateCompanion<MonthlyBudget> {
  final Value<String> month;
  final Value<int> budgetCents;
  final Value<int> rowid;
  const MonthlyBudgetsCompanion({
    this.month = const Value.absent(),
    this.budgetCents = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MonthlyBudgetsCompanion.insert({
    required String month,
    required int budgetCents,
    this.rowid = const Value.absent(),
  })  : month = Value(month),
        budgetCents = Value(budgetCents);
  static Insertable<MonthlyBudget> custom({
    Expression<String>? month,
    Expression<int>? budgetCents,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (month != null) 'month': month,
      if (budgetCents != null) 'budget_cents': budgetCents,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MonthlyBudgetsCompanion copyWith(
      {Value<String>? month, Value<int>? budgetCents, Value<int>? rowid}) {
    return MonthlyBudgetsCompanion(
      month: month ?? this.month,
      budgetCents: budgetCents ?? this.budgetCents,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (month.present) {
      map['month'] = Variable<String>(month.value);
    }
    if (budgetCents.present) {
      map['budget_cents'] = Variable<int>(budgetCents.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyBudgetsCompanion(')
          ..write('month: $month, ')
          ..write('budgetCents: $budgetCents, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DataSourceScopesTable extends DataSourceScopes
    with TableInfo<$DataSourceScopesTable, DataSourceScope> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DataSourceScopesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _scopeMeta = const VerificationMeta('scope');
  @override
  late final GeneratedColumn<String> scope = GeneratedColumn<String>(
      'scope', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _enabledSourcesMeta =
      const VerificationMeta('enabledSources');
  @override
  late final GeneratedColumn<String> enabledSources = GeneratedColumn<String>(
      'enabled_sources', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _crossChannelDedupMeta =
      const VerificationMeta('crossChannelDedup');
  @override
  late final GeneratedColumn<bool> crossChannelDedup = GeneratedColumn<bool>(
      'cross_channel_dedup', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("cross_channel_dedup" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, scope, enabledSources, crossChannelDedup];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'data_source_scopes';
  @override
  VerificationContext validateIntegrity(Insertable<DataSourceScope> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('scope')) {
      context.handle(
          _scopeMeta, scope.isAcceptableOrUnknown(data['scope']!, _scopeMeta));
    } else if (isInserting) {
      context.missing(_scopeMeta);
    }
    if (data.containsKey('enabled_sources')) {
      context.handle(
          _enabledSourcesMeta,
          enabledSources.isAcceptableOrUnknown(
              data['enabled_sources']!, _enabledSourcesMeta));
    } else if (isInserting) {
      context.missing(_enabledSourcesMeta);
    }
    if (data.containsKey('cross_channel_dedup')) {
      context.handle(
          _crossChannelDedupMeta,
          crossChannelDedup.isAcceptableOrUnknown(
              data['cross_channel_dedup']!, _crossChannelDedupMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DataSourceScope map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DataSourceScope(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      scope: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}scope'])!,
      enabledSources: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}enabled_sources'])!,
      crossChannelDedup: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}cross_channel_dedup'])!,
    );
  }

  @override
  $DataSourceScopesTable createAlias(String alias) {
    return $DataSourceScopesTable(attachedDatabase, alias);
  }
}

class DataSourceScope extends DataClass implements Insertable<DataSourceScope> {
  final int id;
  final String scope;
  final String enabledSources;
  final bool crossChannelDedup;
  const DataSourceScope(
      {required this.id,
      required this.scope,
      required this.enabledSources,
      required this.crossChannelDedup});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['scope'] = Variable<String>(scope);
    map['enabled_sources'] = Variable<String>(enabledSources);
    map['cross_channel_dedup'] = Variable<bool>(crossChannelDedup);
    return map;
  }

  DataSourceScopesCompanion toCompanion(bool nullToAbsent) {
    return DataSourceScopesCompanion(
      id: Value(id),
      scope: Value(scope),
      enabledSources: Value(enabledSources),
      crossChannelDedup: Value(crossChannelDedup),
    );
  }

  factory DataSourceScope.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DataSourceScope(
      id: serializer.fromJson<int>(json['id']),
      scope: serializer.fromJson<String>(json['scope']),
      enabledSources: serializer.fromJson<String>(json['enabledSources']),
      crossChannelDedup: serializer.fromJson<bool>(json['crossChannelDedup']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'scope': serializer.toJson<String>(scope),
      'enabledSources': serializer.toJson<String>(enabledSources),
      'crossChannelDedup': serializer.toJson<bool>(crossChannelDedup),
    };
  }

  DataSourceScope copyWith(
          {int? id,
          String? scope,
          String? enabledSources,
          bool? crossChannelDedup}) =>
      DataSourceScope(
        id: id ?? this.id,
        scope: scope ?? this.scope,
        enabledSources: enabledSources ?? this.enabledSources,
        crossChannelDedup: crossChannelDedup ?? this.crossChannelDedup,
      );
  DataSourceScope copyWithCompanion(DataSourceScopesCompanion data) {
    return DataSourceScope(
      id: data.id.present ? data.id.value : this.id,
      scope: data.scope.present ? data.scope.value : this.scope,
      enabledSources: data.enabledSources.present
          ? data.enabledSources.value
          : this.enabledSources,
      crossChannelDedup: data.crossChannelDedup.present
          ? data.crossChannelDedup.value
          : this.crossChannelDedup,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DataSourceScope(')
          ..write('id: $id, ')
          ..write('scope: $scope, ')
          ..write('enabledSources: $enabledSources, ')
          ..write('crossChannelDedup: $crossChannelDedup')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, scope, enabledSources, crossChannelDedup);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DataSourceScope &&
          other.id == this.id &&
          other.scope == this.scope &&
          other.enabledSources == this.enabledSources &&
          other.crossChannelDedup == this.crossChannelDedup);
}

class DataSourceScopesCompanion extends UpdateCompanion<DataSourceScope> {
  final Value<int> id;
  final Value<String> scope;
  final Value<String> enabledSources;
  final Value<bool> crossChannelDedup;
  const DataSourceScopesCompanion({
    this.id = const Value.absent(),
    this.scope = const Value.absent(),
    this.enabledSources = const Value.absent(),
    this.crossChannelDedup = const Value.absent(),
  });
  DataSourceScopesCompanion.insert({
    this.id = const Value.absent(),
    required String scope,
    required String enabledSources,
    this.crossChannelDedup = const Value.absent(),
  })  : scope = Value(scope),
        enabledSources = Value(enabledSources);
  static Insertable<DataSourceScope> custom({
    Expression<int>? id,
    Expression<String>? scope,
    Expression<String>? enabledSources,
    Expression<bool>? crossChannelDedup,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scope != null) 'scope': scope,
      if (enabledSources != null) 'enabled_sources': enabledSources,
      if (crossChannelDedup != null) 'cross_channel_dedup': crossChannelDedup,
    });
  }

  DataSourceScopesCompanion copyWith(
      {Value<int>? id,
      Value<String>? scope,
      Value<String>? enabledSources,
      Value<bool>? crossChannelDedup}) {
    return DataSourceScopesCompanion(
      id: id ?? this.id,
      scope: scope ?? this.scope,
      enabledSources: enabledSources ?? this.enabledSources,
      crossChannelDedup: crossChannelDedup ?? this.crossChannelDedup,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (scope.present) {
      map['scope'] = Variable<String>(scope.value);
    }
    if (enabledSources.present) {
      map['enabled_sources'] = Variable<String>(enabledSources.value);
    }
    if (crossChannelDedup.present) {
      map['cross_channel_dedup'] = Variable<bool>(crossChannelDedup.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DataSourceScopesCompanion(')
          ..write('id: $id, ')
          ..write('scope: $scope, ')
          ..write('enabledSources: $enabledSources, ')
          ..write('crossChannelDedup: $crossChannelDedup')
          ..write(')'))
        .toString();
  }
}

class $OpeningBalancesTable extends OpeningBalances
    with TableInfo<$OpeningBalancesTable, OpeningBalance> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OpeningBalancesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountMeta =
      const VerificationMeta('account');
  @override
  late final GeneratedColumn<String> account = GeneratedColumn<String>(
      'account', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _balanceCentsMeta =
      const VerificationMeta('balanceCents');
  @override
  late final GeneratedColumn<int> balanceCents = GeneratedColumn<int>(
      'balance_cents', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _asOfMeta = const VerificationMeta('asOf');
  @override
  late final GeneratedColumn<String> asOf = GeneratedColumn<String>(
      'as_of', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [account, balanceCents, asOf];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'opening_balances';
  @override
  VerificationContext validateIntegrity(Insertable<OpeningBalance> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account')) {
      context.handle(_accountMeta,
          account.isAcceptableOrUnknown(data['account']!, _accountMeta));
    } else if (isInserting) {
      context.missing(_accountMeta);
    }
    if (data.containsKey('balance_cents')) {
      context.handle(
          _balanceCentsMeta,
          balanceCents.isAcceptableOrUnknown(
              data['balance_cents']!, _balanceCentsMeta));
    }
    if (data.containsKey('as_of')) {
      context.handle(
          _asOfMeta, asOf.isAcceptableOrUnknown(data['as_of']!, _asOfMeta));
    } else if (isInserting) {
      context.missing(_asOfMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {account};
  @override
  OpeningBalance map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OpeningBalance(
      account: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account'])!,
      balanceCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}balance_cents'])!,
      asOf: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}as_of'])!,
    );
  }

  @override
  $OpeningBalancesTable createAlias(String alias) {
    return $OpeningBalancesTable(attachedDatabase, alias);
  }
}

class OpeningBalance extends DataClass implements Insertable<OpeningBalance> {
  final String account;
  final int balanceCents;
  final String asOf;
  const OpeningBalance(
      {required this.account, required this.balanceCents, required this.asOf});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account'] = Variable<String>(account);
    map['balance_cents'] = Variable<int>(balanceCents);
    map['as_of'] = Variable<String>(asOf);
    return map;
  }

  OpeningBalancesCompanion toCompanion(bool nullToAbsent) {
    return OpeningBalancesCompanion(
      account: Value(account),
      balanceCents: Value(balanceCents),
      asOf: Value(asOf),
    );
  }

  factory OpeningBalance.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OpeningBalance(
      account: serializer.fromJson<String>(json['account']),
      balanceCents: serializer.fromJson<int>(json['balanceCents']),
      asOf: serializer.fromJson<String>(json['asOf']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'account': serializer.toJson<String>(account),
      'balanceCents': serializer.toJson<int>(balanceCents),
      'asOf': serializer.toJson<String>(asOf),
    };
  }

  OpeningBalance copyWith({String? account, int? balanceCents, String? asOf}) =>
      OpeningBalance(
        account: account ?? this.account,
        balanceCents: balanceCents ?? this.balanceCents,
        asOf: asOf ?? this.asOf,
      );
  OpeningBalance copyWithCompanion(OpeningBalancesCompanion data) {
    return OpeningBalance(
      account: data.account.present ? data.account.value : this.account,
      balanceCents: data.balanceCents.present
          ? data.balanceCents.value
          : this.balanceCents,
      asOf: data.asOf.present ? data.asOf.value : this.asOf,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OpeningBalance(')
          ..write('account: $account, ')
          ..write('balanceCents: $balanceCents, ')
          ..write('asOf: $asOf')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(account, balanceCents, asOf);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OpeningBalance &&
          other.account == this.account &&
          other.balanceCents == this.balanceCents &&
          other.asOf == this.asOf);
}

class OpeningBalancesCompanion extends UpdateCompanion<OpeningBalance> {
  final Value<String> account;
  final Value<int> balanceCents;
  final Value<String> asOf;
  final Value<int> rowid;
  const OpeningBalancesCompanion({
    this.account = const Value.absent(),
    this.balanceCents = const Value.absent(),
    this.asOf = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OpeningBalancesCompanion.insert({
    required String account,
    this.balanceCents = const Value.absent(),
    required String asOf,
    this.rowid = const Value.absent(),
  })  : account = Value(account),
        asOf = Value(asOf);
  static Insertable<OpeningBalance> custom({
    Expression<String>? account,
    Expression<int>? balanceCents,
    Expression<String>? asOf,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (account != null) 'account': account,
      if (balanceCents != null) 'balance_cents': balanceCents,
      if (asOf != null) 'as_of': asOf,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OpeningBalancesCompanion copyWith(
      {Value<String>? account,
      Value<int>? balanceCents,
      Value<String>? asOf,
      Value<int>? rowid}) {
    return OpeningBalancesCompanion(
      account: account ?? this.account,
      balanceCents: balanceCents ?? this.balanceCents,
      asOf: asOf ?? this.asOf,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (account.present) {
      map['account'] = Variable<String>(account.value);
    }
    if (balanceCents.present) {
      map['balance_cents'] = Variable<int>(balanceCents.value);
    }
    if (asOf.present) {
      map['as_of'] = Variable<String>(asOf.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OpeningBalancesCompanion(')
          ..write('account: $account, ')
          ..write('balanceCents: $balanceCents, ')
          ..write('asOf: $asOf, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $AccountsTable accounts = $AccountsTable(this);
  late final $WalletsTable wallets = $WalletsTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $CategoryDimTable categoryDim = $CategoryDimTable(this);
  late final $DailyAggsTable dailyAggs = $DailyAggsTable(this);
  late final $GoalsTable goals = $GoalsTable(this);
  late final $CategoryRulesTable categoryRules = $CategoryRulesTable(this);
  late final $DayThresholdsTable dayThresholds = $DayThresholdsTable(this);
  late final $MonthlyBudgetsTable monthlyBudgets = $MonthlyBudgetsTable(this);
  late final $DataSourceScopesTable dataSourceScopes =
      $DataSourceScopesTable(this);
  late final $OpeningBalancesTable openingBalances =
      $OpeningBalancesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        transactions,
        accounts,
        wallets,
        categories,
        categoryDim,
        dailyAggs,
        goals,
        categoryRules,
        dayThresholds,
        monthlyBudgets,
        dataSourceScopes,
        openingBalances
      ];
}

typedef $$TransactionsTableCreateCompanionBuilder = TransactionsCompanion
    Function({
  Value<int> id,
  required String source,
  required String sourceTxnId,
  Value<String?> merchantOrderId,
  required String rawHash,
  required DateTime occurredAt,
  Value<DateTime?> postedAt,
  required String direction,
  required int amountCents,
  Value<String> currency,
  required String merchant,
  required String productDesc,
  Value<String?> paymentMethod,
  Value<String?> cardTail,
  Value<bool> isHuabei,
  Value<String?> walletId,
  Value<String?> categoryId,
  Value<String?> accountId,
  Value<String?> counterpartAccountId,
  Value<String> status,
  Value<String?> rawType,
  Value<String?> note,
  Value<String?> tags,
  Value<String?> mainCategoryId,
  Value<String?> subCategoryId,
  Value<String?> methodId,
  Value<String?> purpose,
  Value<String?> counterparty,
  Value<bool> excludedFromBaseline,
  Value<DateTime> createdAt,
});
typedef $$TransactionsTableUpdateCompanionBuilder = TransactionsCompanion
    Function({
  Value<int> id,
  Value<String> source,
  Value<String> sourceTxnId,
  Value<String?> merchantOrderId,
  Value<String> rawHash,
  Value<DateTime> occurredAt,
  Value<DateTime?> postedAt,
  Value<String> direction,
  Value<int> amountCents,
  Value<String> currency,
  Value<String> merchant,
  Value<String> productDesc,
  Value<String?> paymentMethod,
  Value<String?> cardTail,
  Value<bool> isHuabei,
  Value<String?> walletId,
  Value<String?> categoryId,
  Value<String?> accountId,
  Value<String?> counterpartAccountId,
  Value<String> status,
  Value<String?> rawType,
  Value<String?> note,
  Value<String?> tags,
  Value<String?> mainCategoryId,
  Value<String?> subCategoryId,
  Value<String?> methodId,
  Value<String?> purpose,
  Value<String?> counterparty,
  Value<bool> excludedFromBaseline,
  Value<DateTime> createdAt,
});

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceTxnId => $composableBuilder(
      column: $table.sourceTxnId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get merchantOrderId => $composableBuilder(
      column: $table.merchantOrderId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rawHash => $composableBuilder(
      column: $table.rawHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
      column: $table.occurredAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get postedAt => $composableBuilder(
      column: $table.postedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get direction => $composableBuilder(
      column: $table.direction, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountCents => $composableBuilder(
      column: $table.amountCents, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get merchant => $composableBuilder(
      column: $table.merchant, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get productDesc => $composableBuilder(
      column: $table.productDesc, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cardTail => $composableBuilder(
      column: $table.cardTail, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isHuabei => $composableBuilder(
      column: $table.isHuabei, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accountId => $composableBuilder(
      column: $table.accountId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get counterpartAccountId => $composableBuilder(
      column: $table.counterpartAccountId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rawType => $composableBuilder(
      column: $table.rawType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tags => $composableBuilder(
      column: $table.tags, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mainCategoryId => $composableBuilder(
      column: $table.mainCategoryId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get subCategoryId => $composableBuilder(
      column: $table.subCategoryId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get methodId => $composableBuilder(
      column: $table.methodId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get purpose => $composableBuilder(
      column: $table.purpose, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get counterparty => $composableBuilder(
      column: $table.counterparty, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get excludedFromBaseline => $composableBuilder(
      column: $table.excludedFromBaseline,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceTxnId => $composableBuilder(
      column: $table.sourceTxnId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get merchantOrderId => $composableBuilder(
      column: $table.merchantOrderId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rawHash => $composableBuilder(
      column: $table.rawHash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
      column: $table.occurredAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get postedAt => $composableBuilder(
      column: $table.postedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get direction => $composableBuilder(
      column: $table.direction, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountCents => $composableBuilder(
      column: $table.amountCents, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currency => $composableBuilder(
      column: $table.currency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get merchant => $composableBuilder(
      column: $table.merchant, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get productDesc => $composableBuilder(
      column: $table.productDesc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cardTail => $composableBuilder(
      column: $table.cardTail, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isHuabei => $composableBuilder(
      column: $table.isHuabei, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accountId => $composableBuilder(
      column: $table.accountId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get counterpartAccountId => $composableBuilder(
      column: $table.counterpartAccountId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rawType => $composableBuilder(
      column: $table.rawType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tags => $composableBuilder(
      column: $table.tags, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mainCategoryId => $composableBuilder(
      column: $table.mainCategoryId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get subCategoryId => $composableBuilder(
      column: $table.subCategoryId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get methodId => $composableBuilder(
      column: $table.methodId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get purpose => $composableBuilder(
      column: $table.purpose, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get counterparty => $composableBuilder(
      column: $table.counterparty,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get excludedFromBaseline => $composableBuilder(
      column: $table.excludedFromBaseline,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get sourceTxnId => $composableBuilder(
      column: $table.sourceTxnId, builder: (column) => column);

  GeneratedColumn<String> get merchantOrderId => $composableBuilder(
      column: $table.merchantOrderId, builder: (column) => column);

  GeneratedColumn<String> get rawHash =>
      $composableBuilder(column: $table.rawHash, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
      column: $table.occurredAt, builder: (column) => column);

  GeneratedColumn<DateTime> get postedAt =>
      $composableBuilder(column: $table.postedAt, builder: (column) => column);

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<int> get amountCents => $composableBuilder(
      column: $table.amountCents, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<String> get merchant =>
      $composableBuilder(column: $table.merchant, builder: (column) => column);

  GeneratedColumn<String> get productDesc => $composableBuilder(
      column: $table.productDesc, builder: (column) => column);

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => column);

  GeneratedColumn<String> get cardTail =>
      $composableBuilder(column: $table.cardTail, builder: (column) => column);

  GeneratedColumn<bool> get isHuabei =>
      $composableBuilder(column: $table.isHuabei, builder: (column) => column);

  GeneratedColumn<String> get walletId =>
      $composableBuilder(column: $table.walletId, builder: (column) => column);

  GeneratedColumn<String> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => column);

  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get counterpartAccountId => $composableBuilder(
      column: $table.counterpartAccountId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get rawType =>
      $composableBuilder(column: $table.rawType, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumn<String> get mainCategoryId => $composableBuilder(
      column: $table.mainCategoryId, builder: (column) => column);

  GeneratedColumn<String> get subCategoryId => $composableBuilder(
      column: $table.subCategoryId, builder: (column) => column);

  GeneratedColumn<String> get methodId =>
      $composableBuilder(column: $table.methodId, builder: (column) => column);

  GeneratedColumn<String> get purpose =>
      $composableBuilder(column: $table.purpose, builder: (column) => column);

  GeneratedColumn<String> get counterparty => $composableBuilder(
      column: $table.counterparty, builder: (column) => column);

  GeneratedColumn<bool> get excludedFromBaseline => $composableBuilder(
      column: $table.excludedFromBaseline, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$TransactionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TransactionsTable,
    Transaction,
    $$TransactionsTableFilterComposer,
    $$TransactionsTableOrderingComposer,
    $$TransactionsTableAnnotationComposer,
    $$TransactionsTableCreateCompanionBuilder,
    $$TransactionsTableUpdateCompanionBuilder,
    (
      Transaction,
      BaseReferences<_$AppDatabase, $TransactionsTable, Transaction>
    ),
    Transaction,
    PrefetchHooks Function()> {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> source = const Value.absent(),
            Value<String> sourceTxnId = const Value.absent(),
            Value<String?> merchantOrderId = const Value.absent(),
            Value<String> rawHash = const Value.absent(),
            Value<DateTime> occurredAt = const Value.absent(),
            Value<DateTime?> postedAt = const Value.absent(),
            Value<String> direction = const Value.absent(),
            Value<int> amountCents = const Value.absent(),
            Value<String> currency = const Value.absent(),
            Value<String> merchant = const Value.absent(),
            Value<String> productDesc = const Value.absent(),
            Value<String?> paymentMethod = const Value.absent(),
            Value<String?> cardTail = const Value.absent(),
            Value<bool> isHuabei = const Value.absent(),
            Value<String?> walletId = const Value.absent(),
            Value<String?> categoryId = const Value.absent(),
            Value<String?> accountId = const Value.absent(),
            Value<String?> counterpartAccountId = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> rawType = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<String?> tags = const Value.absent(),
            Value<String?> mainCategoryId = const Value.absent(),
            Value<String?> subCategoryId = const Value.absent(),
            Value<String?> methodId = const Value.absent(),
            Value<String?> purpose = const Value.absent(),
            Value<String?> counterparty = const Value.absent(),
            Value<bool> excludedFromBaseline = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              TransactionsCompanion(
            id: id,
            source: source,
            sourceTxnId: sourceTxnId,
            merchantOrderId: merchantOrderId,
            rawHash: rawHash,
            occurredAt: occurredAt,
            postedAt: postedAt,
            direction: direction,
            amountCents: amountCents,
            currency: currency,
            merchant: merchant,
            productDesc: productDesc,
            paymentMethod: paymentMethod,
            cardTail: cardTail,
            isHuabei: isHuabei,
            walletId: walletId,
            categoryId: categoryId,
            accountId: accountId,
            counterpartAccountId: counterpartAccountId,
            status: status,
            rawType: rawType,
            note: note,
            tags: tags,
            mainCategoryId: mainCategoryId,
            subCategoryId: subCategoryId,
            methodId: methodId,
            purpose: purpose,
            counterparty: counterparty,
            excludedFromBaseline: excludedFromBaseline,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String source,
            required String sourceTxnId,
            Value<String?> merchantOrderId = const Value.absent(),
            required String rawHash,
            required DateTime occurredAt,
            Value<DateTime?> postedAt = const Value.absent(),
            required String direction,
            required int amountCents,
            Value<String> currency = const Value.absent(),
            required String merchant,
            required String productDesc,
            Value<String?> paymentMethod = const Value.absent(),
            Value<String?> cardTail = const Value.absent(),
            Value<bool> isHuabei = const Value.absent(),
            Value<String?> walletId = const Value.absent(),
            Value<String?> categoryId = const Value.absent(),
            Value<String?> accountId = const Value.absent(),
            Value<String?> counterpartAccountId = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> rawType = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<String?> tags = const Value.absent(),
            Value<String?> mainCategoryId = const Value.absent(),
            Value<String?> subCategoryId = const Value.absent(),
            Value<String?> methodId = const Value.absent(),
            Value<String?> purpose = const Value.absent(),
            Value<String?> counterparty = const Value.absent(),
            Value<bool> excludedFromBaseline = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              TransactionsCompanion.insert(
            id: id,
            source: source,
            sourceTxnId: sourceTxnId,
            merchantOrderId: merchantOrderId,
            rawHash: rawHash,
            occurredAt: occurredAt,
            postedAt: postedAt,
            direction: direction,
            amountCents: amountCents,
            currency: currency,
            merchant: merchant,
            productDesc: productDesc,
            paymentMethod: paymentMethod,
            cardTail: cardTail,
            isHuabei: isHuabei,
            walletId: walletId,
            categoryId: categoryId,
            accountId: accountId,
            counterpartAccountId: counterpartAccountId,
            status: status,
            rawType: rawType,
            note: note,
            tags: tags,
            mainCategoryId: mainCategoryId,
            subCategoryId: subCategoryId,
            methodId: methodId,
            purpose: purpose,
            counterparty: counterparty,
            excludedFromBaseline: excludedFromBaseline,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$TransactionsTable, Transaction>(table),
                    BaseReferences<_$AppDatabase, $TransactionsTable,
                        Transaction>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TransactionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TransactionsTable,
    Transaction,
    $$TransactionsTableFilterComposer,
    $$TransactionsTableOrderingComposer,
    $$TransactionsTableAnnotationComposer,
    $$TransactionsTableCreateCompanionBuilder,
    $$TransactionsTableUpdateCompanionBuilder,
    (
      Transaction,
      BaseReferences<_$AppDatabase, $TransactionsTable, Transaction>
    ),
    Transaction,
    PrefetchHooks Function()>;
typedef $$AccountsTableCreateCompanionBuilder = AccountsCompanion Function({
  required String id,
  required String name,
  required String type,
  Value<String?> cardTail,
  Value<int?> creditLimitCents,
  Value<int?> billDay,
  Value<int> repaymentDay,
  Value<int> cycleStartDay,
  Value<int> cycleEndDay,
  Value<String> lastDayPolicy,
  Value<int> balanceCents,
  Value<int> rowid,
});
typedef $$AccountsTableUpdateCompanionBuilder = AccountsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> type,
  Value<String?> cardTail,
  Value<int?> creditLimitCents,
  Value<int?> billDay,
  Value<int> repaymentDay,
  Value<int> cycleStartDay,
  Value<int> cycleEndDay,
  Value<String> lastDayPolicy,
  Value<int> balanceCents,
  Value<int> rowid,
});

class $$AccountsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cardTail => $composableBuilder(
      column: $table.cardTail, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get creditLimitCents => $composableBuilder(
      column: $table.creditLimitCents,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get billDay => $composableBuilder(
      column: $table.billDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get repaymentDay => $composableBuilder(
      column: $table.repaymentDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get cycleStartDay => $composableBuilder(
      column: $table.cycleStartDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get cycleEndDay => $composableBuilder(
      column: $table.cycleEndDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastDayPolicy => $composableBuilder(
      column: $table.lastDayPolicy, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get balanceCents => $composableBuilder(
      column: $table.balanceCents, builder: (column) => ColumnFilters(column));
}

class $$AccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cardTail => $composableBuilder(
      column: $table.cardTail, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get creditLimitCents => $composableBuilder(
      column: $table.creditLimitCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get billDay => $composableBuilder(
      column: $table.billDay, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get repaymentDay => $composableBuilder(
      column: $table.repaymentDay,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get cycleStartDay => $composableBuilder(
      column: $table.cycleStartDay,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get cycleEndDay => $composableBuilder(
      column: $table.cycleEndDay, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastDayPolicy => $composableBuilder(
      column: $table.lastDayPolicy,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get balanceCents => $composableBuilder(
      column: $table.balanceCents,
      builder: (column) => ColumnOrderings(column));
}

class $$AccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get cardTail =>
      $composableBuilder(column: $table.cardTail, builder: (column) => column);

  GeneratedColumn<int> get creditLimitCents => $composableBuilder(
      column: $table.creditLimitCents, builder: (column) => column);

  GeneratedColumn<int> get billDay =>
      $composableBuilder(column: $table.billDay, builder: (column) => column);

  GeneratedColumn<int> get repaymentDay => $composableBuilder(
      column: $table.repaymentDay, builder: (column) => column);

  GeneratedColumn<int> get cycleStartDay => $composableBuilder(
      column: $table.cycleStartDay, builder: (column) => column);

  GeneratedColumn<int> get cycleEndDay => $composableBuilder(
      column: $table.cycleEndDay, builder: (column) => column);

  GeneratedColumn<String> get lastDayPolicy => $composableBuilder(
      column: $table.lastDayPolicy, builder: (column) => column);

  GeneratedColumn<int> get balanceCents => $composableBuilder(
      column: $table.balanceCents, builder: (column) => column);
}

class $$AccountsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AccountsTable,
    Account,
    $$AccountsTableFilterComposer,
    $$AccountsTableOrderingComposer,
    $$AccountsTableAnnotationComposer,
    $$AccountsTableCreateCompanionBuilder,
    $$AccountsTableUpdateCompanionBuilder,
    (Account, BaseReferences<_$AppDatabase, $AccountsTable, Account>),
    Account,
    PrefetchHooks Function()> {
  $$AccountsTableTableManager(_$AppDatabase db, $AccountsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String?> cardTail = const Value.absent(),
            Value<int?> creditLimitCents = const Value.absent(),
            Value<int?> billDay = const Value.absent(),
            Value<int> repaymentDay = const Value.absent(),
            Value<int> cycleStartDay = const Value.absent(),
            Value<int> cycleEndDay = const Value.absent(),
            Value<String> lastDayPolicy = const Value.absent(),
            Value<int> balanceCents = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AccountsCompanion(
            id: id,
            name: name,
            type: type,
            cardTail: cardTail,
            creditLimitCents: creditLimitCents,
            billDay: billDay,
            repaymentDay: repaymentDay,
            cycleStartDay: cycleStartDay,
            cycleEndDay: cycleEndDay,
            lastDayPolicy: lastDayPolicy,
            balanceCents: balanceCents,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required String type,
            Value<String?> cardTail = const Value.absent(),
            Value<int?> creditLimitCents = const Value.absent(),
            Value<int?> billDay = const Value.absent(),
            Value<int> repaymentDay = const Value.absent(),
            Value<int> cycleStartDay = const Value.absent(),
            Value<int> cycleEndDay = const Value.absent(),
            Value<String> lastDayPolicy = const Value.absent(),
            Value<int> balanceCents = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AccountsCompanion.insert(
            id: id,
            name: name,
            type: type,
            cardTail: cardTail,
            creditLimitCents: creditLimitCents,
            billDay: billDay,
            repaymentDay: repaymentDay,
            cycleStartDay: cycleStartDay,
            cycleEndDay: cycleEndDay,
            lastDayPolicy: lastDayPolicy,
            balanceCents: balanceCents,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$AccountsTable, Account>(table),
                    BaseReferences<_$AppDatabase, $AccountsTable, Account>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AccountsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AccountsTable,
    Account,
    $$AccountsTableFilterComposer,
    $$AccountsTableOrderingComposer,
    $$AccountsTableAnnotationComposer,
    $$AccountsTableCreateCompanionBuilder,
    $$AccountsTableUpdateCompanionBuilder,
    (Account, BaseReferences<_$AppDatabase, $AccountsTable, Account>),
    Account,
    PrefetchHooks Function()>;
typedef $$WalletsTableCreateCompanionBuilder = WalletsCompanion Function({
  required String id,
  required String name,
  Value<int> monthlyQuotaCents,
  Value<bool> carryOver,
  Value<int> rowid,
});
typedef $$WalletsTableUpdateCompanionBuilder = WalletsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<int> monthlyQuotaCents,
  Value<bool> carryOver,
  Value<int> rowid,
});

class $$WalletsTableFilterComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get monthlyQuotaCents => $composableBuilder(
      column: $table.monthlyQuotaCents,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get carryOver => $composableBuilder(
      column: $table.carryOver, builder: (column) => ColumnFilters(column));
}

class $$WalletsTableOrderingComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get monthlyQuotaCents => $composableBuilder(
      column: $table.monthlyQuotaCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get carryOver => $composableBuilder(
      column: $table.carryOver, builder: (column) => ColumnOrderings(column));
}

class $$WalletsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get monthlyQuotaCents => $composableBuilder(
      column: $table.monthlyQuotaCents, builder: (column) => column);

  GeneratedColumn<bool> get carryOver =>
      $composableBuilder(column: $table.carryOver, builder: (column) => column);
}

class $$WalletsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WalletsTable,
    Wallet,
    $$WalletsTableFilterComposer,
    $$WalletsTableOrderingComposer,
    $$WalletsTableAnnotationComposer,
    $$WalletsTableCreateCompanionBuilder,
    $$WalletsTableUpdateCompanionBuilder,
    (Wallet, BaseReferences<_$AppDatabase, $WalletsTable, Wallet>),
    Wallet,
    PrefetchHooks Function()> {
  $$WalletsTableTableManager(_$AppDatabase db, $WalletsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WalletsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WalletsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WalletsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> monthlyQuotaCents = const Value.absent(),
            Value<bool> carryOver = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WalletsCompanion(
            id: id,
            name: name,
            monthlyQuotaCents: monthlyQuotaCents,
            carryOver: carryOver,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<int> monthlyQuotaCents = const Value.absent(),
            Value<bool> carryOver = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WalletsCompanion.insert(
            id: id,
            name: name,
            monthlyQuotaCents: monthlyQuotaCents,
            carryOver: carryOver,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$WalletsTable, Wallet>(table),
                    BaseReferences<_$AppDatabase, $WalletsTable, Wallet>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$WalletsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WalletsTable,
    Wallet,
    $$WalletsTableFilterComposer,
    $$WalletsTableOrderingComposer,
    $$WalletsTableAnnotationComposer,
    $$WalletsTableCreateCompanionBuilder,
    $$WalletsTableUpdateCompanionBuilder,
    (Wallet, BaseReferences<_$AppDatabase, $WalletsTable, Wallet>),
    Wallet,
    PrefetchHooks Function()>;
typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  required String id,
  required String walletId,
  required String name,
  Value<String?> parentId,
  Value<int> rowid,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<String> id,
  Value<String> walletId,
  Value<String> name,
  Value<String?> parentId,
  Value<int> rowid,
});

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get parentId => $composableBuilder(
      column: $table.parentId, builder: (column) => ColumnFilters(column));
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get parentId => $composableBuilder(
      column: $table.parentId, builder: (column) => ColumnOrderings(column));
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get walletId =>
      $composableBuilder(column: $table.walletId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);
}

class $$CategoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CategoriesTable,
    Category,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableAnnotationComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder,
    (Category, BaseReferences<_$AppDatabase, $CategoriesTable, Category>),
    Category,
    PrefetchHooks Function()> {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> walletId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> parentId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CategoriesCompanion(
            id: id,
            walletId: walletId,
            name: name,
            parentId: parentId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String walletId,
            required String name,
            Value<String?> parentId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CategoriesCompanion.insert(
            id: id,
            walletId: walletId,
            name: name,
            parentId: parentId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CategoriesTable, Category>(table),
                    BaseReferences<_$AppDatabase, $CategoriesTable, Category>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CategoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CategoriesTable,
    Category,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableAnnotationComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder,
    (Category, BaseReferences<_$AppDatabase, $CategoriesTable, Category>),
    Category,
    PrefetchHooks Function()>;
typedef $$CategoryDimTableCreateCompanionBuilder = CategoryDimCompanion
    Function({
  required String id,
  required String layer,
  required String direction,
  required String name,
  Value<int> sortOrder,
  Value<int> colorValue,
  Value<bool> isBuiltin,
  Value<int> rowid,
});
typedef $$CategoryDimTableUpdateCompanionBuilder = CategoryDimCompanion
    Function({
  Value<String> id,
  Value<String> layer,
  Value<String> direction,
  Value<String> name,
  Value<int> sortOrder,
  Value<int> colorValue,
  Value<bool> isBuiltin,
  Value<int> rowid,
});

class $$CategoryDimTableFilterComposer
    extends Composer<_$AppDatabase, $CategoryDimTable> {
  $$CategoryDimTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get layer => $composableBuilder(
      column: $table.layer, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get direction => $composableBuilder(
      column: $table.direction, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get colorValue => $composableBuilder(
      column: $table.colorValue, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isBuiltin => $composableBuilder(
      column: $table.isBuiltin, builder: (column) => ColumnFilters(column));
}

class $$CategoryDimTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoryDimTable> {
  $$CategoryDimTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get layer => $composableBuilder(
      column: $table.layer, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get direction => $composableBuilder(
      column: $table.direction, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get colorValue => $composableBuilder(
      column: $table.colorValue, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isBuiltin => $composableBuilder(
      column: $table.isBuiltin, builder: (column) => ColumnOrderings(column));
}

class $$CategoryDimTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoryDimTable> {
  $$CategoryDimTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get layer =>
      $composableBuilder(column: $table.layer, builder: (column) => column);

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
      column: $table.colorValue, builder: (column) => column);

  GeneratedColumn<bool> get isBuiltin =>
      $composableBuilder(column: $table.isBuiltin, builder: (column) => column);
}

class $$CategoryDimTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CategoryDimTable,
    CategoryDimData,
    $$CategoryDimTableFilterComposer,
    $$CategoryDimTableOrderingComposer,
    $$CategoryDimTableAnnotationComposer,
    $$CategoryDimTableCreateCompanionBuilder,
    $$CategoryDimTableUpdateCompanionBuilder,
    (
      CategoryDimData,
      BaseReferences<_$AppDatabase, $CategoryDimTable, CategoryDimData>
    ),
    CategoryDimData,
    PrefetchHooks Function()> {
  $$CategoryDimTableTableManager(_$AppDatabase db, $CategoryDimTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoryDimTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoryDimTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoryDimTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> layer = const Value.absent(),
            Value<String> direction = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<int> colorValue = const Value.absent(),
            Value<bool> isBuiltin = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CategoryDimCompanion(
            id: id,
            layer: layer,
            direction: direction,
            name: name,
            sortOrder: sortOrder,
            colorValue: colorValue,
            isBuiltin: isBuiltin,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String layer,
            required String direction,
            required String name,
            Value<int> sortOrder = const Value.absent(),
            Value<int> colorValue = const Value.absent(),
            Value<bool> isBuiltin = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CategoryDimCompanion.insert(
            id: id,
            layer: layer,
            direction: direction,
            name: name,
            sortOrder: sortOrder,
            colorValue: colorValue,
            isBuiltin: isBuiltin,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CategoryDimTable, CategoryDimData>(table),
                    BaseReferences<_$AppDatabase, $CategoryDimTable,
                        CategoryDimData>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CategoryDimTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CategoryDimTable,
    CategoryDimData,
    $$CategoryDimTableFilterComposer,
    $$CategoryDimTableOrderingComposer,
    $$CategoryDimTableAnnotationComposer,
    $$CategoryDimTableCreateCompanionBuilder,
    $$CategoryDimTableUpdateCompanionBuilder,
    (
      CategoryDimData,
      BaseReferences<_$AppDatabase, $CategoryDimTable, CategoryDimData>
    ),
    CategoryDimData,
    PrefetchHooks Function()>;
typedef $$DailyAggsTableCreateCompanionBuilder = DailyAggsCompanion Function({
  required String day,
  Value<int> expenseCents,
  Value<int> incomeCents,
  Value<int> txnCount,
  Value<String> mark,
  Value<bool> redAlertSent,
  Value<int> rowid,
});
typedef $$DailyAggsTableUpdateCompanionBuilder = DailyAggsCompanion Function({
  Value<String> day,
  Value<int> expenseCents,
  Value<int> incomeCents,
  Value<int> txnCount,
  Value<String> mark,
  Value<bool> redAlertSent,
  Value<int> rowid,
});

class $$DailyAggsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyAggsTable> {
  $$DailyAggsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get day => $composableBuilder(
      column: $table.day, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get expenseCents => $composableBuilder(
      column: $table.expenseCents, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get incomeCents => $composableBuilder(
      column: $table.incomeCents, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get txnCount => $composableBuilder(
      column: $table.txnCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mark => $composableBuilder(
      column: $table.mark, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get redAlertSent => $composableBuilder(
      column: $table.redAlertSent, builder: (column) => ColumnFilters(column));
}

class $$DailyAggsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyAggsTable> {
  $$DailyAggsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get day => $composableBuilder(
      column: $table.day, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get expenseCents => $composableBuilder(
      column: $table.expenseCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get incomeCents => $composableBuilder(
      column: $table.incomeCents, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get txnCount => $composableBuilder(
      column: $table.txnCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mark => $composableBuilder(
      column: $table.mark, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get redAlertSent => $composableBuilder(
      column: $table.redAlertSent,
      builder: (column) => ColumnOrderings(column));
}

class $$DailyAggsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyAggsTable> {
  $$DailyAggsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<int> get expenseCents => $composableBuilder(
      column: $table.expenseCents, builder: (column) => column);

  GeneratedColumn<int> get incomeCents => $composableBuilder(
      column: $table.incomeCents, builder: (column) => column);

  GeneratedColumn<int> get txnCount =>
      $composableBuilder(column: $table.txnCount, builder: (column) => column);

  GeneratedColumn<String> get mark =>
      $composableBuilder(column: $table.mark, builder: (column) => column);

  GeneratedColumn<bool> get redAlertSent => $composableBuilder(
      column: $table.redAlertSent, builder: (column) => column);
}

class $$DailyAggsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DailyAggsTable,
    DailyAgg,
    $$DailyAggsTableFilterComposer,
    $$DailyAggsTableOrderingComposer,
    $$DailyAggsTableAnnotationComposer,
    $$DailyAggsTableCreateCompanionBuilder,
    $$DailyAggsTableUpdateCompanionBuilder,
    (DailyAgg, BaseReferences<_$AppDatabase, $DailyAggsTable, DailyAgg>),
    DailyAgg,
    PrefetchHooks Function()> {
  $$DailyAggsTableTableManager(_$AppDatabase db, $DailyAggsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyAggsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyAggsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyAggsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> day = const Value.absent(),
            Value<int> expenseCents = const Value.absent(),
            Value<int> incomeCents = const Value.absent(),
            Value<int> txnCount = const Value.absent(),
            Value<String> mark = const Value.absent(),
            Value<bool> redAlertSent = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DailyAggsCompanion(
            day: day,
            expenseCents: expenseCents,
            incomeCents: incomeCents,
            txnCount: txnCount,
            mark: mark,
            redAlertSent: redAlertSent,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String day,
            Value<int> expenseCents = const Value.absent(),
            Value<int> incomeCents = const Value.absent(),
            Value<int> txnCount = const Value.absent(),
            Value<String> mark = const Value.absent(),
            Value<bool> redAlertSent = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DailyAggsCompanion.insert(
            day: day,
            expenseCents: expenseCents,
            incomeCents: incomeCents,
            txnCount: txnCount,
            mark: mark,
            redAlertSent: redAlertSent,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$DailyAggsTable, DailyAgg>(table),
                    BaseReferences<_$AppDatabase, $DailyAggsTable, DailyAgg>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DailyAggsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DailyAggsTable,
    DailyAgg,
    $$DailyAggsTableFilterComposer,
    $$DailyAggsTableOrderingComposer,
    $$DailyAggsTableAnnotationComposer,
    $$DailyAggsTableCreateCompanionBuilder,
    $$DailyAggsTableUpdateCompanionBuilder,
    (DailyAgg, BaseReferences<_$AppDatabase, $DailyAggsTable, DailyAgg>),
    DailyAgg,
    PrefetchHooks Function()>;
typedef $$GoalsTableCreateCompanionBuilder = GoalsCompanion Function({
  required String id,
  required String name,
  Value<int?> targetCents,
  Value<int> savedCents,
  Value<DateTime?> deadline,
  Value<String?> coverAsset,
  Value<int> rowid,
});
typedef $$GoalsTableUpdateCompanionBuilder = GoalsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<int?> targetCents,
  Value<int> savedCents,
  Value<DateTime?> deadline,
  Value<String?> coverAsset,
  Value<int> rowid,
});

class $$GoalsTableFilterComposer extends Composer<_$AppDatabase, $GoalsTable> {
  $$GoalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetCents => $composableBuilder(
      column: $table.targetCents, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get savedCents => $composableBuilder(
      column: $table.savedCents, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deadline => $composableBuilder(
      column: $table.deadline, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get coverAsset => $composableBuilder(
      column: $table.coverAsset, builder: (column) => ColumnFilters(column));
}

class $$GoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $GoalsTable> {
  $$GoalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetCents => $composableBuilder(
      column: $table.targetCents, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get savedCents => $composableBuilder(
      column: $table.savedCents, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deadline => $composableBuilder(
      column: $table.deadline, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get coverAsset => $composableBuilder(
      column: $table.coverAsset, builder: (column) => ColumnOrderings(column));
}

class $$GoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GoalsTable> {
  $$GoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get targetCents => $composableBuilder(
      column: $table.targetCents, builder: (column) => column);

  GeneratedColumn<int> get savedCents => $composableBuilder(
      column: $table.savedCents, builder: (column) => column);

  GeneratedColumn<DateTime> get deadline =>
      $composableBuilder(column: $table.deadline, builder: (column) => column);

  GeneratedColumn<String> get coverAsset => $composableBuilder(
      column: $table.coverAsset, builder: (column) => column);
}

class $$GoalsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $GoalsTable,
    Goal,
    $$GoalsTableFilterComposer,
    $$GoalsTableOrderingComposer,
    $$GoalsTableAnnotationComposer,
    $$GoalsTableCreateCompanionBuilder,
    $$GoalsTableUpdateCompanionBuilder,
    (Goal, BaseReferences<_$AppDatabase, $GoalsTable, Goal>),
    Goal,
    PrefetchHooks Function()> {
  $$GoalsTableTableManager(_$AppDatabase db, $GoalsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int?> targetCents = const Value.absent(),
            Value<int> savedCents = const Value.absent(),
            Value<DateTime?> deadline = const Value.absent(),
            Value<String?> coverAsset = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              GoalsCompanion(
            id: id,
            name: name,
            targetCents: targetCents,
            savedCents: savedCents,
            deadline: deadline,
            coverAsset: coverAsset,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<int?> targetCents = const Value.absent(),
            Value<int> savedCents = const Value.absent(),
            Value<DateTime?> deadline = const Value.absent(),
            Value<String?> coverAsset = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              GoalsCompanion.insert(
            id: id,
            name: name,
            targetCents: targetCents,
            savedCents: savedCents,
            deadline: deadline,
            coverAsset: coverAsset,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$GoalsTable, Goal>(table),
                    BaseReferences<_$AppDatabase, $GoalsTable, Goal>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$GoalsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $GoalsTable,
    Goal,
    $$GoalsTableFilterComposer,
    $$GoalsTableOrderingComposer,
    $$GoalsTableAnnotationComposer,
    $$GoalsTableCreateCompanionBuilder,
    $$GoalsTableUpdateCompanionBuilder,
    (Goal, BaseReferences<_$AppDatabase, $GoalsTable, Goal>),
    Goal,
    PrefetchHooks Function()>;
typedef $$CategoryRulesTableCreateCompanionBuilder = CategoryRulesCompanion
    Function({
  Value<int> id,
  required String keyword,
  required String walletId,
  required String categoryId,
  Value<int> hitCount,
});
typedef $$CategoryRulesTableUpdateCompanionBuilder = CategoryRulesCompanion
    Function({
  Value<int> id,
  Value<String> keyword,
  Value<String> walletId,
  Value<String> categoryId,
  Value<int> hitCount,
});

class $$CategoryRulesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoryRulesTable> {
  $$CategoryRulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get keyword => $composableBuilder(
      column: $table.keyword, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get hitCount => $composableBuilder(
      column: $table.hitCount, builder: (column) => ColumnFilters(column));
}

class $$CategoryRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoryRulesTable> {
  $$CategoryRulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get keyword => $composableBuilder(
      column: $table.keyword, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get hitCount => $composableBuilder(
      column: $table.hitCount, builder: (column) => ColumnOrderings(column));
}

class $$CategoryRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoryRulesTable> {
  $$CategoryRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get keyword =>
      $composableBuilder(column: $table.keyword, builder: (column) => column);

  GeneratedColumn<String> get walletId =>
      $composableBuilder(column: $table.walletId, builder: (column) => column);

  GeneratedColumn<String> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => column);

  GeneratedColumn<int> get hitCount =>
      $composableBuilder(column: $table.hitCount, builder: (column) => column);
}

class $$CategoryRulesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CategoryRulesTable,
    CategoryRule,
    $$CategoryRulesTableFilterComposer,
    $$CategoryRulesTableOrderingComposer,
    $$CategoryRulesTableAnnotationComposer,
    $$CategoryRulesTableCreateCompanionBuilder,
    $$CategoryRulesTableUpdateCompanionBuilder,
    (
      CategoryRule,
      BaseReferences<_$AppDatabase, $CategoryRulesTable, CategoryRule>
    ),
    CategoryRule,
    PrefetchHooks Function()> {
  $$CategoryRulesTableTableManager(_$AppDatabase db, $CategoryRulesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoryRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoryRulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoryRulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> keyword = const Value.absent(),
            Value<String> walletId = const Value.absent(),
            Value<String> categoryId = const Value.absent(),
            Value<int> hitCount = const Value.absent(),
          }) =>
              CategoryRulesCompanion(
            id: id,
            keyword: keyword,
            walletId: walletId,
            categoryId: categoryId,
            hitCount: hitCount,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String keyword,
            required String walletId,
            required String categoryId,
            Value<int> hitCount = const Value.absent(),
          }) =>
              CategoryRulesCompanion.insert(
            id: id,
            keyword: keyword,
            walletId: walletId,
            categoryId: categoryId,
            hitCount: hitCount,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CategoryRulesTable, CategoryRule>(table),
                    BaseReferences<_$AppDatabase, $CategoryRulesTable,
                        CategoryRule>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CategoryRulesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CategoryRulesTable,
    CategoryRule,
    $$CategoryRulesTableFilterComposer,
    $$CategoryRulesTableOrderingComposer,
    $$CategoryRulesTableAnnotationComposer,
    $$CategoryRulesTableCreateCompanionBuilder,
    $$CategoryRulesTableUpdateCompanionBuilder,
    (
      CategoryRule,
      BaseReferences<_$AppDatabase, $CategoryRulesTable, CategoryRule>
    ),
    CategoryRule,
    PrefetchHooks Function()>;
typedef $$DayThresholdsTableCreateCompanionBuilder = DayThresholdsCompanion
    Function({
  Value<int> id,
  Value<int?> upperCents,
  Value<int?> lowerCents,
});
typedef $$DayThresholdsTableUpdateCompanionBuilder = DayThresholdsCompanion
    Function({
  Value<int> id,
  Value<int?> upperCents,
  Value<int?> lowerCents,
});

class $$DayThresholdsTableFilterComposer
    extends Composer<_$AppDatabase, $DayThresholdsTable> {
  $$DayThresholdsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get upperCents => $composableBuilder(
      column: $table.upperCents, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lowerCents => $composableBuilder(
      column: $table.lowerCents, builder: (column) => ColumnFilters(column));
}

class $$DayThresholdsTableOrderingComposer
    extends Composer<_$AppDatabase, $DayThresholdsTable> {
  $$DayThresholdsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get upperCents => $composableBuilder(
      column: $table.upperCents, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lowerCents => $composableBuilder(
      column: $table.lowerCents, builder: (column) => ColumnOrderings(column));
}

class $$DayThresholdsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DayThresholdsTable> {
  $$DayThresholdsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get upperCents => $composableBuilder(
      column: $table.upperCents, builder: (column) => column);

  GeneratedColumn<int> get lowerCents => $composableBuilder(
      column: $table.lowerCents, builder: (column) => column);
}

class $$DayThresholdsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DayThresholdsTable,
    DayThreshold,
    $$DayThresholdsTableFilterComposer,
    $$DayThresholdsTableOrderingComposer,
    $$DayThresholdsTableAnnotationComposer,
    $$DayThresholdsTableCreateCompanionBuilder,
    $$DayThresholdsTableUpdateCompanionBuilder,
    (
      DayThreshold,
      BaseReferences<_$AppDatabase, $DayThresholdsTable, DayThreshold>
    ),
    DayThreshold,
    PrefetchHooks Function()> {
  $$DayThresholdsTableTableManager(_$AppDatabase db, $DayThresholdsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DayThresholdsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DayThresholdsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DayThresholdsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> upperCents = const Value.absent(),
            Value<int?> lowerCents = const Value.absent(),
          }) =>
              DayThresholdsCompanion(
            id: id,
            upperCents: upperCents,
            lowerCents: lowerCents,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> upperCents = const Value.absent(),
            Value<int?> lowerCents = const Value.absent(),
          }) =>
              DayThresholdsCompanion.insert(
            id: id,
            upperCents: upperCents,
            lowerCents: lowerCents,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$DayThresholdsTable, DayThreshold>(table),
                    BaseReferences<_$AppDatabase, $DayThresholdsTable,
                        DayThreshold>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DayThresholdsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DayThresholdsTable,
    DayThreshold,
    $$DayThresholdsTableFilterComposer,
    $$DayThresholdsTableOrderingComposer,
    $$DayThresholdsTableAnnotationComposer,
    $$DayThresholdsTableCreateCompanionBuilder,
    $$DayThresholdsTableUpdateCompanionBuilder,
    (
      DayThreshold,
      BaseReferences<_$AppDatabase, $DayThresholdsTable, DayThreshold>
    ),
    DayThreshold,
    PrefetchHooks Function()>;
typedef $$MonthlyBudgetsTableCreateCompanionBuilder = MonthlyBudgetsCompanion
    Function({
  required String month,
  required int budgetCents,
  Value<int> rowid,
});
typedef $$MonthlyBudgetsTableUpdateCompanionBuilder = MonthlyBudgetsCompanion
    Function({
  Value<String> month,
  Value<int> budgetCents,
  Value<int> rowid,
});

class $$MonthlyBudgetsTableFilterComposer
    extends Composer<_$AppDatabase, $MonthlyBudgetsTable> {
  $$MonthlyBudgetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get month => $composableBuilder(
      column: $table.month, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get budgetCents => $composableBuilder(
      column: $table.budgetCents, builder: (column) => ColumnFilters(column));
}

class $$MonthlyBudgetsTableOrderingComposer
    extends Composer<_$AppDatabase, $MonthlyBudgetsTable> {
  $$MonthlyBudgetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get month => $composableBuilder(
      column: $table.month, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get budgetCents => $composableBuilder(
      column: $table.budgetCents, builder: (column) => ColumnOrderings(column));
}

class $$MonthlyBudgetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MonthlyBudgetsTable> {
  $$MonthlyBudgetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<int> get budgetCents => $composableBuilder(
      column: $table.budgetCents, builder: (column) => column);
}

class $$MonthlyBudgetsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MonthlyBudgetsTable,
    MonthlyBudget,
    $$MonthlyBudgetsTableFilterComposer,
    $$MonthlyBudgetsTableOrderingComposer,
    $$MonthlyBudgetsTableAnnotationComposer,
    $$MonthlyBudgetsTableCreateCompanionBuilder,
    $$MonthlyBudgetsTableUpdateCompanionBuilder,
    (
      MonthlyBudget,
      BaseReferences<_$AppDatabase, $MonthlyBudgetsTable, MonthlyBudget>
    ),
    MonthlyBudget,
    PrefetchHooks Function()> {
  $$MonthlyBudgetsTableTableManager(
      _$AppDatabase db, $MonthlyBudgetsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MonthlyBudgetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MonthlyBudgetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MonthlyBudgetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> month = const Value.absent(),
            Value<int> budgetCents = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MonthlyBudgetsCompanion(
            month: month,
            budgetCents: budgetCents,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String month,
            required int budgetCents,
            Value<int> rowid = const Value.absent(),
          }) =>
              MonthlyBudgetsCompanion.insert(
            month: month,
            budgetCents: budgetCents,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$MonthlyBudgetsTable, MonthlyBudget>(table),
                    BaseReferences<_$AppDatabase, $MonthlyBudgetsTable,
                        MonthlyBudget>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MonthlyBudgetsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MonthlyBudgetsTable,
    MonthlyBudget,
    $$MonthlyBudgetsTableFilterComposer,
    $$MonthlyBudgetsTableOrderingComposer,
    $$MonthlyBudgetsTableAnnotationComposer,
    $$MonthlyBudgetsTableCreateCompanionBuilder,
    $$MonthlyBudgetsTableUpdateCompanionBuilder,
    (
      MonthlyBudget,
      BaseReferences<_$AppDatabase, $MonthlyBudgetsTable, MonthlyBudget>
    ),
    MonthlyBudget,
    PrefetchHooks Function()>;
typedef $$DataSourceScopesTableCreateCompanionBuilder
    = DataSourceScopesCompanion Function({
  Value<int> id,
  required String scope,
  required String enabledSources,
  Value<bool> crossChannelDedup,
});
typedef $$DataSourceScopesTableUpdateCompanionBuilder
    = DataSourceScopesCompanion Function({
  Value<int> id,
  Value<String> scope,
  Value<String> enabledSources,
  Value<bool> crossChannelDedup,
});

class $$DataSourceScopesTableFilterComposer
    extends Composer<_$AppDatabase, $DataSourceScopesTable> {
  $$DataSourceScopesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get scope => $composableBuilder(
      column: $table.scope, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get enabledSources => $composableBuilder(
      column: $table.enabledSources,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get crossChannelDedup => $composableBuilder(
      column: $table.crossChannelDedup,
      builder: (column) => ColumnFilters(column));
}

class $$DataSourceScopesTableOrderingComposer
    extends Composer<_$AppDatabase, $DataSourceScopesTable> {
  $$DataSourceScopesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get scope => $composableBuilder(
      column: $table.scope, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get enabledSources => $composableBuilder(
      column: $table.enabledSources,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get crossChannelDedup => $composableBuilder(
      column: $table.crossChannelDedup,
      builder: (column) => ColumnOrderings(column));
}

class $$DataSourceScopesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DataSourceScopesTable> {
  $$DataSourceScopesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scope =>
      $composableBuilder(column: $table.scope, builder: (column) => column);

  GeneratedColumn<String> get enabledSources => $composableBuilder(
      column: $table.enabledSources, builder: (column) => column);

  GeneratedColumn<bool> get crossChannelDedup => $composableBuilder(
      column: $table.crossChannelDedup, builder: (column) => column);
}

class $$DataSourceScopesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DataSourceScopesTable,
    DataSourceScope,
    $$DataSourceScopesTableFilterComposer,
    $$DataSourceScopesTableOrderingComposer,
    $$DataSourceScopesTableAnnotationComposer,
    $$DataSourceScopesTableCreateCompanionBuilder,
    $$DataSourceScopesTableUpdateCompanionBuilder,
    (
      DataSourceScope,
      BaseReferences<_$AppDatabase, $DataSourceScopesTable, DataSourceScope>
    ),
    DataSourceScope,
    PrefetchHooks Function()> {
  $$DataSourceScopesTableTableManager(
      _$AppDatabase db, $DataSourceScopesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DataSourceScopesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DataSourceScopesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DataSourceScopesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> scope = const Value.absent(),
            Value<String> enabledSources = const Value.absent(),
            Value<bool> crossChannelDedup = const Value.absent(),
          }) =>
              DataSourceScopesCompanion(
            id: id,
            scope: scope,
            enabledSources: enabledSources,
            crossChannelDedup: crossChannelDedup,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String scope,
            required String enabledSources,
            Value<bool> crossChannelDedup = const Value.absent(),
          }) =>
              DataSourceScopesCompanion.insert(
            id: id,
            scope: scope,
            enabledSources: enabledSources,
            crossChannelDedup: crossChannelDedup,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$DataSourceScopesTable, DataSourceScope>(table),
                    BaseReferences<_$AppDatabase, $DataSourceScopesTable,
                        DataSourceScope>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DataSourceScopesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DataSourceScopesTable,
    DataSourceScope,
    $$DataSourceScopesTableFilterComposer,
    $$DataSourceScopesTableOrderingComposer,
    $$DataSourceScopesTableAnnotationComposer,
    $$DataSourceScopesTableCreateCompanionBuilder,
    $$DataSourceScopesTableUpdateCompanionBuilder,
    (
      DataSourceScope,
      BaseReferences<_$AppDatabase, $DataSourceScopesTable, DataSourceScope>
    ),
    DataSourceScope,
    PrefetchHooks Function()>;
typedef $$OpeningBalancesTableCreateCompanionBuilder = OpeningBalancesCompanion
    Function({
  required String account,
  Value<int> balanceCents,
  required String asOf,
  Value<int> rowid,
});
typedef $$OpeningBalancesTableUpdateCompanionBuilder = OpeningBalancesCompanion
    Function({
  Value<String> account,
  Value<int> balanceCents,
  Value<String> asOf,
  Value<int> rowid,
});

class $$OpeningBalancesTableFilterComposer
    extends Composer<_$AppDatabase, $OpeningBalancesTable> {
  $$OpeningBalancesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get account => $composableBuilder(
      column: $table.account, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get balanceCents => $composableBuilder(
      column: $table.balanceCents, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get asOf => $composableBuilder(
      column: $table.asOf, builder: (column) => ColumnFilters(column));
}

class $$OpeningBalancesTableOrderingComposer
    extends Composer<_$AppDatabase, $OpeningBalancesTable> {
  $$OpeningBalancesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get account => $composableBuilder(
      column: $table.account, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get balanceCents => $composableBuilder(
      column: $table.balanceCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get asOf => $composableBuilder(
      column: $table.asOf, builder: (column) => ColumnOrderings(column));
}

class $$OpeningBalancesTableAnnotationComposer
    extends Composer<_$AppDatabase, $OpeningBalancesTable> {
  $$OpeningBalancesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get account =>
      $composableBuilder(column: $table.account, builder: (column) => column);

  GeneratedColumn<int> get balanceCents => $composableBuilder(
      column: $table.balanceCents, builder: (column) => column);

  GeneratedColumn<String> get asOf =>
      $composableBuilder(column: $table.asOf, builder: (column) => column);
}

class $$OpeningBalancesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $OpeningBalancesTable,
    OpeningBalance,
    $$OpeningBalancesTableFilterComposer,
    $$OpeningBalancesTableOrderingComposer,
    $$OpeningBalancesTableAnnotationComposer,
    $$OpeningBalancesTableCreateCompanionBuilder,
    $$OpeningBalancesTableUpdateCompanionBuilder,
    (
      OpeningBalance,
      BaseReferences<_$AppDatabase, $OpeningBalancesTable, OpeningBalance>
    ),
    OpeningBalance,
    PrefetchHooks Function()> {
  $$OpeningBalancesTableTableManager(
      _$AppDatabase db, $OpeningBalancesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OpeningBalancesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OpeningBalancesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OpeningBalancesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> account = const Value.absent(),
            Value<int> balanceCents = const Value.absent(),
            Value<String> asOf = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OpeningBalancesCompanion(
            account: account,
            balanceCents: balanceCents,
            asOf: asOf,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String account,
            Value<int> balanceCents = const Value.absent(),
            required String asOf,
            Value<int> rowid = const Value.absent(),
          }) =>
              OpeningBalancesCompanion.insert(
            account: account,
            balanceCents: balanceCents,
            asOf: asOf,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$OpeningBalancesTable, OpeningBalance>(table),
                    BaseReferences<_$AppDatabase, $OpeningBalancesTable,
                        OpeningBalance>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$OpeningBalancesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $OpeningBalancesTable,
    OpeningBalance,
    $$OpeningBalancesTableFilterComposer,
    $$OpeningBalancesTableOrderingComposer,
    $$OpeningBalancesTableAnnotationComposer,
    $$OpeningBalancesTableCreateCompanionBuilder,
    $$OpeningBalancesTableUpdateCompanionBuilder,
    (
      OpeningBalance,
      BaseReferences<_$AppDatabase, $OpeningBalancesTable, OpeningBalance>
    ),
    OpeningBalance,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
  $$WalletsTableTableManager get wallets =>
      $$WalletsTableTableManager(_db, _db.wallets);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$CategoryDimTableTableManager get categoryDim =>
      $$CategoryDimTableTableManager(_db, _db.categoryDim);
  $$DailyAggsTableTableManager get dailyAggs =>
      $$DailyAggsTableTableManager(_db, _db.dailyAggs);
  $$GoalsTableTableManager get goals =>
      $$GoalsTableTableManager(_db, _db.goals);
  $$CategoryRulesTableTableManager get categoryRules =>
      $$CategoryRulesTableTableManager(_db, _db.categoryRules);
  $$DayThresholdsTableTableManager get dayThresholds =>
      $$DayThresholdsTableTableManager(_db, _db.dayThresholds);
  $$MonthlyBudgetsTableTableManager get monthlyBudgets =>
      $$MonthlyBudgetsTableTableManager(_db, _db.monthlyBudgets);
  $$DataSourceScopesTableTableManager get dataSourceScopes =>
      $$DataSourceScopesTableTableManager(_db, _db.dataSourceScopes);
  $$OpeningBalancesTableTableManager get openingBalances =>
      $$OpeningBalancesTableTableManager(_db, _db.openingBalances);
}
