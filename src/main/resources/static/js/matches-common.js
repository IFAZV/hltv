/**
 * 比赛模块共享工具（列表 / 详情）
 */
(function (global) {
  'use strict';

  var STAGE_LABELS = {
    S1: '瑞士轮 S1',
    S2: '瑞士轮 S2',
    S3: '传奇组 S3',
    QF: '四分之一决赛',
    SF: '半决赛',
    GF: '总决赛'
  };

  var PLAYOFF_STAGES = ['QF', 'SF', 'GF'];

  /** Major 三阶段 Tab 对应 match_stage（Playoffs 含传奇组 S3 + 淘汰赛） */
  var MAJOR_STAGE_MATCH_CODES = [
    ['S1'],
    ['S2'],
    ['S3', 'QF', 'SF', 'GF']
  ];

  var PLAYOFF_MATCH_GROUPS = [
    { key: 'PO', title: '淘汰赛', codes: ['QF', 'SF', 'GF'] },
    { key: 'S3', title: '传奇组瑞士轮', codes: ['S3'] }
  ];

  var STATUS_LABEL = { 0: '未开始', 1: '进行中', 2: '已结束' };

  function stageLabel(code) {
    if (!code) return '';
    return STAGE_LABELS[code] || code;
  }

  function isPlayoffStage(code) {
    return PLAYOFF_STAGES.indexOf(code) >= 0;
  }

  function formatMatchTime(t) {
    if (!t) return '时间待定';
    var s = String(t).replace('T', ' ');
    return s.length > 16 ? s.substring(0, 16) : s;
  }

  function formatDateOnly(t) {
    if (!t) return '日期待定';
    return String(t).substring(0, 10);
  }

  function seriesScoreText(m) {
    if (m.status === 0) return 'VS';
    return m.team1Point + ' : ' + m.team2Point;
  }

  function isWinner(m, side) {
    if (m.status === 0 || m.winnerTid == null) return false;
    return side === 1 ? m.winnerTid === m.tid1 : m.winnerTid === m.tid2;
  }

  function matchesStageFilter(m, stageKey) {
    if (!stageKey || stageKey === 'all') return true;
    if (stageKey === 'PO') return isPlayoffStage(m.matchStage);
    return m.matchStage === stageKey;
  }

  function matchesStatusFilter(m, statusKey) {
    if (statusKey === 'all' || statusKey === undefined) return true;
    return m.status === parseInt(statusKey, 10);
  }

  function sortByRatingDesc(players) {
    return (players || []).slice().sort(function (a, b) {
      return (b.rating || 0) - (a.rating || 0);
    });
  }

  function splitMapPlayers(map, tid1, tid2) {
    var team1 = [];
    var team2 = [];
    (map.players || []).forEach(function (p) {
      if (p.tid === tid1) team1.push(p);
      else if (p.tid === tid2) team2.push(p);
      else team1.push(p);
    });
    return {
      team1: sortByRatingDesc(team1),
      team2: sortByRatingDesc(team2)
    };
  }

  function uniqueTournaments(matches) {
    var map = {};
    (matches || []).forEach(function (m) {
      if (m.tournamentId && m.tournamentName) {
        map[m.tournamentId] = m.tournamentName;
      }
    });
    return Object.keys(map).map(function (id) {
      return { id: parseInt(id, 10), name: map[id] };
    });
  }

  function groupByDate(matches) {
    var groups = [];
    var lastDate = null;
    matches.forEach(function (m) {
      var d = formatDateOnly(m.matchTime);
      if (d !== lastDate) {
        groups.push({ date: d, items: [] });
        lastDate = d;
      }
      groups[groups.length - 1].items.push(m);
    });
    return groups;
  }

  function filterByStageCodes(matches, codes) {
    if (!codes || !codes.length) return [];
    return (matches || []).filter(function (m) {
      return codes.indexOf(m.matchStage) >= 0;
    });
  }

  function sortMatchesDesc(matches) {
    return (matches || []).slice().sort(function (a, b) {
      var ta = a.matchTime ? new Date(a.matchTime).getTime() : 0;
      var tb = b.matchTime ? new Date(b.matchTime).getTime() : 0;
      return tb - ta;
    });
  }

  function buildTeamLogoHtml(logoUrl, teamName, esc) {
    if (logoUrl) {
      return '<img src="' + esc(logoUrl) + '" alt="' + esc(teamName) + '" class="team-logo" loading="lazy" onerror="this.style.display=\'none\'" />';
    }
    var initial = (teamName || '?').charAt(0).toUpperCase();
    return '<div class="team-logo" style="display:flex;align-items:center;justify-content:center;' +
      'background:linear-gradient(135deg,#6366f1,#8b5cf6);color:#fff;font-weight:700;font-size:1.4rem;">' +
      esc(initial) + '</div>';
  }

  /**
   * 首页「近期比赛」卡片（沿用 index.html / style.css 布局）
   */
  function buildIndexMatchCard(m, esc) {
    esc = esc || function (s) { return String(s); };
    var card = document.createElement('div');
    card.className = 'match-card frosted';
    card.dataset.matchId = m.matchId;

    var stageCls = isPlayoffStage(m.matchStage) ? 'stage-tag playoff' : 'stage-tag';
    var scoreCenter = m.status === 0 ? 'VS' : (m.team1Point + ' : ' + m.team2Point);

    card.innerHTML =
      '<div class="match-header">' +
        '<span>' + esc(m.tournamentName || '未知赛事') + '</span>' +
        '<span>BO' + (m.boN || '?') + '</span>' +
      '</div>' +
      '<div class="teams">' +
        '<div class="team">' +
          buildTeamLogoHtml(m.team1LogoUrl, m.team1Name, esc) +
          '<div class="team-name">' + esc(m.team1Name || 'TBD') + '</div>' +
        '</div>' +
        '<div class="match-score-center">' + esc(scoreCenter) + '</div>' +
        '<div class="team">' +
          buildTeamLogoHtml(m.team2LogoUrl, m.team2Name, esc) +
          '<div class="team-name">' + esc(m.team2Name || 'TBD') + '</div>' +
        '</div>' +
      '</div>' +
      '<div class="match-stage-row">' +
        '<span class="' + stageCls + '">' + esc(stageLabel(m.matchStage)) + '</span>' +
      '</div>' +
      '<div class="match-footer">' +
        '<span>' + esc(formatDateOnly(m.matchTime)) + '</span>' +
      '</div>';

    card.addEventListener('click', function () {
      window.location.href = '/hltv/matches/' + m.matchId;
    });
    return card;
  }

  function renderIndexMatchGrid(container, matches, limit, esc) {
    if (!container) return;
    container.innerHTML = '';
    var list = sortMatchesDesc(matches).slice(0, limit || 3);
    list.forEach(function (m) {
      container.appendChild(buildIndexMatchCard(m, esc));
    });
  }

  /**
   * 将比赛列表渲染到容器（需页面已引入 matches.css 或内联样式类名）
   */
  function renderMatchList(container, matches, esc) {
    if (!container) return;
    container.innerHTML = '';
    var list = sortMatchesDesc(matches);
    if (!list.length) {
      container.innerHTML = '<p class="match-empty-hint">该阶段暂无比赛记录</p>';
      return;
    }
    var groups = groupByDate(list);
    var grid = document.createElement('div');
    grid.className = 'match-card-list';
    groups.forEach(function (g) {
      var dateEl = document.createElement('div');
      dateEl.className = 'match-date-heading';
      dateEl.textContent = g.date;
      grid.appendChild(dateEl);
      g.items.forEach(function (m) {
        grid.appendChild(buildMatchCard(m, esc));
      });
    });
    container.appendChild(grid);
  }

  function buildMatchCard(m, esc) {
    esc = esc || function (s) { return String(s); };
    var card = document.createElement('div');
    card.className = 'match-card frosted';
    card.addEventListener('click', function (e) {
      if (e.target.closest('a')) return;
      window.location.href = '/hltv/matches/' + m.matchId;
    });

    var t1Win = isWinner(m, 1);
    var t2Win = isWinner(m, 2);
    var stageCls = isPlayoffStage(m.matchStage) ? 'stage-tag playoff' : 'stage-tag';

    card.innerHTML =
      '<div class="match-card-top">' +
        '<span class="' + stageCls + '">' + esc(stageLabel(m.matchStage)) + '</span>' +
        '<span>BO' + (m.boN || '?') + '</span>' +
        '<span class="status-badge s' + m.status + '">' + esc(STATUS_LABEL[m.status] || '') + '</span>' +
      '</div>' +
      '<div class="match-versus">' +
        '<div class="match-team' + (t1Win ? ' winner' : '') + '">' +
          '<img src="' + esc(m.team1LogoUrl || '') + '" alt="" loading="lazy" onerror="this.style.display=\'none\'" />' +
          '<a class="match-team-name" href="/hltv/team/' + m.tid1 + '" onclick="event.stopPropagation()">' +
            esc(m.team1Name || 'TBD') + '</a>' +
        '</div>' +
        '<div class="match-score">' + esc(seriesScoreText(m)) + '</div>' +
        '<div class="match-team' + (t2Win ? ' winner' : '') + '">' +
          '<img src="' + esc(m.team2LogoUrl || '') + '" alt="" loading="lazy" onerror="this.style.display=\'none\'" />' +
          '<a class="match-team-name" href="/hltv/team/' + m.tid2 + '" onclick="event.stopPropagation()">' +
            esc(m.team2Name || 'TBD') + '</a>' +
        '</div>' +
      '</div>' +
      '<div class="match-time-line">' + esc(formatMatchTime(m.matchTime)) + '</div>';
    return card;
  }

  global.HLTV_MATCH = {
    STAGE_LABELS: STAGE_LABELS,
    PLAYOFF_STAGES: PLAYOFF_STAGES,
    MAJOR_STAGE_MATCH_CODES: MAJOR_STAGE_MATCH_CODES,
    PLAYOFF_MATCH_GROUPS: PLAYOFF_MATCH_GROUPS,
    STATUS_LABEL: STATUS_LABEL,
    stageLabel: stageLabel,
    isPlayoffStage: isPlayoffStage,
    formatMatchTime: formatMatchTime,
    formatDateOnly: formatDateOnly,
    seriesScoreText: seriesScoreText,
    isWinner: isWinner,
    matchesStageFilter: matchesStageFilter,
    matchesStatusFilter: matchesStatusFilter,
    sortByRatingDesc: sortByRatingDesc,
    splitMapPlayers: splitMapPlayers,
    uniqueTournaments: uniqueTournaments,
    groupByDate: groupByDate,
    filterByStageCodes: filterByStageCodes,
    sortMatchesDesc: sortMatchesDesc,
    renderMatchList: renderMatchList,
    buildMatchCard: buildMatchCard,
    buildIndexMatchCard: buildIndexMatchCard,
    renderIndexMatchGrid: renderIndexMatchGrid
  };
})(window);
