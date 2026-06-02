/**
 * CS赛事数据 - 共享前端组件
 * 提供统一的 Header、Footer、状态指示器等复用组件
 * 所有页面只需引入此文件即可使用
 */
(function (global) {
  'use strict';

  /* ================================================================
   * 导航配置
   * ================================================================ */
  var NAV_ITEMS = [
    { href: '/hltv/',           label: '首页', key: 'home' },
    { href: '/hltv/team',       label: '战队', key: 'team' },
    { href: '/hltv/player',     label: '选手', key: 'player' },
    { href: '/hltv/tournament', label: '赛事', key: 'tournament' }
  ];

  /* ================================================================
   * 页面壳层（Header + Footer）
   * 各页 HTML 占位：<header id="site-header"></header>
   *                    <footer id="site-footer"></footer>
   * 引入本文件后调用 HLTV.initPage('home'|'team'|...) 即可。
   * ================================================================ */
  function renderHeader(activeKey) {
    var header = document.getElementById('site-header');
    if (!header) return;

    var navHtml = '';
    NAV_ITEMS.forEach(function (item) {
      var cls = item.key === activeKey ? ' class="active"' : '';
      navHtml += '<li><a href="' + item.href + '"' + cls + '>' + item.label + '</a></li>';
    });

    header.innerHTML =
      '<h1><a href="/hltv/" class="site-brand gradient-text">CS 赛事数据</a></h1>' +
      '<div class="header-right">' +
        '<div id="auth-nav" class="auth-nav auth-nav-loading"><span class="auth-nav-placeholder">…</span></div>' +
        '<nav><ul>' + navHtml + '</ul></nav>' +
      '</div>';
    header.className = 'fade';
  }

  /* ================================================================
   * 注入 Footer
   * ================================================================ */
  function renderFooter() {
    var footer = document.getElementById('site-footer');
    if (!footer) return;
    footer.innerHTML =
      '<p>CS 赛事数据展示 &copy; 2026 - 数据仅供参考</p>' +
      '<p class="footer-dev">lmx开发</p>';
  }

  function api(url, options) {
    options = options || {};
    options.credentials = 'same-origin';
    return fetch(url, options).then(function (res) {
      return res.json();
    });
  }

  function renderAuthNav() {
    var authDiv = document.getElementById('auth-nav');
    if (!authDiv) return;

    api('/hltv/api/user/me').then(function (body) {
      authDiv.classList.remove('auth-nav-loading');
      if (body.success && body.data) {
        var html = '<span class="user-pill">' + escapeHtml(body.data.username) + '</span>';
        if (body.data.role === 'SUPER_ADMIN') {
          html += '<a href="/hltv/admin/users" class="auth-link auth-link-muted">审核</a>';
        }
        html += '<a href="#" id="logout-link" class="auth-link auth-link-muted">退出</a>';
        authDiv.innerHTML = html;
        var logout = document.getElementById('logout-link');
        if (logout) {
          logout.addEventListener('click', function (e) {
            e.preventDefault();
            api('/hltv/api/user/logout', { method: 'POST' }).then(function () {
              window.location.href = '/hltv/login';
            });
          });
        }
      } else {
        authDiv.innerHTML =
          '<a href="/hltv/login" class="auth-btn auth-btn-ghost">登录</a>' +
          '<a href="/hltv/register" class="auth-btn auth-btn-primary">注册</a>';
      }
    }).catch(function () {
      authDiv.classList.remove('auth-nav-loading');
      authDiv.innerHTML =
        '<a href="/hltv/login" class="auth-btn auth-btn-ghost">登录</a>' +
        '<a href="/hltv/register" class="auth-btn auth-btn-primary">注册</a>';
    });
  }

  function initPage(activeKey) {
    renderHeader(activeKey);
    renderFooter();
    renderAuthNav();
  }

  /* ================================================================
   * 工具函数
   * ================================================================ */
  function escapeHtml(str) {
    var div = document.createElement('div');
    div.appendChild(document.createTextNode(str));
    return div.innerHTML;
  }

  function rankClass(rank) {
    if (rank === 1) return ' top1';
    if (rank === 2) return ' top2';
    if (rank === 3) return ' top3';
    return '';
  }

  /* ================================================================
   * 通用 Spinner HTML 字符串
   * ================================================================ */
  var SPINNER_HTML = '<div class="spinner"></div>';

  /* ================================================================
   * 通用状态 DOM 生成器
   * ================================================================ */
  function createLoading(el, text) {
    el.innerHTML = SPINNER_HTML + '<div>' + (text || '加载中...') + '</div>';
    el.className = 'status-message fade';
    el.style.display = '';
  }

  function createError(el, text, detail) {
    el.innerHTML =
      '<div>&#x26A0; ' + (text || '数据加载失败') + '</div>' +
      '<div style="margin-top:8px;font-size:0.85em;">' + (detail || '请检查网络连接后刷新重试') + '</div>';
    el.className = 'status-message error fade';
    el.style.display = '';
  }

  function createEmpty(el, text) {
    el.innerHTML = '<div>' + (text || '暂无数据') + '</div>';
    el.className = 'status-message fade';
    el.style.display = '';
  }

  /* ================================================================
   * 战队 Logo 映射（静态数据用，后续走 API 返回 logoUrl）
   * ================================================================ */
  var TEAM_LOGOS = {
    'Team Vitality':    'https://img-cdn.hltv.org/team/logo/4608-TeamVitality.png',
    'Team Spirit':      'https://img-cdn.hltv.org/team/logo/4869-TeamSpirit.png',
    'Natus Vincere':    'https://img-cdn.hltv.org/team/logo/4608-NatusVincere.png',
    'G2 Esports':       'https://img-cdn.hltv.org/team/logo/5995-G2Esports.png',
    'Cloud9':           'https://img-cdn.hltv.org/team/logo/5752-Cloud9.png',
    'Astralis':         'https://img-cdn.hltv.org/team/logo/6665-Astralis.png',
    'FaZe Clan':        'https://img-cdn.hltv.org/team/logo/6667-FaZeClan.png',
    'Team Liquid':      'https://img-cdn.hltv.org/team/logo/5973-TeamLiquid.png',
    'Heroic':           'https://img-cdn.hltv.org/team/logo/7175-Heroic.png',
    'Team Falcons':     'https://img-cdn.hltv.org/team/logo/10550-TeamFalcons.png',
    'Eternal Fire':     'https://img-cdn.hltv.org/team/logo/7441-EternalFire.png',
    'MOUZ':             'https://img-cdn.hltv.org/team/logo/4494-MOUZ.png'
  };

  function getTeamLogoUrl(teamName) {
    return TEAM_LOGOS[teamName] || '';
  }

  function buildTeamLogoHtml(teamName) {
    var logoUrl = getTeamLogoUrl(teamName);
    if (logoUrl) {
      return '<img class="team-logo-tiny" src="' + escapeHtml(logoUrl) + '" alt="' + escapeHtml(teamName) + '" loading="lazy" onerror="this.style.display=\'none\';this.nextElementSibling.style.display=\'\';" />' +
             '<span class="team-logo-tiny-placeholder" style="display:none;">' + escapeHtml(teamName.charAt(0).toUpperCase()) + '</span>';
    }
    return '<span class="team-logo-tiny-placeholder">' + escapeHtml(teamName.charAt(0).toUpperCase()) + '</span>';
  }

  /** 静态资源路径 → 站点绝对路径（避免 SPA 子路径下相对路径错位） */
  function resolveAssetUrl(path) {
    if (!path) return '';
    if (/^https?:\/\//i.test(path)) return path;
    if (path.charAt(0) === '/') return path;
    return '/hltv/' + path.replace(/^\//, '');
  }

  function buildPlayerAvatarHtml(photoUrl, name, className) {
    className = className || 'player-avatar';
    var initial = (name || '?').charAt(0).toUpperCase();
    var src = resolveAssetUrl(photoUrl);
    if (src) {
      return '<img class="' + className + '" src="' + escapeHtml(src) + '" alt="' + escapeHtml(name || '') + '" loading="lazy" ' +
        'onerror="var ph=document.createElement(\'div\');ph.className=\'' + className + ' player-avatar-fallback\';' +
        'ph.textContent=(this.alt||\'?\').charAt(0).toUpperCase();this.replaceWith(ph);" />';
    }
    return '<div class="' + className + ' player-avatar-fallback">' + escapeHtml(initial) + '</div>';
  }

  /* ================================================================
   * 导出
   * ================================================================ */
  global.HLTV = {
    initPage: initPage,
    api: api,
    renderHeader: renderHeader,
    renderFooter: renderFooter,
    escapeHtml: escapeHtml,
    rankClass: rankClass,
    createLoading: createLoading,
    createError: createError,
    createEmpty: createEmpty,
    getTeamLogoUrl: getTeamLogoUrl,
    buildTeamLogoHtml: buildTeamLogoHtml,
    resolveAssetUrl: resolveAssetUrl,
    buildPlayerAvatarHtml: buildPlayerAvatarHtml,
    NAV_ITEMS: NAV_ITEMS
  };

})(window);
