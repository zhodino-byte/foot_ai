enum FootballPosition {
  cb('CB', 'Corner Back'),
  wr('WR', 'Wide Receiver'),
  rb('RB', 'Running Back'),
  qb('QB', 'Quarterback'),
  te('TE', 'Tight End'),
  k('K', 'Kicker'),
  p('P', 'Punter'),
  ls('LS', 'Long Snapper'),
  c('C', 'Center'),
  g('G', 'Guard'),
  t('T', 'Tackle'),
  dt('DT', 'Defensive Tackle'),
  ol('OL', 'Offensive Line'),
  dl('DL', 'Defensive Line');

  const FootballPosition(this.code, this.fullName);

  final String code;
  final String fullName;
}
