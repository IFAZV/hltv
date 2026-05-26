/**
 * CS 赛事数据展示 - 交互逻辑
 */
document.addEventListener('DOMContentLoaded', function () {

  // ===== 首页交互 =====
  // 比赛卡片点击跳转
  document.querySelectorAll('.match-card').forEach(function (card) {
    card.addEventListener('click', function () {
      // 实际应用中：window.location.href = 'match-details.html?id=' + matchId;
      alert('这里可以跳转到比赛详情页面');
    });
  });

  // 选手排名行点击跳转
  document.querySelectorAll('.player-ranking-table tbody tr').forEach(function (row) {
    row.addEventListener('click', function () {
      // 实际应用中：window.location.href = 'player-details.html?id=' + playerId;
      alert('这里可以跳转到选手详情页面');
    });
  });

  // 战队排名行点击跳转（事件委托，支持动态渲染）
  document.addEventListener('click', function (e) {
    var row = e.target.closest('.ranking-table tbody tr');
    if (row && row.dataset.tid) {
      window.location.href = '/hltv/team/' + row.dataset.tid;
    }
  });

  // ===== 战队详情页交互 =====
  // 战绩筛选 Tabs
  var matchTabs = document.querySelectorAll('.match-tab');
  var matchRows = document.querySelectorAll('.match-row');

  if (matchTabs.length > 0) {
    matchTabs.forEach(function (tab) {
      tab.addEventListener('click', function () {
        // 移除所有 active
        matchTabs.forEach(function (t) { t.classList.remove('active'); });
        // 设置当前 active
        tab.classList.add('active');

        var filter = tab.textContent.trim();

        matchRows.forEach(function (row) {
          if (filter === '全部') {
            row.style.display = 'flex';
          } else if (filter === '胜场') {
            row.style.display = row.querySelector('.result-indicator.win') ? 'flex' : 'none';
          } else if (filter === '败场') {
            row.style.display = row.querySelector('.result-indicator.loss') ? 'flex' : 'none';
          }
        });
      });
    });
  }

  // 队员卡片点击跳转
  document.querySelectorAll('.player-card').forEach(function (card) {
    card.addEventListener('click', function () {
      // 实际应用中：window.location.href = 'player-details.html?id=' + playerId;
      alert('这里可以跳转到选手详情页面');
    });
  });

  // 战绩行点击跳转
  document.querySelectorAll('.match-row').forEach(function (row) {
    row.addEventListener('click', function () {
      // 实际应用中：window.location.href = 'match-details.html?id=' + matchId;
      alert('这里可以跳转到比赛详情页面');
    });
  });

  // 地图柱状条入场动画
  observeMapBars();

});

/**
 * 使用 IntersectionObserver 实现地图柱状条滚动入场动画
 */
function observeMapBars() {
  var mapBars = document.querySelectorAll('.map-bar-fill');
  if (mapBars.length === 0) return;

  mapBars.forEach(function (bar) {
    // 记录目标宽度
    var targetWidth = bar.style.width;
    bar.style.width = '0%';
    bar.dataset.targetWidth = targetWidth;
  });

  var observer = new IntersectionObserver(function (entries) {
    entries.forEach(function (entry) {
      if (entry.isIntersecting) {
        var bar = entry.target;
        bar.style.width = bar.dataset.targetWidth;
        observer.unobserve(bar);
      }
    });
  }, { threshold: 0.3 });

  mapBars.forEach(function (bar) {
    observer.observe(bar);
  });
}
