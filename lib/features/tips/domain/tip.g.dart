// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tip.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetTipCollection on Isar {
  IsarCollection<Tip> get tips => this.collection();
}

const TipSchema = CollectionSchema(
  name: r'Tip',
  id: -678105222514824052,
  properties: {
    r'ageRange': PropertySchema(
      id: 0,
      name: r'ageRange',
      type: IsarType.string,
    ),
    r'sheikhTip': PropertySchema(
      id: 1,
      name: r'sheikhTip',
      type: IsarType.string,
    ),
    r'studentTip': PropertySchema(
      id: 2,
      name: r'studentTip',
      type: IsarType.string,
    )
  },
  estimateSize: _tipEstimateSize,
  serialize: _tipSerialize,
  deserialize: _tipDeserialize,
  deserializeProp: _tipDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _tipGetId,
  getLinks: _tipGetLinks,
  attach: _tipAttach,
  version: '3.1.0+1',
);

int _tipEstimateSize(
  Tip object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.ageRange.length * 3;
  bytesCount += 3 + object.sheikhTip.length * 3;
  bytesCount += 3 + object.studentTip.length * 3;
  return bytesCount;
}

void _tipSerialize(
  Tip object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.ageRange);
  writer.writeString(offsets[1], object.sheikhTip);
  writer.writeString(offsets[2], object.studentTip);
}

Tip _tipDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Tip();
  object.ageRange = reader.readString(offsets[0]);
  object.id = id;
  object.sheikhTip = reader.readString(offsets[1]);
  object.studentTip = reader.readString(offsets[2]);
  return object;
}

P _tipDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _tipGetId(Tip object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _tipGetLinks(Tip object) {
  return [];
}

void _tipAttach(IsarCollection<dynamic> col, Id id, Tip object) {
  object.id = id;
}

extension TipQueryWhereSort on QueryBuilder<Tip, Tip, QWhere> {
  QueryBuilder<Tip, Tip, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension TipQueryWhere on QueryBuilder<Tip, Tip, QWhereClause> {
  QueryBuilder<Tip, Tip, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<Tip, Tip, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Tip, Tip, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Tip, Tip, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension TipQueryFilter on QueryBuilder<Tip, Tip, QFilterCondition> {
  QueryBuilder<Tip, Tip, QAfterFilterCondition> ageRangeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ageRange',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> ageRangeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ageRange',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> ageRangeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ageRange',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> ageRangeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ageRange',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> ageRangeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'ageRange',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> ageRangeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'ageRange',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> ageRangeContains(String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'ageRange',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> ageRangeMatches(String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'ageRange',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> ageRangeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ageRange',
        value: '',
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> ageRangeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'ageRange',
        value: '',
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> sheikhTipEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sheikhTip',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> sheikhTipGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sheikhTip',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> sheikhTipLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sheikhTip',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> sheikhTipBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sheikhTip',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> sheikhTipStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'sheikhTip',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> sheikhTipEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'sheikhTip',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> sheikhTipContains(String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'sheikhTip',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> sheikhTipMatches(String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'sheikhTip',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> sheikhTipIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sheikhTip',
        value: '',
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> sheikhTipIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'sheikhTip',
        value: '',
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> studentTipEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'studentTip',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> studentTipGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'studentTip',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> studentTipLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'studentTip',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> studentTipBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'studentTip',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> studentTipStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'studentTip',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> studentTipEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'studentTip',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> studentTipContains(String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'studentTip',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> studentTipMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'studentTip',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> studentTipIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'studentTip',
        value: '',
      ));
    });
  }

  QueryBuilder<Tip, Tip, QAfterFilterCondition> studentTipIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'studentTip',
        value: '',
      ));
    });
  }
}

extension TipQueryObject on QueryBuilder<Tip, Tip, QFilterCondition> {}

extension TipQueryLinks on QueryBuilder<Tip, Tip, QFilterCondition> {}

extension TipQuerySortBy on QueryBuilder<Tip, Tip, QSortBy> {
  QueryBuilder<Tip, Tip, QAfterSortBy> sortByAgeRange() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageRange', Sort.asc);
    });
  }

  QueryBuilder<Tip, Tip, QAfterSortBy> sortByAgeRangeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageRange', Sort.desc);
    });
  }

  QueryBuilder<Tip, Tip, QAfterSortBy> sortBySheikhTip() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sheikhTip', Sort.asc);
    });
  }

  QueryBuilder<Tip, Tip, QAfterSortBy> sortBySheikhTipDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sheikhTip', Sort.desc);
    });
  }

  QueryBuilder<Tip, Tip, QAfterSortBy> sortByStudentTip() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'studentTip', Sort.asc);
    });
  }

  QueryBuilder<Tip, Tip, QAfterSortBy> sortByStudentTipDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'studentTip', Sort.desc);
    });
  }
}

extension TipQuerySortThenBy on QueryBuilder<Tip, Tip, QSortThenBy> {
  QueryBuilder<Tip, Tip, QAfterSortBy> thenByAgeRange() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageRange', Sort.asc);
    });
  }

  QueryBuilder<Tip, Tip, QAfterSortBy> thenByAgeRangeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageRange', Sort.desc);
    });
  }

  QueryBuilder<Tip, Tip, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Tip, Tip, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Tip, Tip, QAfterSortBy> thenBySheikhTip() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sheikhTip', Sort.asc);
    });
  }

  QueryBuilder<Tip, Tip, QAfterSortBy> thenBySheikhTipDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sheikhTip', Sort.desc);
    });
  }

  QueryBuilder<Tip, Tip, QAfterSortBy> thenByStudentTip() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'studentTip', Sort.asc);
    });
  }

  QueryBuilder<Tip, Tip, QAfterSortBy> thenByStudentTipDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'studentTip', Sort.desc);
    });
  }
}

extension TipQueryWhereDistinct on QueryBuilder<Tip, Tip, QDistinct> {
  QueryBuilder<Tip, Tip, QDistinct> distinctByAgeRange(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ageRange', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Tip, Tip, QDistinct> distinctBySheikhTip(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sheikhTip', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Tip, Tip, QDistinct> distinctByStudentTip(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'studentTip', caseSensitive: caseSensitive);
    });
  }
}

extension TipQueryProperty on QueryBuilder<Tip, Tip, QQueryProperty> {
  QueryBuilder<Tip, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Tip, String, QQueryOperations> ageRangeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ageRange');
    });
  }

  QueryBuilder<Tip, String, QQueryOperations> sheikhTipProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sheikhTip');
    });
  }

  QueryBuilder<Tip, String, QQueryOperations> studentTipProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'studentTip');
    });
  }
}
