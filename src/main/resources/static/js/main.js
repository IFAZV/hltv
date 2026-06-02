/**
 * CS 赛事数据展示 - 交互逻辑
 */
document.addEventListener('DOMContentLoaded', function () {

  // 战队 / 选手排名行点击跳转（事件委托，支持动态渲染）
  document.addEventListener('click', function (e) {
    var teamRow = e.target.closest('.ranking-table tbody tr');
    if (teamRow && teamRow.dataset.tid) {
      window.location.href = '/hltv/team/' + teamRow.dataset.tid;
      return;
    }
    var playerRow = e.target.closest('.player-table tbody tr, .player-ranking-table tbody tr');
    if (playerRow && playerRow.dataset.pid) {
      window.location.href = '/hltv/player/' + playerRow.dataset.pid;
    }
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
