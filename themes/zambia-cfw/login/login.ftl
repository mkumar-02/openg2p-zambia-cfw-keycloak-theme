<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('username','password') displayInfo=realm.password && realm.registrationAllowed && !registrationDisabled??; section>

<#if section = "header">
    ${msg("loginTitle",(realm.displayName!''))}

<#elseif section = "form">
<style>
  @import url('https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap');

  /* ── GLOBAL FONT OVERRIDE — beats PatternFly completely ── */
  .cfw-container, .cfw-container * {
    font-family: 'DM Sans', sans-serif !important;
    -webkit-font-smoothing: antialiased;
    -moz-osx-font-smoothing: grayscale;
  }
  .cfw-container .cfw-hero-title,
  .cfw-container .cfw-hero-title * {
    font-family: 'DM Serif Display', serif !important;
    font-weight: 400 !important;
  }

  :root{
    --green-600:#16a34a;
    --green-700:#15803d;
    --green-900:#14532d;
    --orange-500:#ff6900;
    --text:#103b28;
    --muted:#4d6b5b;
    --border:#d9ece0;
    --shadow:0 18px 45px rgba(16,59,40,.10);
  }

  *, *::before, *::after { margin:0; padding:0; box-sizing:border-box; }

  html, body {
    width:100% !important; height:100% !important;
    overflow:hidden !important;
    font-family:'DM Sans',sans-serif !important;
    background:#fff !important;
    color:var(--text) !important;
    position:relative;
  }

  /* Flatten all Keycloak/PatternFly wrappers */
  .pf-v5-c-login,.pf-v5-c-login__container,.pf-v5-c-login__main,
  .pf-v5-c-login__main-body,.pf-v5-c-login__main-footer,
  .pf-v5-c-login__main-header,.pf-v5-c-login__header,
  .pf-v5-c-login__footer,#kc-header,#kc-header-wrapper{
    display:contents !important;
  }

  /* animated blobs on body */
  body::before, body::after {
    content:""; position:fixed; border-radius:50%;
    pointer-events:none; z-index:0; filter:blur(10px);
  }
  body::before {
    width:460px; height:460px; top:-140px; left:-120px;
    background:radial-gradient(circle, rgba(22,163,74,.12) 0%, rgba(22,163,74,0) 70%);
    animation:blobFloat1 12s ease-in-out infinite;
  }
  body::after {
    width:420px; height:420px; right:-120px; bottom:-140px;
    background:radial-gradient(circle, rgba(255,105,0,.12) 0%, rgba(255,105,0,0) 72%);
    animation:blobFloat2 14s ease-in-out infinite;
  }
  @keyframes blobFloat1{ 0%,100%{transform:translate(0,0);} 50%{transform:translate(30px,20px);} }
  @keyframes blobFloat2{ 0%,100%{transform:translate(0,0);} 50%{transform:translate(-28px,-18px);} }

  /* ── CONTAINER ── */
  .cfw-container {
    position:fixed; inset:0; z-index:9999;
    display:flex; flex-direction:column;
    background:linear-gradient(180deg, #ffffff 0%, #fbfdfb 100%);
    font-family:'DM Sans',sans-serif;
  }

  /* ── HEADER ── */
  .cfw-header {
    height:72px; flex-shrink:0;
    display:flex; align-items:center; justify-content:space-between;
    padding:0 30px;
    background:rgba(255,255,255,.92); backdrop-filter:blur(10px);
    border-bottom:1px solid var(--border);
    box-shadow:0 8px 24px rgba(16,59,40,.05);
    position:relative; z-index:2;
  }
  .cfw-header-left { display:flex; align-items:center; gap:14px; }
  .cfw-header-logo { height:44px; width:auto; object-fit:contain; }
  .cfw-header-text { font-size:14px !important; font-weight:700 !important; color:var(--green-900) !important; letter-spacing:.2px !important; font-family:'DM Sans',sans-serif !important; }

  /* ── MAIN ── */
  .cfw-main {
    flex:1; display:flex; position:relative; overflow:hidden;
    background:
      linear-gradient(135deg, rgba(22,163,74,.035), rgba(255,255,255,0) 35%),
      linear-gradient(315deg, rgba(255,105,0,.04), rgba(255,255,255,0) 40%),
      linear-gradient(180deg, #ffffff 0%, #f8fcf9 100%);
  }
  /* animated grid */
  .cfw-main::before {
    content:""; position:absolute; inset:0; pointer-events:none;
    background-image:
      linear-gradient(rgba(20,83,45,.05) 1px, transparent 1px),
      linear-gradient(90deg, rgba(20,83,45,.05) 1px, transparent 1px);
    background-size:52px 52px;
    mask-image:linear-gradient(to bottom, rgba(0,0,0,.5), transparent 85%);
    animation:gridMove 28s linear infinite;
  }
  @keyframes gridMove{ from{transform:translate(0,0)} to{transform:translate(52px,52px)} }

  /* ── HERO SIDE ── */
  .cfw-hero {
    flex:1.05; display:flex; flex-direction:column;
    align-items:center; justify-content:center;
    padding:34px 40px 28px; text-align:center; position:relative; z-index:1;
  }
  .cfw-hero-title {
    font-family:'DM Serif Display',serif !important;
    font-size:58px !important; line-height:1 !important; color:var(--green-900) !important; margin-bottom:8px !important; font-weight:400 !important;
  }
  .cfw-hero-tagline {
    color:#ff6900 !important; font-size:15px !important; font-weight:400 !important; margin-bottom:16px !important; font-family:'DM Sans',sans-serif !important;
  }
  .cfw-hero-image-wrap {
    position:relative; display:flex; align-items:center; justify-content:center;
    margin:6px 0 12px;
  }
  .cfw-hero-image-wrap::before {
    content:""; position:absolute; width:430px; height:300px; border-radius:50%;
    background:radial-gradient(circle, rgba(22,163,74,.12) 0%, rgba(22,163,74,.05) 35%, rgba(22,163,74,0) 72%);
    animation:glowPulse 5s ease-in-out infinite;
  }
  .cfw-hero-image-wrap::after {
    content:""; position:absolute; width:360px; height:220px; border-radius:28px;
    border:1px dashed rgba(255,105,0,.18); transform:rotate(-5deg);
    animation:tiltFloat 6s ease-in-out infinite;
  }
  @keyframes glowPulse{ 0%,100%{transform:scale(1);opacity:.85;} 50%{transform:scale(1.06);opacity:1;} }
  @keyframes tiltFloat{ 0%,100%{transform:rotate(-5deg) translateY(0);} 50%{transform:rotate(-3deg) translateY(-8px);} }
  .cfw-hero-image {
    position:relative; z-index:1; width:400px; height:270px; object-fit:contain;
    filter:drop-shadow(0 20px 32px rgba(0,0,0,.12));
    animation:imgFloat 5s ease-in-out infinite;
  }
  @keyframes imgFloat{ 0%,100%{transform:translateY(0);} 50%{transform:translateY(-12px);} }
  .cfw-hero-desc {
    margin-top:8px !important; max-width:480px !important;
    color:#4d6b5b !important; font-size:12px !important; line-height:1.7 !important; font-family:'DM Sans',sans-serif !important;
  }

  /* ── LOGIN SIDE ── */
  .cfw-login-side {
    flex:1; display:flex; flex-direction:column;
    justify-content:center; align-items:center;
    padding:16px 34px 16px; position:relative; z-index:1; min-width:0;
    overflow-y:auto;
  }

  /* ── LOGIN CARD ── */
  .cfw-card {
    width:100%; max-width:460px; position:relative; overflow:hidden;
    border-radius:28px;
    background:linear-gradient(145deg, rgba(255,255,255,.98), rgba(243,250,245,.96));
    border:1px solid var(--border); box-shadow:var(--shadow);
    padding:18px 28px 18px;

  }
  .cfw-card::before {
    content:""; position:absolute; inset:0; pointer-events:none;
    background:
      linear-gradient(135deg, rgba(22,163,74,.07), rgba(255,255,255,0) 45%),
      linear-gradient(315deg, rgba(255,105,0,.09), rgba(255,255,255,0) 55%);
  }
  .cfw-card::after {
    content:""; position:absolute; width:170px; height:170px;
    border-radius:50%; top:-80px; right:-70px; pointer-events:none;
    background:radial-gradient(circle, rgba(255,105,0,.12) 0%, rgba(255,105,0,0) 72%);
  }

  .cfw-card-heading {
    position:relative !important; z-index:1 !important; text-align:center !important;
    margin-bottom:2px !important; font-size:26px !important; font-weight:700 !important; color:#14532d !important; font-family:'DM Sans',sans-serif !important;
  }
  .cfw-card-sub {
    position:relative !important; z-index:1 !important; text-align:center !important;
    color:#4d6b5b !important; font-size:14px !important; line-height:1.5 !important; margin-bottom:10px !important; font-family:'DM Sans',sans-serif !important;
  }

  /* error alert */
  .cfw-alert {
    position:relative; z-index:1;
    background:#fff8f0; border:1px solid #ffd0a8;
    border-left:3px solid #ff6900; border-radius:10px;
    padding:12px 14px; font-size:13px !important; color:#7a3000 !important;
    margin-bottom:12px; font-family:'DM Sans',sans-serif !important;
  }

  /* form fields */
  .cfw-form-group { position:relative; z-index:1; margin-bottom:10px; }
  .cfw-form-label {
    display:block !important; font-size:14px !important; font-weight:700 !important;
    color:#14532d !important; margin-bottom:5px !important; font-family:'DM Sans',sans-serif !important;
  }
  .cfw-input-wrap { position:relative; }
  .cfw-input-icon {
    position:absolute; left:15px; top:50%; transform:translateY(-50%);
    pointer-events:none;
  }
  .cfw-input {
    width:100%; height:48px; border-radius:16px;
    border:1px solid var(--border); background:#fff;
    padding:0 16px 0 44px; font-size:15px; color:var(--text);
    font-family:'DM Sans',sans-serif !important; outline:none !important;
    transition:border-color .2s, box-shadow .2s;
  }
  .cfw-input:focus {
    border-color:rgba(22,163,74,.45);
    box-shadow:0 0 0 4px rgba(22,163,74,.10);
  }
  .cfw-input[aria-invalid="true"] { border-color:#d9534f; }
  .cfw-field-error { font-size:12px; color:#d9534f; margin-top:5px; }

  .cfw-form-row {
    position:relative; z-index:1;
    display:flex; align-items:center; justify-content:space-between;
    gap:12px; margin:4px 0 12px; font-size:14px;
  }
  .cfw-checkbox-wrap { display:flex; align-items:center; gap:8px; color:var(--muted); }
  .cfw-checkbox-wrap input[type="checkbox"] { accent-color:var(--green-700); }
  .cfw-forgot { color:var(--orange-500); text-decoration:none; font-weight:700; }
  .cfw-forgot:hover { text-decoration:underline; }

  .cfw-btn {
    position:relative; z-index:1;
    width:100%; height:50px; border:none; border-radius:16px;
    background:linear-gradient(135deg, #009162, #007b56, #b25517);
    color:#fff; font-size:16px; font-weight:700; cursor:pointer;
    font-family:'DM Sans',sans-serif !important; letter-spacing:.01em !important;
    box-shadow:0 14px 28px rgba(16,59,40,.15);
    transition:transform .25s, box-shadow .25s;
  }
  .cfw-btn:hover { transform:translateY(-2px); box-shadow:0 18px 34px rgba(16,59,40,.18); }

  .cfw-card-footer {
    position:relative; z-index:1;
    margin-top:12px; text-align:center; color:var(--muted); font-size:14px;
  }
  .cfw-card-footer a { color:var(--green-700); font-weight:700; text-decoration:none; }
  .cfw-card-footer a:hover { text-decoration:underline; }

  /* ── FOOTER ── */
  .cfw-footer {
    flex-shrink:0; min-height:58px;
    display:flex; align-items:center; justify-content:space-between;
    gap:20px; padding:0 28px;
    background:linear-gradient(90deg, #ffffff, #f7fbf8);
    border-top:1px solid var(--border);
    color:#4d6b5b !important; font-size:13px !important; font-family:'DM Sans',sans-serif !important;
    box-shadow:0 -8px 24px rgba(16,59,40,.04);
    position:relative; z-index:2;
  }
  .cfw-footer-contacts { display:flex; gap:20px; flex-wrap:wrap; }


  /* ── RESPONSIVE ── */
  /* ── RESPONSIVE ── */

  /* Tablet landscape */

  /* ═══════════════════════════════════════
     RESPONSIVE — ALL BREAKPOINTS
  ═══════════════════════════════════════ */

  /* Large tablets / small laptops */
  @media(max-width:1200px){
    .cfw-hero-title{ font-size:46px !important; }
    .cfw-hero-image{ width:320px !important; height:215px !important; }
    .cfw-hero-image-wrap::before{ width:360px !important; height:250px !important; }
  }

  /* Tablet portrait — stack hero above form */
  @media(max-width:900px){
    html, body { overflow:auto !important; height:auto !important; }
    .cfw-container { position:relative !important; height:auto !important; min-height:100vh !important; overflow:auto !important; }
    .cfw-main { flex-direction:column !important; overflow:visible !important; height:auto !important; }

    .cfw-hero {
      flex:none !important; width:100% !important;
      padding:24px 24px 16px !important;
      min-height:auto !important;
    }
    .cfw-hero-title { font-size:36px !important; margin-bottom:6px !important; }
    .cfw-hero-tagline { font-size:13px !important; margin-bottom:8px !important; }
    .cfw-hero-image { width:220px !important; height:148px !important; }
    .cfw-hero-image-wrap { margin:6px 0 !important; }
    .cfw-hero-image-wrap::before { width:260px !important; height:185px !important; }
    .cfw-hero-image-wrap::after { width:220px !important; height:140px !important; }
    .cfw-hero-desc { font-size:11px !important; max-width:100% !important; margin-top:6px !important; }

    .cfw-form-side, .cfw-login-side {
      flex:none !important; width:100% !important;
      padding:16px 20px 28px !important;
      overflow-y:visible !important;
      justify-content:flex-start !important;
    }
    .cfw-card { max-width:100% !important; }

    .cfw-footer {
      height:auto !important; padding:14px 20px !important;
      flex-direction:column !important; align-items:flex-start !important;
      gap:8px !important;
    }
    .cfw-footer-contacts { flex-direction:column !important; gap:6px !important; }
  }

  /* Mobile — compact hero + full-width card */
  @media(max-width:600px){
    .cfw-header {
      height:auto !important; min-height:56px !important;
      padding:10px 16px !important;
    }
    .cfw-header-logo { height:34px !important; }
    .cfw-header-text { font-size:12px !important; line-height:1.4 !important; }

    /* Show hero compactly on mobile */
    .cfw-hero {
      display:flex !important;
      flex:none !important; width:100% !important;
      padding:20px 16px 12px !important;
    }
    .cfw-hero-title { font-size:28px !important; margin-bottom:4px !important; }
    .cfw-hero-tagline { font-size:12px !important; margin-bottom:6px !important; }
    .cfw-hero-image { width:160px !important; height:108px !important; }
    .cfw-hero-image-wrap { margin:4px 0 8px !important; }
    .cfw-hero-image-wrap::before { width:190px !important; height:130px !important; }
    .cfw-hero-image-wrap::after { width:160px !important; height:100px !important; }
    .cfw-hero-desc { font-size:11px !important; max-width:100% !important; margin-top:4px !important; }

    .cfw-form-side, .cfw-login-side {
      padding:12px 14px 20px !important;
      min-height:auto !important;
      justify-content:flex-start !important;
    }
    .cfw-card {
      border-radius:20px !important;
      padding:20px 16px 16px !important;
    }
    .cfw-card-icon {
      width:54px !important; height:54px !important;
      border-radius:14px !important; margin-bottom:10px !important;
    }
    .cfw-card-heading { font-size:22px !important; }
    .cfw-card-sub { font-size:13px !important; }
    .cfw-form-label { font-size:13px !important; }
    .cfw-input { height:46px !important; font-size:14px !important; }
    .cfw-btn { height:46px !important; font-size:15px !important; }
    .cfw-btn-back { height:46px !important; font-size:14px !important; }
    .cfw-form-row {
      flex-direction:column !important; align-items:flex-start !important;
      gap:6px !important; margin-bottom:10px !important;
    }
    .cfw-btn-row { flex-direction:column !important; }
    .cfw-btn-row .cfw-btn-back { width:100% !important; justify-content:center !important; }
    .cfw-alert, .cfw-info { font-size:12px !important; padding:8px 12px !important; }
    .cfw-footer { padding:10px 16px !important; font-size:11px !important; }
    .cfw-footer-contacts { gap:5px !important; }
  }

    /* ── HIDE ALL KEYCLOAK DEFAULT CHROME ── */
  #kc-header, #kc-header-wrapper,
  .pf-v5-c-login__header,
  .pf-v5-c-login__main-header,
  .pf-v5-c-title,
  .pf-v5-c-brand,
  .pf-v5-c-login__header *,
  [class*="pf-v5-c-login__header"],
  [class*="pf-v5-c-brand"],
  .pf-v5-c-alert,
  .pf-v5-c-alert__title,
  .pf-v5-c-login > .pf-v5-c-alert,
  .pf-v5-c-login__main > .pf-v5-c-alert,
  div[class*="alert"]:not(.cfw-alert):not(.cfw-info),
  .pf-v5-c-login > *:not(.pf-v5-c-login__container),
  .pf-v5-c-login__container > *:not(.pf-v5-c-login__main),
  .pf-v5-c-login__main > *:not(.pf-v5-c-login__main-body):not(.pf-v5-c-login__main-footer) {
    display: none !important;
    visibility: hidden !important;
    height: 0 !important;
    max-height: 0 !important;
    overflow: hidden !important;
    padding: 0 !important;
    margin: 0 !important;
    border: none !important;
  }
</style>

<div class="cfw-container">

  <!-- HEADER -->
  <header class="cfw-header">
    <div class="cfw-header-left">
      <img src="${url.resourcesPath}/img/coat-trans.png" class="cfw-header-logo"
           alt="Zambia Coat of Arms" onerror="this.style.display='none'" />
      <div class="cfw-header-text">Ministry of Local Government and Rural Development</div>
    </div>
  </header>

  <!-- MAIN -->
  <div class="cfw-main">

    <!-- HERO -->
    <div class="cfw-hero">
      <div class="cfw-hero-title">Cash for Work System</div>
      <div class="cfw-hero-tagline">
        <svg xmlns="http://www.w3.org/2000/svg" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="#ff6900" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="display:inline;vertical-align:middle;margin-right:4px"><path d="M11 20A7 7 0 0 1 9.8 6.1C15.5 5 17 4.48 19 2c1 2 2 4.18 2 8 0 5.5-4.78 10-10 10z"/><path d="M2 21c0-3 1.85-5.36 5.08-6C9.5 14.52 12 13 13 12"/></svg>Social Protection &bull; Digital Delivery &bull; Transparency
      </div>
      <div class="cfw-hero-image-wrap">
        <img src="${url.resourcesPath}/img/cashfinal2.png"
             class="cfw-hero-image" alt="Cash for Work platform illustration"
             onerror="this.style.display='none'" />
      </div>
      <p class="cfw-hero-desc">
        A comprehensive digital solution for managing Zambia's Cash for Work program,
        connecting communities with opportunities and ensuring transparent, accountable,
        and efficient delivery of social protection services.
      </p>
    </div>

    <!-- LOGIN -->
    <div class="cfw-login-side">
      <div class="cfw-card">

        <div class="cfw-card-heading">Welcome</div>
        <div class="cfw-card-sub">Use your authorized credentials to continue to the platform.</div>

        <#if message?has_content && (message.type != 'warning' || !isAppInitiatedAction??)>
          <div class="cfw-alert">${kcSanitize(message.summary)?no_esc}</div>
        </#if>

        <form id="kc-form-login" onsubmit="login.disabled = true; return true;"
              action="${url.loginAction}" method="post">

          <!-- USERNAME -->
          <div class="cfw-form-group">
            <label class="cfw-form-label" for="username">
              <#if !realm.loginWithEmailAllowed>${msg("username")}
              <#elseif !realm.registrationEmailAsUsername>${msg("usernameOrEmail")}
              <#else>${msg("email")}
              </#if>
            </label>
            <div class="cfw-input-wrap">
              <svg class="cfw-input-icon" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#ff6900" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
              <input class="cfw-input" tabindex="1"
                id="username" name="username" type="text"
                autofocus autocomplete="username"
                value="${(login.username!'')}"
                placeholder="Enter your username or email"
                aria-invalid="<#if messagesPerField.existsError('username','password')>true</#if>" />
            </div>
  
          </div>

          <!-- PASSWORD -->
          <div class="cfw-form-group">
            <label class="cfw-form-label" for="password">${msg("password")}</label>
            <div class="cfw-input-wrap">
              <svg class="cfw-input-icon" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#ff6900" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
              <input class="cfw-input" tabindex="2"
                id="password" name="password" type="password"
                autocomplete="current-password"
                placeholder="Enter your password"
                aria-invalid="<#if messagesPerField.existsError('username','password')>true</#if>" />
            </div>
          </div>

          <!-- REMEMBER + FORGOT -->
          <div class="cfw-form-row">
            <#if realm.rememberMe && !usernameEditDisabled??>
              <label class="cfw-checkbox-wrap">
                <input tabindex="3" type="checkbox" id="rememberMe" name="rememberMe"
                  <#if login.rememberMe??>checked</#if>>
                <span>${msg("rememberMe")}</span>
              </label>
            <#else><span></span>
            </#if>
            <#if realm.resetPasswordAllowed>
              <a tabindex="5" class="cfw-forgot" href="${url.loginResetCredentialsUrl}">
                ${msg("doForgotPassword")}
              </a>
            </#if>
          </div>

          <input type="hidden" id="id-hidden-input" name="credentialId"
            <#if auth.selectedCredential?has_content>value="${auth.selectedCredential}"</#if> />

          <button tabindex="4" class="cfw-btn" name="login" id="kc-login" type="submit">
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" style="display:inline;vertical-align:middle;margin-right:6px"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><polyline points="10 17 15 12 10 7"/><line x1="15" y1="12" x2="3" y2="12"/></svg>${msg('doLogIn')}
          </button>

        </form>

        <div class="cfw-card-footer">
          Need support? <a href="mailto:cashforwork@mlgrd.gov.zm">Contact administrator</a>
        </div>

      </div>
    </div>

  </div><!-- /.cfw-main -->

  <!-- FOOTER -->
  <footer class="cfw-footer">
    <div class="cfw-footer-contacts">
      <div><svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#ff6900" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="display:inline;vertical-align:middle;margin-right:6px"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/></svg>cashforwork@mlgrd.gov.zm</div>
      <div><svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#ff6900" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="display:inline;vertical-align:middle;margin-right:6px"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07A19.5 19.5 0 0 1 4.69 12 19.79 19.79 0 0 1 1.61 3.44 2 2 0 0 1 3.6 1.27h3a2 2 0 0 1 2 1.72c.127.96.361 1.903.7 2.81a2 2 0 0 1-.45 2.11L7.91 8.91a16 16 0 0 0 6 6l.92-.92a2 2 0 0 1 2.11-.45c.907.339 1.85.573 2.81.7A2 2 0 0 1 21.73 16.92z"/></svg>+260 211 234 567</div>
      <div><svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#ff6900" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="display:inline;vertical-align:middle;margin-right:6px"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>Mon-Fri 08:00-17:00</div>
    </div>
    <div>&copy; 2026 SMART Zambia Institute. All Rights Reserved</div>
  </footer>

</div><!-- /.cfw-container -->

</#if>
</@layout.registrationLayout>
