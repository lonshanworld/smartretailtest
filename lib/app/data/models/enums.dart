enum Gender {
  male,
  female,
  others,
  unspecified,
}

enum ActivateStatus {
  activated,
  deactivated,
}

enum MemberRole {
  staff,
  admin,
  owner,
}

enum ItemRole {
  category,
  subCategory,
  type,
  item,
}

enum StockHistoryType {
  checkOut,
  stockIn,
}

enum DeliveryType {
  inPerson,
  online,
  delivery,
}

enum PromotionLevel {
  buyXGetY,
  freeShipping,
  thresholdDiscount,
  durationDiscount,
  categoryDiscount,
  firstTime,
  bundle,
}

enum PromotionType {
  fixed,
  percentage,
}

enum PromotionStatus {
  active,
  inactive,
}

enum TransactionStatus {
  completed,
  pending,
  failed,
  refunded,
  cancelled,
}

enum CardType {
  visa,
  mastercard,
  amax,
}

enum UniqueItemLocation {
  central,
  shop,
}
