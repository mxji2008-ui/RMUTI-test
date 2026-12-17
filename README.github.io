<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>จำลองสอบสัมภาษณ์ มทร.อีสาน (RMUTI Interview Simulator)</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Prompt:wght@300;400;500;600;700&display=swap" rel="stylesheet">
  <style>
    :root {
      --rmuti-orange: #ea580c;
      --rmuti-orange-dark: #c2410c;
      --rmuti-amber: #f59e0b;
      --rmuti-gold: #fbbf24;
      --rmuti-navy: #0f172a;
      --rmuti-navy-mid: #1e293b;
      --surface: #ffffff;
      --surface-soft: #fff7ed;
      --border: #fed7aa;
      --text-main: #0f172a;
      --text-muted: #475569;
      --success: #16a34a;
      --warning: #d97706;
      --danger: #dc2626;
      --shadow-lg: 0 20px 40px -15px rgba(15, 23, 42, 0.18);
      --shadow-md: 0 10px 25px -10px rgba(234, 88, 12, 0.16);
    }

    * {
      box-sizing: border-box;
    }

    body {
      margin: 0;
      font-family: 'Prompt', -apple-system, BlinkMacSystemFont, sans-serif;
      background: linear-gradient(145deg, #fff7ed 0%, #ffedd5 45%, #f8fafc 100%);
      color: var(--text-main);
      min-height: 100vh;
      line-height: 1.55;
    }

    /* Top Header */
    .topbar {
      background: linear-gradient(90deg, var(--rmuti-navy) 0%, #172554 45%, var(--rmuti-orange-dark) 100%);
      color: #fff;
      padding: 14px 20px;
      box-shadow: 0 4px 20px rgba(15, 23, 42, 0.22);
      position: sticky;
      top: 0;
      z-index: 30;
    }

    .topbar-inner {
      max-width: 1240px;
      margin: 0 auto;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
      flex-wrap: wrap;
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 12px;
    }

    .brand-badge {
      width: 44px;
      height: 44px;
      border-radius: 12px;
      background: linear-gradient(135deg, var(--rmuti-gold), var(--rmuti-orange));
      display: grid;
      place-items: center;
      font-weight: 700;
      color: var(--rmuti-navy);
      font-size: 16px;
      box-shadow: 0 4px 12px rgba(251, 191, 36, 0.4);
      flex-shrink: 0;
    }

    .brand-title {
      font-size: 17px;
      font-weight: 700;
      letter-spacing: 0.2px;
    }

    .brand-sub {
      font-size: 12px;
      color: #fed7aa;
    }

    .topbar-actions {
      display: flex;
      align-items: center;
      gap: 8px;
      flex-wrap: wrap;
    }

    .btn {
      border: none;
      border-radius: 10px;
      padding: 9px 14px;
      font-family: inherit;
      font-size: 13px;
      font-weight: 600;
      cursor: pointer;
      transition: transform 0.14s ease, box-shadow 0.14s ease, background 0.14s ease, opacity 0.14s ease;
      display: inline-flex;
      align-items: center;
      gap: 6px;
    }

    .btn:active {
      transform: scale(0.98);
    }

    .btn:disabled {
      opacity: 0.5;
      cursor: not-allowed;
    }

    .btn-primary {
      background: linear-gradient(135deg, var(--rmuti-orange), var(--rmuti-amber));
      color: #fff;
      box-shadow: var(--shadow-md);
    }

    .btn-primary:hover:not(:disabled) {
      filter: brightness(1.05);
    }

    .btn-navy {
      background: var(--rmuti-navy);
      color: #fff;
    }

    .btn-navy:hover:not(:disabled) {
      background: var(--rmuti-navy-mid);
    }

    .btn-outline {
      background: #fff;
      color: var(--rmuti-navy);
      border: 1.5px solid #cbd5e1;
    }

    .btn-outline:hover:not(:disabled) {
      border-color: var(--rmuti-orange);
      color: var(--rmuti-orange-dark);
      background: var(--surface-soft);
    }

    .btn-ghost-light {
      background: rgba(255, 255, 255, 0.14);
      color: #fff;
      border: 1px solid rgba(255, 255, 255, 0.25);
    }

    .btn-ghost-light:hover {
      background: rgba(255, 255, 255, 0.24);
    }

    .btn-success {
      background: linear-gradient(135deg, #16a34a, #15803d);
      color: #fff;
    }

    .container {
      max-width: 1240px;
      margin: 22px auto 48px;
      padding: 0 18px;
    }

    .card {
      background: var(--surface);
      border-radius: 20px;
      border: 1px solid rgba(251, 146, 60, 0.25);
      box-shadow: var(--shadow-lg);
      padding: 24px;
    }

    /* Setup Screen */
    .setup-grid {
      display: grid;
      grid-template-columns: 1.25fr 0.95fr;
      gap: 24px;
      align-items: start;
    }

    @media (max-width: 920px) {
      .setup-grid {
        grid-template-columns: 1fr;
      }
    }

    .section-tag {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      background: #ffedd5;
      color: var(--rmuti-orange-dark);
      font-weight: 600;
      font-size: 12px;
      padding: 4px 12px;
      border-radius: 999px;
      margin-bottom: 10px;
    }

    h1 {
      margin: 0 0 8px;
      font-size: clamp(22px, 3vw, 30px);
      color: var(--rmuti-navy);
    }

    .lead {
      color: var(--text-muted);
      margin: 0 0 20px;
      font-size: 14px;
    }

    .form-group {
      margin-bottom: 16px;
    }

    label {
      display: block;
      font-weight: 600;
      font-size: 13.5px;
      margin-bottom: 6px;
      color: var(--rmuti-navy);
    }

    input[type="text"],
    input[type="password"],
    select,
    textarea {
      width: 100%;
      font-family: inherit;
      font-size: 14px;
      border: 1.5px solid #cbd5e1;
      border-radius: 12px;
      padding: 11px 14px;
      background: #fff;
      color: var(--text-main);
      transition: border-color 0.15s ease, box-shadow 0.15s ease;
    }

    input:focus,
    select:focus,
    textarea:focus {
      outline: none;
      border-color: var(--rmuti-orange);
      box-shadow: 0 0 0 3px rgba(234, 88, 12, 0.15);
    }

    .major-desc-box {
      background: linear-gradient(135deg, #fff7ed, #fef3c7);
      border: 1px solid #fdba74;
      border-radius: 14px;
      padding: 12px 15px;
      font-size: 13px;
      color: #7c2d12;
      margin-top: 8px;
    }

    .option-row {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
      background: #f8fafc;
      border: 1px solid #e2e8f0;
      border-radius: 12px;
      padding: 11px 14px;
      margin-bottom: 12px;
      font-size: 13.5px;
    }

    .option-row input[type="checkbox"] {
      width: 18px;
      height: 18px;
      accent-color: var(--rmuti-orange);
      cursor: pointer;
    }

    /* Preview Room Box */
    .room-preview-card {
      background: linear-gradient(180deg, #1e293b 0%, #0f172a 100%);
      border-radius: 18px;
      overflow: hidden;
      color: #fff;
      box-shadow: var(--shadow-lg);
    }

    .room-svg-wrap {
      width: 100%;
      aspect-ratio: 16 / 10;
      position: relative;
      background: #e2e8f0;
      overflow: hidden;
    }

    .room-svg-wrap svg {
      width: 100%;
      height: 100%;
      display: block;
    }

    .preview-footer {
      padding: 16px 18px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
      flex-wrap: wrap;
    }

    .q-preview-list {
      margin-top: 14px;
      background: #f8fafc;
      border: 1px solid #e2e8f0;
      border-radius: 14px;
      padding: 12px 14px;
      max-height: 210px;
      overflow-y: auto;
    }

    .q-preview-item {
      font-size: 12.5px;
      padding: 5px 0;
      border-bottom: 1px dashed #e2e8f0;
      display: flex;
      gap: 8px;
    }

    .q-preview-item:last-child {
      border-bottom: none;
    }

    .q-num-pill {
      background: var(--rmuti-orange);
      color: #fff;
      font-weight: 700;
      font-size: 11px;
      border-radius: 999px;
      padding: 1px 8px;
      height: fit-content;
      flex-shrink: 0;
    }

    /* Interview Stage */
    .progress-bar-wrap {
      background: #e2e8f0;
      border-radius: 999px;
      height: 10px;
      overflow: hidden;
      margin-bottom: 16px;
    }

    .progress-bar-fill {
      height: 100%;
      background: linear-gradient(90deg, var(--rmuti-orange), var(--rmuti-amber), #22c55e);
      width: 14.28%;
      transition: width 0.35s ease;
    }

    .step-pills {
      display: grid;
      grid-template-columns: repeat(7, 1fr);
      gap: 6px;
      margin-bottom: 18px;
    }

    @media (max-width: 720px) {
      .step-pills {
        grid-template-columns: repeat(4, 1fr);
      }
    }

    .step-pill {
      text-align: center;
      font-size: 11.5px;
      font-weight: 600;
      padding: 6px 4px;
      border-radius: 10px;
      background: #f1f5f9;
      color: #64748b;
      border: 1px solid transparent;
    }

    .step-pill.active {
      background: #ffedd5;
      color: var(--rmuti-orange-dark);
      border-color: var(--rmuti-orange);
    }

    .step-pill.done {
      background: #dcfce7;
      color: #15803d;
    }

    .stage-grid {
      display: grid;
      grid-template-columns: 1.05fr 1fr;
      gap: 22px;
      align-items: start;
    }

    @media (max-width: 960px) {
      .stage-grid {
        grid-template-columns: 1fr;
      }
    }

    .scene-box {
      border-radius: 18px;
      overflow: hidden;
      border: 2px solid #fed7aa;
      box-shadow: var(--shadow-md);
      background: #0f172a;
    }

    .mood-bar {
      background: var(--rmuti-navy);
      color: #fff;
      padding: 10px 16px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
      font-size: 13px;
    }

    .mood-badge {
      background: linear-gradient(135deg, var(--rmuti-orange), var(--rmuti-amber));
      color: #fff;
      font-weight: 700;
      font-size: 12px;
      padding: 3px 10px;
      border-radius: 999px;
    }

    .question-panel {
      background: linear-gradient(135deg, #fff7ed 0%, #ffffff 100%);
      border: 1.5px solid #fdba74;
      border-radius: 16px;
      padding: 18px;
      margin-bottom: 14px;
    }

    .topic-label {
      font-size: 12px;
      font-weight: 700;
      color: var(--rmuti-orange-dark);
      text-transform: uppercase;
      letter-spacing: 0.4px;
      margin-bottom: 6px;
    }

    .question-text {
      font-size: 17px;
      font-weight: 600;
      color: var(--rmuti-navy);
      margin: 0;
    }

    .helper-box {
      background: #f8fafc;
      border: 1px dashed #94a3b8;
      border-radius: 12px;
      padding: 12px 14px;
      font-size: 13px;
      color: #334155;
      margin-top: 10px;
    }

    .feedback-card {
      margin-top: 14px;
      border-radius: 16px;
      padding: 16px;
      border: 1.5px solid #bbf7d0;
      background: #f0fdf4;
    }

    .feedback-card.warn {
      border-color: #fde68a;
      background: #fffbeb;
    }

    .feedback-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
      margin-bottom: 8px;
      flex-wrap: wrap;
    }

    .score-pill {
      background: var(--rmuti-navy);
      color: var(--rmuti-gold);
      font-weight: 700;
      padding: 4px 12px;
      border-radius: 999px;
      font-size: 13px;
    }

    .auto-next-bar {
      margin-top: 12px;
      background: #ffffff;
      border: 1px solid #cbd5e1;
      border-radius: 12px;
      padding: 10px 12px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px;
      flex-wrap: wrap;
      font-size: 13px;
    }

    /* Free Q&A Thread (Step 7) */
    .chat-log {
      max-height: 290px;
      overflow-y: auto;
      background: #f8fafc;
      border: 1px solid #e2e8f0;
      border-radius: 14px;
      padding: 12px;
      margin-bottom: 12px;
      display: flex;
      flex-direction: column;
      gap: 10px;
    }

    .msg {
      max-width: 88%;
      padding: 10px 14px;
      border-radius: 14px;
      font-size: 13.5px;
      white-space: pre-line;
    }

    .msg.prof {
      align-self: flex-start;
      background: #ffedd5;
      color: #431407;
      border-bottom-left-radius: 4px;
    }

    .msg.user {
      align-self: flex-end;
      background: var(--rmuti-navy);
      color: #fff;
      border-bottom-right-radius: 4px;
    }

    .msg-meta {
      font-size: 11px;
      opacity: 0.72;
      margin-bottom: 3px;
      font-weight: 600;
    }

    /* Summary */
    .summary-top {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 16px;
      flex-wrap: wrap;
      padding-bottom: 18px;
      border-bottom: 1px solid #e2e8f0;
      margin-bottom: 20px;
    }

    .total-score-box {
      background: linear-gradient(135deg, var(--rmuti-navy), var(--rmuti-orange-dark));
      color: #fff;
      padding: 16px 22px;
      border-radius: 18px;
      text-align: center;
      min-width: 170px;
    }

    .total-score-num {
      font-size: 32px;
      font-weight: 700;
      color: var(--rmuti-gold);
      line-height: 1.1;
    }

    .review-item {
      border: 1px solid #e2e8f0;
      border-radius: 14px;
      padding: 14px 16px;
      margin-bottom: 12px;
      background: #fff;
    }

    /* Modal */
    .modal-backdrop {
      position: fixed;
      inset: 0;
      background: rgba(15, 23, 42, 0.58);
      display: none;
      align-items: center;
      justify-content: center;
      padding: 16px;
      z-index: 50;
    }

    .modal-backdrop.show {
      display: flex;
    }

    .modal-card {
      background: #fff;
      border-radius: 20px;
      max-width: 480px;
      width: 100%;
      padding: 22px;
      box-shadow: var(--shadow-lg);
    }

    /* Avatar Animations */
    .avatar-bob {
      animation: bobbing 2.8s ease-in-out infinite;
      transform-origin: center bottom;
    }

    @keyframes bobbing {
      0%, 100% { transform: translateY(0px); }
      50% { transform: translateY(-3px); }
    }

    .nod-anim {
      animation: nodding 1.1s ease-in-out 2;
      transform-origin: 200px 175px;
    }

    @keyframes nodding {
      0%, 100% { transform: rotate(0deg); }
      35% { transform: rotate(5deg); }
      70% { transform: rotate(-3deg); }
    }

    .hidden {
      display: none !important;
    }

    .status-note {
      font-size: 12px;
      color: var(--text-muted);
      margin-top: 6px;
    }
  </style>
</head>
<body>
  <header class="topbar">
    <div class="topbar-inner">
      <div class="brand">
        <div class="brand-badge">RMUTI</div>
        <div>
          <div class="brand-title">จำลองสอบสัมภาษณ์ มทร.อีสาน</div>
          <div class="brand-sub">Rajamangala University of Technology Isan • Interview Simulator</div>
        </div>
      </div>
      <div class="topbar-actions">
        <button class="btn btn-ghost-light" id="btnToggleVoice" type="button" title="เปิด/ปิดเสียงอาจารย์">🔊 เสียงพูด: เปิด</button>
        <button class="btn btn-ghost-light" id="btnOpenSettings" type="button">⚙️ ตั้งค่า AI</button>
        <button class="btn btn-ghost-light" id="btnBackSetup" type="button">🏠 หน้าแรก</button>
      </div>
    </div>
  </header>

  <main class="container">
    <!-- SETUP SCREEN -->
    <section id="setupScreen" class="card">
      <div class="setup-grid">
        <div>
          <div class="section-tag">🎓 TCAS & Portfolio Preparation</div>
          <h1>เตรียมพร้อมสอบสัมภาษณ์ มทร.อีสาน</h1>
          <p class="lead">
            จำลองบรรยากาศห้องสัมภาษณ์จริง พบ <strong>ผศ.ดร.ธนากร</strong> ที่แสดงสีหน้าตามคำตอบ
            สุ่มคำถามครบ 7 หัวข้อ ตรวจคำตอบแล้วเลื่อนไปข้อถัดไปอัตโนมัติ และคุยถาม-ตอบอิสระได้ในข้อที่ 7
          </p>

          <div class="form-group">
            <label for="studentName">ชื่อ - นามสกุล ผู้เข้าสัมภาษณ์</label>
            <input id="studentName" type="text" placeholder="เช่น นศท.ณัฐชนน ศรีเมือง" value="นศท.ณัฐชนน ศรีเมือง" />
          </div>

          <div class="form-group">
            <label for="facultySelect">เลือกคณะ (มทร.อีสาน)</label>
            <select id="facultySelect"></select>
          </div>

          <div class="form-group">
            <label for="majorSelect">เลือกสาขาวิชา</label>
            <select id="majorSelect"></select>
            <div id="majorDescBox" class="major-desc-box"></div>
          </div>

          <div class="option-row">
            <div>
              <strong>สุ่มลำดับคำถามข้อ 2–6</strong>
              <div class="status-note" style="margin:0;">คง "แนะนำตัว" ไว้ข้อ 1 และ "มีอะไรจะถามไหม" ไว้ข้อ 7</div>
            </div>
            <input id="shuffleOrderCheckbox" type="checkbox" checked />
          </div>

          <div style="display:flex; gap:10px; flex-wrap:wrap; margin-top:18px;">
            <button class="btn btn-primary" id="btnStartInterview" type="button" style="padding:12px 22px; font-size:15px;">
              🚀 เริ่มเข้าห้องสัมภาษณ์
            </button>
            <button class="btn btn-outline" id="btnReshuffleSetup" type="button">
              🎲 สุ่มชุดคำถามใหม่
            </button>
          </div>
        </div>

        <div>
          <div class="room-preview-card">
            <div class="room-svg-wrap" id="setupRoomContainer"></div>
            <div class="preview-footer">
              <div>
                <div style="font-weight:700; font-size:14px;">ห้องสัมภาษณ์คณะกรรมการ มทร.อีสาน</div>
                <div style="font-size:12px; color:#cbd5e1;">อาจารย์ผู้สัมภาษณ์: ผศ.ดร.ธนากร</div>
              </div>
              <span class="mood-badge">พร้อมสัมภาษณ์</span>
            </div>
          </div>

          <div class="q-preview-list" id="setupQuestionPreview"></div>
        </div>
      </div>
    </section>

    <!-- INTERVIEW SCREEN -->
    <section id="interviewScreen" class="card hidden">
      <div style="display:flex; justify-content:space-between; align-items:center; gap:10px; flex-wrap:wrap; margin-bottom:10px;">
        <div>
          <span class="section-tag" id="activeMajorTag" style="margin-bottom:4px;"></span>
          <div id="activeCandidateLine" style="font-size:13px; color:var(--text-muted);"></div>
        </div>
        <div style="display:flex; gap:8px; flex-wrap:wrap;">
          <button class="btn btn-outline" id="btnNewRandomSetInGame" type="button">🎲 สุ่มชุดคำถามใหม่</button>
          <button class="btn btn-navy" id="btnFinishEarly" type="button">📊 สรุปผลสัมภาษณ์</button>
        </div>
      </div>

      <div class="progress-bar-wrap">
        <div class="progress-bar-fill" id="progressFill"></div>
      </div>
      <div class="step-pills" id="stepPills"></div>

      <div class="stage-grid">
        <!-- Left: Interview Room & Professor Avatar -->
        <div>
          <div class="scene-box">
            <div class="mood-bar">
              <span><strong>ผศ.ดร.ธนากร</strong> • กรรมการสัมภาษณ์</span>
              <span class="mood-badge" id="moodBadge">ยิ้มต้อนรับ</span>
            </div>
            <div class="room-svg-wrap" id="interviewRoomContainer"></div>
          </div>
          <div class="status-note" id="speechStatusNote" style="text-align:center;">
            สีหน้าและท่าทางของอาจารย์จะเปลี่ยนตามคำตอบของคุณ
          </div>
        </div>

        <!-- Right: Question & Answer Panel -->
        <div>
          <div class="question-panel">
            <div class="topic-label" id="topicLabel">คำถามที่ 1 / 7 • แนะนำตัว</div>
            <p class="question-text" id="questionText"></p>

            <div style="margin-top:10px; display:flex; gap:8px; flex-wrap:wrap;">
              <button class="btn btn-outline" id="btnToggleHint" type="button" style="padding:6px 12px; font-size:12.5px;">
                💡 แนวทางการตอบ
              </button>
              <button class="btn btn-outline" id="btnSpeakQuestion" type="button" style="padding:6px 12px; font-size:12.5px;">
                🔈 ฟังคำถามอีกครั้ง
              </button>
            </div>
            <div class="helper-box hidden" id="hintBox"></div>
          </div>

          <!-- Standard Questions (Steps 1-6) -->
          <div id="standardAnswerArea">
            <div class="form-group" style="margin-bottom:10px;">
              <label for="answerTextarea">คำตอบของคุณ</label>
              <textarea id="answerTextarea" rows="4" placeholder="พิมพ์คำตอบของคุณที่นี่ หรือกดปุ่มอัดเสียงพูด..."></textarea>
            </div>

            <div style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
              <button class="btn btn-primary" id="btnSubmitAnswer" type="button">
                ✅ ส่งคำตอบและตรวจผล
              </button>
              <button class="btn btn-outline" id="btnMicAnswer" type="button">
                🎤 พูดตอบ
              </button>
              <button class="btn btn-outline" id="btnClearAnswer" type="button">
                ล้างข้อความ
              </button>
            </div>
            <div class="status-note" id="micStatusText"></div>

            <div class="feedback-card hidden" id="feedbackCard">
              <div class="feedback-header">
                <strong id="feedbackTitle">ผลประเมินจากอาจารย์</strong>
                <span class="score-pill" id="feedbackScore">คะแนน 8/10</span>
              </div>
              <div id="feedbackComment" style="font-size:13.5px;"></div>
              <div id="feedbackTip" style="font-size:12.5px; color:#334155; margin-top:6px;"></div>

              <div class="auto-next-bar" id="autoNextBar">
                <span id="autoNextCountdownText">กำลังไปคำถามถัดไปใน 4 วินาที...</span>
                <div style="display:flex; gap:6px;">
                  <button class="btn btn-outline" id="btnPauseAutoNext" type="button" style="padding:5px 10px; font-size:12px;">⏸ หยุดนับ</button>
                  <button class="btn btn-success" id="btnGoNextNow" type="button" style="padding:5px 12px; font-size:12px;">ไปข้อถัดไปทันที →</button>
                </div>
              </div>
            </div>
          </div>

          <!-- Free Q&A Area (Step 7) -->
          <div id="freeQaArea" class="hidden">
            <div class="chat-log" id="freeChatLog"></div>

            <div class="form-group" style="margin-bottom:8px;">
              <textarea id="freeQuestionInput" rows="2" placeholder="ถามคำถามกับอาจารย์ เช่น เรื่องการเรียน การฝึกงาน กิจกรรม หรือตอบกลับอาจารย์..."></textarea>
            </div>

            <div style="display:flex; gap:8px; flex-wrap:wrap;">
              <button class="btn btn-primary" id="btnSendFreeQuestion" type="button">
                💬 ส่งคำถาม/ข้อความให้อาจารย์
              </button>
              <button class="btn btn-outline" id="btnMicFreeQuestion" type="button">
                🎤 พูดถาม
              </button>
              <button class="btn btn-success" id="btnCompleteInterview" type="button">
                🏁 จบการสัมภาษณ์และดูสรุปผล
              </button>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- SUMMARY SCREEN -->
    <section id="summaryScreen" class="card hidden">
      <div class="summary-top">
        <div>
          <div class="section-tag">📋 Interview Evaluation Report</div>
          <h1 style="margin-bottom:4px;">สรุปผลการจำลองสอบสัมภาษณ์</h1>
          <div id="summaryMeta" style="font-size:14px; color:var(--text-muted);"></div>
        </div>
        <div class="total-score-box">
          <div style="font-size:12px; opacity:0.85;">คะแนนรวม (6 ข้อหลัก)</div>
          <div class="total-score-num" id="summaryTotalScore">0 / 60</div>
          <div id="summaryGradeText" style="font-size:12.5px; margin-top:4px;"></div>
        </div>
      </div>

      <div id="summaryOverallAdvice" class="major-desc-box" style="margin-bottom:20px;"></div>

      <h3 style="margin:0 0 12px; color:var(--rmuti-navy);">รายละเอียดคำตอบรายข้อ</h3>
      <div id="summaryReviewList"></div>

      <div style="display:flex; gap:10px; flex-wrap:wrap; margin-top:20px;">
        <button class="btn btn-primary" id="btnRetrySameMajor" type="button">🔄 สุ่มคำถามใหม่และสัมภาษณ์อีกครั้ง</button>
        <button class="btn btn-outline" id="btnBackToSetupFromSummary" type="button">⚙️ เปลี่ยนคณะ/สาขา</button>
      </div>
    </section>
  </main>

  <!-- Settings Modal -->
  <div class="modal-backdrop" id="settingsModal">
    <div class="modal-card">
      <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:10px;">
        <h3 style="margin:0; color:var(--rmuti-navy);">ตั้งค่า AI ประเมินและถาม-ตอบ</h3>
        <button class="btn btn-outline" id="btnCloseSettings" type="button" style="padding:4px 10px;">✕</button>
      </div>
      <p style="font-size:13px; color:var(--text-muted); margin-top:0;">
        ระบบมี <strong>โหมดตรวจอัจฉริยะในเครื่อง (Smart Offline Evaluator)</strong> ให้ใช้งานได้ทันทีโดยไม่ต้องใช้คีย์ หากใส่ <strong>Gemini API Key</strong> ระบบจะใช้ AI ออนไลน์วิเคราะห์คำตอบและโต้ตอบถาม-ตอบได้ลึกขึ้นครับ
      </p>
      <div class="form-group">
        <label for="apiKeyInput">Gemini API Key (ไม่บังคับ - เก็บไว้ในเบราว์เซอร์นี้เท่านั้น)</label>
        <input id="apiKeyInput" type="password" placeholder="AIzaSy..." />
      </div>
      <div style="display:flex; justify-content:flex-end; gap:8px;">
        <button class="btn btn-outline" id="btnClearApiKey" type="button">ล้างคีย์</button>
        <button class="btn btn-primary" id="btnSaveApiKey" type="button">บันทึกการตั้งค่า</button>
      </div>
    </div>
  </div>

  <script>
    // ==========================================
    // 1. RMUTI FACULTIES & MAJORS DATA
    // ==========================================
    const RMUTI_DATA = [
      {
        faculty: "คณะวิทยาศาสตร์และศิลปศาสตร์",
        majors: [
          {
            name: "โลจิสติกส์ (การจัดการโลจิสติกส์และซัพพลายเชน)",
            desc: "เรียนรู้การวางแผนขนส่ง คลังสินค้า การจัดซื้อ การกระจายสินค้า เทคโนโลยีซัพพลายเชน และการบริหารต้นทุนในภาคธุรกิจและอุตสาหกรรม"
          },
          {
            name: "เทคโนโลยีสารสนเทศ",
            desc: "เน้นการพัฒนาซอฟต์แวร์ เว็บและแอปพลิเคชัน ระบบฐานข้อมูล เครือข่ายคอมพิวเตอร์ และเทคโนโลยีดิจิทัลสำหรับองค์กร"
          },
          {
            name: "วิทยาการคอมพิวเตอร์",
            desc: "เจาะลึกอัลกอริทึม การเขียนโปรแกรมขั้นสูง โครงสร้างข้อมูล ปัญญาประดิษฐ์ (AI) และวิทยาการข้อมูล"
          },
          {
            name: "ภาษาอังกฤษเพื่อการสื่อสารสากล",
            desc: "ฝึกทักษะการสื่อสารภาษาอังกฤษเชิงวิชาการ ธุรกิจ การบริการ และการทำงานในองค์กรระดับนานาชาติ"
          }
        ]
      },
      {
        faculty: "คณะวิศวกรรมศาสตร์",
        majors: [
          {
            name: "วิศวกรรมไฟฟ้า",
            desc: "ศึกษาเกี่ยวกับระบบไฟฟ้ากำลัง อิเล็กทรอนิกส์ ระบบควบคุมอัตโนมัติ และการประยุกต์ใช้พลังงาน"
          },
          {
            name: "วิศวกรรมเครื่องกล",
            desc: "เรียนรู้กลศาสตร์ของแข็งและของไหล การออกแบบชิ้นส่วนเครื่องจักร ระบบความร้อน พลังงาน และยานยนต์"
          },
          {
            name: "วิศวกรรมโยธา",
            desc: "เน้นการสำรวจ การออกแบบโครงสร้าง อาคาร ถนน เขื่อน การบริหารงานก่อสร้าง และวัสดุวิศวกรรม"
          },
          {
            name: "วิศวกรรมคอมพิวเตอร์",
            desc: "ผสานฮาร์ดแวร์และซอฟต์แวร์ ระบบสมองกลฝังตัว IoT เครือข่าย และวิศวกรรมระบบคอมพิวเตอร์"
          }
        ]
      },
      {
        faculty: "คณะบริหารธุรกิจ",
        majors: [
          {
            name: "การบัญชี",
            desc: "เรียนรู้การจัดทำบัญชี การตรวจสอบบัญชี การวิเคราะห์งบการเงิน ภาษีอากร และระบบสารสนเทศทางการบัญชี"
          },
          {
            name: "การตลาด",
            desc: "เน้นกลยุทธ์การตลาดดิจิทัล พฤติกรรมผู้บริโภค การสร้างแบรนด์ การวิจัยตลาด และการขาย"
          },
          {
            name: "การจัดการธุรกิจดิจิทัล",
            desc: "บริหารจัดการธุรกิจยุคใหม่ด้วยแพลตฟอร์มดิจิทัล การวิเคราะห์ข้อมูลลูกค้า และอีคอมเมิร์ซ"
          }
        ]
      },
      {
        faculty: "คณะสถาปัตยกรรมศาสตร์และศิลปะสร้างสรรค์",
        majors: [
          {
            name: "สถาปัตยกรรม",
            desc: "ศึกษาการออกแบบอาคารและพื้นที่ใช้สอย ฟังก์ชัน สุนทรียภาพ โครงสร้าง และบริบทสิ่งแวดล้อม"
          },
          {
            name: "การออกแบบนิเทศศิลป์",
            desc: "เน้นการสื่อสารด้วยภาพ กราฟิกดีไซน์ อัตลักษณ์แบรนด์ ภาพประกอบ และสื่อสร้างสรรค์"
          },
          {
            name: "ออกแบบภายใน",
            desc: "เรียนรู้การออกแบบตกแต่งพื้นที่ภายในอาคาร แสง สี วัสดุ และประสบการณ์ของผู้ใช้งาน"
          }
        ]
      }
    ];

    // ==========================================
    // 2. QUESTION BANK (7 TOPICS, MULTIPLE VARIANTS)
    // ==========================================
    const QUESTION_BANK = {
      intro: {
        topic: "แนะนำตัว",
        hint: "บอกชื่อ-นามสกุล โรงเรียน/ชั้นปี จุดเด่นหรือกิจกรรมที่เคยทำ และเชื่อมโยงความสนใจเข้ากับ {major} ของ มทร.อีสาน",
        variants: [
          "สวัสดีครับ/ค่ะ ยินดีต้อนรับเข้าสู่ห้องสัมภาษณ์ของ {faculty} มทร.อีสาน เริ่มต้นช่วยแนะนำตัวให้กรรมการรู้จักหน่อยครับ/ค่ะ",
          "ก่อนอื่นเลย ขอให้คุณแนะนำตัวสั้นๆ ทั้งประวัติการศึกษา กิจกรรมที่สนใจ และสิ่งที่อยากเล่าให้เราฟังครับ/ค่ะ",
          "อยากรู้จักเรามากขึ้นครับ/ค่ะ ลองแนะนำตัวและเล่าจุดเด่นของตัวเองภายใน 1–2 นาทีครับ/ค่ะ"
        ]
      },
      reason: {
        topic: "เหตุผลที่อยากเข้าเรียนสาขานี้",
        hint: "อธิบายว่าทำไมถึงเลือก {major} ที่ มทร.อีสาน เคยลองทำอะไรหรือมีแรงบันดาลใจจากตรงไหน และตั้งใจจะนำความรู้ไปต่อยอดอย่างไร",
        variants: [
          "ทำไมถึงเลือกสมัครเข้าเรียนสาขา {major} ของ มทร.อีสาน ครับ/ค่ะ มีแรงบันดาลใจจากอะไรเป็นพิเศษไหม",
          "ในบรรดาสาขาทั้งหมด อะไรทำให้เราตัดสินใจเลือก {major} และคิดว่า มทร.อีสาน ตอบโจทย์เป้าหมายของเราอย่างไรครับ/ค่ะ",
          "เล่าเหตุผลที่อยากเรียน {major} ให้ฟังหน่อยครับ/ค่ะ อะไรคือจุดเริ่มต้นที่ทำให้สนใจด้านนี้จริงๆ"
        ]
      },
      curriculum: {
        topic: "เรียนเกี่ยวกับอะไรบ้าง",
        hint: "แสดงให้เห็นว่าได้ศึกษาโครงสร้างรายวิชาหรือทักษะหลักของ {major} มาบ้าง เช่น ทักษะปฏิบัติ โปรเจกต์ หรือเครื่องมือที่ใช้จริง",
        variants: [
          "เท่าที่เราศึกษามา สาขา {major} เขาเรียนเกี่ยวกับอะไรบ้างครับ/ค่ะ พอจะยกตัวอย่างวิชาหรือทักษะที่ต้องได้เรียนไหม",
          "ถ้าถามว่าเรียนจบ {major} ไปต้องเก่งเรื่องอะไรบ้าง เราพอมองภาพรวมการเรียนในสาขานี้ได้ชัดเจนแค่ไหนครับ/ค่ะ",
          "ช่วยเล่าให้ฟังหน่อยครับ/ค่ะ ว่าในมุมมองของเรา การเรียน {major} จะได้เจอเนื้อหาหรือการลงมือปฏิบัติแบบไหนบ้าง"
        ]
      },
      capability: {
        topic: "เรียนไหวมั้ย",
        hint: "ตอบอย่างมั่นใจแต่สมจริง บอกวิธีรับมือกับงานหนัก โปรเจกต์กลุ่ม หรือวิชาที่ท้าทาย รวมถึงวินัยและกำลังใจของตัวเอง",
        variants: [
          "การเรียนใน {faculty} โดยเฉพาะ {major} มีทั้งงานและโปรเจกต์ที่เข้มข้น คิดว่าตัวเองจะเรียนไหวไหมครับ/ค่ะ แล้วมีวิธีรับมืออย่างไร",
          "ถ้าเจอช่วงที่เรียนหนัก สอบหลายวิชา หรือทำงานกลุ่มไม่ราบรื่น เราจะจัดการกับตัวเองอย่างไรให้เรียนไหวตลอดรอดฝั่งครับ/ค่ะ",
          "กรรมการอยากรู้ว่าเราประเมินความพร้อมของตัวเองอย่างไร คิดว่าเรียน {major} ไหวไหมครับ/ค่ะ เพราะอะไร"
        ]
      },
      strengthsWeaknesses: {
        topic: "จุดแข็งและจุดอ่อน",
        hint: "บอกจุดแข็งที่ช่วยในการเรียน/ทำงาน และบอกจุดอ่อนอย่างตรงไปตรงมาพร้อมวิธีแก้ไขหรือพัฒนาตัวเองให้ดีขึ้น",
        variants: [
          "ช่วยบอกจุดแข็งและจุดอ่อนของตัวเองหน่อยครับ/ค่ะ แล้วจุดอ่อนนั้นเราจะปรับปรุงหรือรับมืออย่างไรระหว่างที่เรียนอยู่",
          "ถ้าให้มองตัวเองอย่างตรงไปตรงมา อะไรคือจุดแข็งที่สุดของเรา และมีจุดอ่อนอะไรที่อยากพัฒนาให้ดีขึ้นครับ/ค่ะ",
          "จุดแข็งของเราจะช่วยอะไรในการเรียน {major} ได้บ้าง และเรามีวิธีจัดการจุดอ่อนของตัวเองอย่างไรครับ/ค่ะ"
        ]
      },
      otherUniversities: {
        topic: "ยื่นมหาวิทยาลัยอื่นด้วยไหม",
        hint: "ตอบอย่างตรงไปตรงมาและให้เกียรติสถาบัน เน้นว่าหากติดที่นี่หรือมีโอกาสเลือก จะพิจารณาจากความเหมาะสมและตั้งใจกับที่ไหนอย่างไร",
        variants: [
          "ตอนนี้เรามีการยื่นสมัครหรือเล็งมหาวิทยาลัยอื่นไว้ด้วยไหมครับ/ค่ะ แล้วถ้ามีโอกาสได้หลายที่ เราตัดสินใจอย่างไร",
          "นอกจาก มทร.อีสาน แล้ว ได้สมัครที่อื่นไว้ด้วยหรือเปล่าครับ/ค่ะ อะไรทำให้เราอยากมาที่นี่",
          "กรรมการถามตรงๆ นะครับ/ค่ะ ว่าเรายื่นที่อื่นไว้ด้วยไหม และถ้าติดที่นี่จริงๆ ความตั้งใจของเราเป็นอย่างไร"
        ]
      },
      freeQa: {
        topic: "มีอะไรจะถามไหม (ถาม-ตอบอิสระ)",
        hint: "พิมพ์คำถามที่อยากรู้จริงเกี่ยวกับการเรียน {major} การฝึกงาน ชีวิตนักศึกษา หรือพิมพ์ตอบกลับเมื่ออาจารย์ถามต่อได้หลายรอบครับ",
        variants: [
          "สัมภาษณ์มาถึงช่วงท้ายแล้วครับ/ค่ะ เรามีคำถามอะไรอยากจะถามอาจารย์เกี่ยวกับสาขา {major} หรือการเรียนที่ มทร.อีสาน ไหมครับ/ค่ะ (พิมพ์ถามและคุยโต้ตอบกลับไปมาได้เลย)",
          "ก่อนจบการสัมภาษณ์ มีเรื่องไหนที่เรายังสงสัยหรืออยากสอบถามอาจารย์เพิ่มเติมไหมครับ/ค่ะ ถามได้เต็มที่เลยนะ"
        ]
      }
    };

    const STEP_KEYS = [
      "intro",
      "reason",
      "curriculum",
      "capability",
      "strengthsWeaknesses",
      "otherUniversities",
      "freeQa"
    ];

    // ==========================================
    // 3. STATE MANAGEMENT
    // ==========================================
    const state = {
      studentName: "นศท.ณัฐชนน ศรีเมือง",
      faculty: RMUTI_DATA[0].faculty,
      major: RMUTI_DATA[0].majors[0].name,
      shuffleOrder: true,
      voiceEnabled: true,
      apiKey: localStorage.getItem("rmuti_gemini_api_key") || "",
      questions: [], // array of { key, topic, text, hint }
      currentIndex: 0,
      results: [], // for steps 0..5: { key, topic, question, answer, score, comment, tip }
      currentMood: "welcoming",
      autoNextTimer: null,
      autoNextPaused: false,
      autoNextSeconds: 4,
      freeChatHistory: [] // { role: 'prof'|'user', text: string }
    };

    // ==========================================
    // 4. SVG ROOM & PROFESSOR AVATAR RENDERER
    // ==========================================
    function renderInterviewSceneSVG(mood = "welcoming", nod = false) {
      const moodConfig = {
        welcoming: {
          label: "ยิ้มต้อนรับ",
          browAngleL: 0,
          browAngleR: 0,
          browYOffset: 0,
          eyeType: "smile",
          mouthPath: "M 183 224 Q 200 238 217 224",
          cheekOpacity: 0.35,
          handPose: "desk"
        },
        listening: {
          label: "ตั้งใจรับฟัง",
          browAngleL: -4,
          browAngleR: 4,
          browYOffset: -2,
          eyeType: "open",
          mouthPath: "M 187 226 Q 200 232 213 226",
          cheekOpacity: 0.15,
          handPose: "note"
        },
        thinking: {
          label: "ครุ่นคิดวิเคราะห์",
          browAngleL: -10,
          browAngleR: 6,
          browYOffset: -4,
          eyeType: "squint",
          mouthPath: "M 188 228 Q 199 224 210 228",
          cheekOpacity: 0.1,
          handPose: "chin"
        },
        impressed: {
          label: "ประทับใจคำตอบ",
          browAngleL: -8,
          browAngleR: 8,
          browYOffset: -5,
          eyeType: "happyArc",
          mouthPath: "M 180 222 Q 200 244 220 222 Z",
          cheekOpacity: 0.5,
          handPose: "thumbs"
        },
        serious: {
          label: "จริงจัง / กดดันเล็กน้อย",
          browAngleL: 12,
          browAngleR: -12,
          browYOffset: 3,
          eyeType: "focused",
          mouthPath: "M 185 229 L 215 229",
          cheekOpacity: 0.05,
          handPose: "desk"
        },
        encouraging: {
          label: "ให้กำลังใจ / ยิ้มอบอุ่น",
          browAngleL: -5,
          browAngleR: 5,
          browYOffset: -2,
          eyeType: "smile",
          mouthPath: "M 182 224 Q 200 239 218 224",
          cheekOpacity: 0.35,
          handPose: "desk"
        }
      };

      const cfg = moodConfig[mood] || moodConfig.welcoming;

      const renderEyes = () => {
        if (cfg.eyeType === "happyArc") {
          return `
            <path d="M 173 200 Q 182 191 191 200" fill="none" stroke="#1e293b" stroke-width="3.2" stroke-linecap="round"/>
            <path d="M 209 200 Q 218 191 227 200" fill="none" stroke="#1e293b" stroke-width="3.2" stroke-linecap="round"/>
          `;
        }
        if (cfg.eyeType === "smile") {
          return `
            <circle cx="182" cy="199" r="5.5" fill="#1e293b"/>
            <circle cx="184" cy="197" r="1.8" fill="#ffffff"/>
            <circle cx="218" cy="199" r="5.5" fill="#1e293b"/>
            <circle cx="220" cy="197" r="1.8" fill="#ffffff"/>
          `;
        }
        if (cfg.eyeType === "squint") {
          return `
            <ellipse cx="182" cy="200" rx="5.5" ry="3.6" fill="#1e293b"/>
            <ellipse cx="218" cy="200" rx="5.5" ry="3.6" fill="#1e293b"/>
          `;
        }
        return `
          <circle cx="182" cy="200" r="5" fill="#1e293b"/>
          <circle cx="183.5" cy="198.5" r="1.6" fill="#ffffff"/>
          <circle cx="218" cy="200" r="5" fill="#1e293b"/>
          <circle cx="219.5" cy="198.5" r="1.6" fill="#ffffff"/>
        `;
      };

      const mouthFill = cfg.eyeType === "happyArc" ? "#be123c" : "none";

      return `
        <svg viewBox="0 0 640 400" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="ห้องสัมภาษณ์และอาจารย์ผู้สัมภาษณ์">
          <defs>
            <linearGradient id="wallGrad" x1="0" y1="0" x2="0" y2="1">
              <stop offset="0%" stop-color="#f8fafc"/>
              <stop offset="100%" stop-color="#e2e8f0"/>
            </linearGradient>
            <linearGradient id="windowSky" x1="0" y1="0" x2="0" y2="1">
              <stop offset="0%" stop-color="#bae6fd"/>
              <stop offset="100%" stop-color="#f0f9ff"/>
            </linearGradient>
            <linearGradient id="bannerGrad" x1="0" y1="0" x2="1" y2="0">
              <stop offset="0%" stop-color="#ea580c"/>
              <stop offset="55%" stop-color="#f59e0b"/>
              <stop offset="100%" stop-color="#1e293b"/>
            </linearGradient>
            <linearGradient id="deskGrad" x1="0" y1="0" x2="0" y2="1">
              <stop offset="0%" stop-color="#92400e"/>
              <stop offset="100%" stop-color="#78350f"/>
            </linearGradient>
            <linearGradient id="skinGrad" x1="0" y1="0" x2="0" y2="1">
              <stop offset="0%" stop-color="#fde68a"/>
              <stop offset="100%" stop-color="#f5cba7"/>
            </linearGradient>
          </defs>

          <!-- Wall -->
          <rect x="0" y="0" width="640" height="310" fill="url(#wallGrad)"/>
          <!-- Wainscoting / Baseboard -->
          <rect x="0" y="278" width="640" height="32" fill="#cbd5e1"/>
          <rect x="0" y="274" width="640" height="5" fill="#94a3b8"/>

          <!-- Left Window with Natural Light & Tree Shadows -->
          <g id="windowGroup">
            <rect x="34" y="34" width="142" height="175" rx="8" fill="#ffffff" stroke="#94a3b8" stroke-width="5"/>
            <rect x="42" y="42" width="126" height="159" rx="4" fill="url(#windowSky)"/>
            <!-- Outside Foliage Hint -->
            <circle cx="75" cy="155" r="32" fill="#86efac" opacity="0.55"/>
            <circle cx="105" cy="165" r="28" fill="#4ade80" opacity="0.45"/>
            <circle cx="138" cy="150" r="26" fill="#bbf7d0" opacity="0.5"/>
            <!-- Window Panes -->
            <line x1="105" y1="42" x2="105" y2="201" stroke="#ffffff" stroke-width="5"/>
            <line x1="42" y1="120" x2="168" y2="120" stroke="#ffffff" stroke-width="5"/>
            <!-- Window Sill -->
            <rect x="28" y="209" width="154" height="9" rx="3" fill="#cbd5e1"/>
            <!-- Sunbeam overlay -->
            <polygon points="42,42 168,42 260,295 42,295" fill="#fef08a" opacity="0.14"/>
          </g>

          <!-- Center RMUTI Banner -->
          <g id="rmutiBanner">
            <rect x="205" y="28" width="230" height="72" rx="10" fill="url(#bannerGrad)" stroke="#fbbf24" stroke-width="2.5"/>
            <circle cx="242" cy="64" r="20" fill="#fff7ed" stroke="#fbbf24" stroke-width="2"/>
            <text x="242" y="68" text-anchor="middle" font-size="11" font-weight="700" fill="#c2410c">RMUTI</text>
            <text x="336" y="58" text-anchor="middle" font-size="15" font-weight="700" fill="#ffffff">มทร.อีสาน</text>
            <text x="336" y="78" text-anchor="middle" font-size="10.5" fill="#fef3c7">คณะกรรมการสอบสัมภาษณ์</text>
          </g>

          <!-- Right Bookshelf & Folders -->
          <g id="bookshelf">
            <rect x="462" y="34" width="144" height="190" rx="6" fill="#78350f" stroke="#451a03" stroke-width="2"/>
            <rect x="470" y="42" width="128" height="52" rx="3" fill="#fef3c7"/>
            <rect x="470" y="104" width="128" height="52" rx="3" fill="#fef3c7"/>
            <rect x="470" y="166" width="128" height="50" rx="3" fill="#fef3c7"/>
            <!-- Books Row 1 -->
            <rect x="478" y="50" width="14" height="42" rx="2" fill="#ea580c"/>
            <rect x="495" y="54" width="12" height="38" rx="2" fill="#1e3a8a"/>
            <rect x="510" y="48" width="16" height="44" rx="2" fill="#0d9488"/>
            <rect x="529" y="56" width="12" height="36" rx="2" fill="#d97706"/>
            <!-- Binders Row 2 -->
            <rect x="478" y="112" width="24" height="42" rx="2" fill="#1e293b"/>
            <rect x="506" y="114" width="24" height="40" rx="2" fill="#c2410c"/>
            <rect x="534" y="110" width="24" height="44" rx="2" fill="#0284c7"/>
          </g>

          <!-- Professor Character -->
          <g class="avatar-bob">
            <g class="${nod ? "nod-anim" : ""}">
              <!-- Suit Jacket & Tie -->
              <path d="M 248 310 Q 254 252 296 244 L 384 244 Q 426 252 432 310 Z" fill="#1e293b"/>
              <polygon points="325,244 355,244 340,295" fill="#ffffff"/>
              <polygon points="335,250 345,250 347,282 340,294 333,282" fill="#ea580c"/>

              <!-- Neck -->
              <rect x="325" y="222" width="30" height="28" rx="8" fill="url(#skinGrad)"/>

              <!-- Head -->
              <ellipse cx="340" cy="184" rx="46" ry="50" fill="url(#skinGrad)" stroke="#d97706" stroke-width="1.2"/>

              <!-- Hair -->
              <path d="M 294 176 Q 296 130 340 130 Q 384 130 386 176 Q 372 152 340 152 Q 308 152 294 176 Z" fill="#1e293b"/>

              <!-- Glasses -->
              <rect x="306" y="175" width="28" height="19" rx="5" fill="rgba(255,255,255,0.25)" stroke="#334155" stroke-width="2.2"/>
              <rect x="346" y="175" width="28" height="19" rx="5" fill="rgba(255,255,255,0.25)" stroke="#334155" stroke-width="2.2"/>
              <line x1="334" y1="184" x2="346" y2="184" stroke="#334155" stroke-width="2.2"/>

              <!-- Eyebrows -->
              <g transform="translate(0, ${cfg.browYOffset})">
                <line x1="308" y1="168" x2="332" y2="${168 + cfg.browAngleL * 0.35}" stroke="#1e293b" stroke-width="3" stroke-linecap="round"/>
                <line x1="348" y1="${168 + cfg.browAngleR * 0.35}" x2="372" y2="168" stroke="#1e293b" stroke-width="3" stroke-linecap="round"/>
              </g>

              <!-- Eyes shifted to head x=340 -->
              <g transform="translate(140, -16)">
                ${renderEyes()}
              </g>

              <!-- Cheeks -->
              <ellipse cx="312" cy="202" rx="8" ry="4.5" fill="#fb7185" opacity="${cfg.cheekOpacity}"/>
              <ellipse cx="368" cy="202" rx="8" ry="4.5" fill="#fb7185" opacity="${cfg.cheekOpacity}"/>

              <!-- Nose -->
              <path d="M 340 186 L 337 200 L 344 201" fill="none" stroke="#b45309" stroke-width="2" stroke-linecap="round"/>

              <!-- Mouth shifted to head x=340 -->
              <g transform="translate(140, -16)">
                <path d="${cfg.mouthPath}" fill="${mouthFill}" stroke="#7f1d1d" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"/>
              </g>

              <!-- Chin hand pose if thinking -->
              ${cfg.handPose === "chin" ? `
                <ellipse cx="364" cy="226" rx="14" ry="10" fill="url(#skinGrad)" stroke="#d97706" stroke-width="1.2"/>
              ` : ""}
            </g>
          </g>

          <!-- Foreground Interview Desk -->
          <rect x="0" y="302" width="640" height="98" fill="url(#deskGrad)"/>
          <rect x="0" y="295" width="640" height="10" rx="3" fill="#b45309"/>

          <!-- Portfolio Folder on Desk -->
          <g transform="translate(95, 315)">
            <polygon points="0,12 95,0 135,24 40,38" fill="#ea580c" stroke="#9a3412" stroke-width="1.5"/>
            <polygon points="8,14 92,4 124,23 40,34" fill="#fff7ed"/>
            <text x="64" y="22" text-anchor="middle" font-size="9.5" font-weight="700" fill="#9a3412" transform="rotate(-7 64 22)">PORTFOLIO</text>
          </g>

          <!-- Laptop on Desk -->
          <g transform="translate(265, 310)">
            <rect x="0" y="0" width="96" height="56" rx="5" fill="#1e293b" stroke="#64748b" stroke-width="2"/>
            <rect x="6" y="6" width="84" height="44" rx="2" fill="#38bdf8" opacity="0.25"/>
            <polygon points="-10,56 106,56 114,66 -18,66" fill="#475569"/>
          </g>

          <!-- Nameplate on Desk -->
          <g transform="translate(390, 326)">
            <polygon points="0,24 14,0 146,0 160,24" fill="#0f172a" stroke="#fbbf24" stroke-width="1.8"/>
            <text x="80" y="16" text-anchor="middle" font-size="10.5" font-weight="700" fill="#fbbf24">ผศ.ดร.ธนากร</text>
          </g>

          <!-- Coffee Mug & Pen Holder -->
          <g transform="translate(565, 314)">
            <rect x="0" y="8" width="24" height="24" rx="4" fill="#ffffff" stroke="#94a3b8" stroke-width="1.5"/>
            <path d="M 24 12 Q 32 12 32 19 Q 32 26 24 26" fill="none" stroke="#94a3b8" stroke-width="2"/>
            <rect x="-32" y="4" width="18" height="28" rx="3" fill="#334155"/>
            <line x1="-25" y1="-6" x2="-27" y2="4" stroke="#ea580c" stroke-width="2.5"/>
            <line x1="-20" y1="-8" x2="-20" y2="4" stroke="#fbbf24" stroke-width="2.5"/>
          </g>
        </svg>
      `;
    }

    function setProfessorMood(mood, nod = false) {
      state.currentMood = mood;
      const labels = {
        welcoming: "ยิ้มต้อนรับ",
        listening: "ตั้งใจรับฟัง",
        thinking: "ครุ่นคิดวิเคราะห์",
        impressed: "ประทับใจคำตอบ",
        serious: "จริงจัง / กดดันเล็กน้อย",
        encouraging: "ให้กำลังใจ / ยิ้มอบอุ่น"
      };
      const badge = document.getElementById("moodBadge");
      if (badge) badge.textContent = labels[mood] || "ยิ้มต้อนรับ";
      const container = document.getElementById("interviewRoomContainer");
      if (container) container.innerHTML = renderInterviewSceneSVG(mood, nod);
    }

    // ==========================================
    // 5. VOICE SYNTHESIS (THAI TTS) & SPEECH INPUT
    // ==========================================
    function speakThai(text) {
      if (!state.voiceEnabled || !("speechSynthesis" in window)) return;
      try {
        window.speechSynthesis.cancel();
        const utter = new SpeechSynthesisUtterance(text);
        utter.lang = "th-TH";
        utter.rate = 1.02;
        const voices = window.speechSynthesis.getVoices();
        const thVoice = voices.find(v => v.lang && v.lang.toLowerCase().startsWith("th"));
        if (thVoice) utter.voice = thVoice;
        window.speechSynthesis.speak(utter);
      } catch (_) {}
    }

    function startSpeechRecognition(targetTextareaId, statusElId) {
      const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition;
      const statusEl = statusElId ? document.getElementById(statusElId) : null;
      if (!SpeechRecognition) {
        if (statusEl) statusEl.textContent = "เบราว์เซอร์นี้ไม่รองรับการพิมพ์ด้วยเสียง สามารถพิมพ์คำตอบได้โดยตรงครับ";
        return;
      }
      const rec = new SpeechRecognition();
      rec.lang = "th-TH";
      rec.interimResults = false;
      rec.maxAlternatives = 1;

      if (statusEl) statusEl.textContent = "🎤 กำลังฟังเสียงของคุณ...";
      setProfessorMood("listening", false);

      rec.onresult = (event) => {
        const transcript = event.results[0][0].transcript;
        const ta = document.getElementById(targetTextareaId);
        if (ta) {
          ta.value = ta.value ? `${ta.value} ${transcript}` : transcript;
        }
        if (statusEl) statusEl.textContent = "รับเสียงเรียบร้อยแล้วครับ";
      };

      rec.onerror = () => {
        if (statusEl) statusEl.textContent = "ไม่สามารถรับเสียงได้ กรุณาตรวจสอบสิทธิ์ไมโครโฟนหรือพิมพ์คำตอบแทนครับ";
      };

      rec.onend = () => {
        if (statusEl && statusEl.textContent.includes("กำลังฟัง")) {
          statusEl.textContent = "";
        }
      };

      rec.start();
    }

    // ==========================================
    // 6. QUESTION GENERATION & EVALUATION ENGINE
    // ==========================================
    function formatTemplate(str) {
      return str
        .replaceAll("{faculty}", state.faculty)
        .replaceAll("{major}", state.major)
        .replaceAll("{name}", state.studentName);
    }

    function generateRandomQuestions() {
      const pickVariant = (key) => {
        const list = QUESTION_BANK[key].variants;
        const raw = list[Math.floor(Math.random() * list.length)];
        return formatTemplate(raw);
      };

      const middleKeys = ["reason", "curriculum", "capability", "strengthsWeaknesses", "otherUniversities"];
      if (state.shuffleOrder) {
        for (let i = middleKeys.length - 1; i > 0; i--) {
          const j = Math.floor(Math.random() * (i + 1));
          [middleKeys[i], middleKeys[j]] = [middleKeys[j], middleKeys[i]];
        }
      }

      const orderedKeys = ["intro", ...middleKeys, "freeQa"];

      state.questions = orderedKeys.map((key, idx) => ({
        stepNumber: idx + 1,
        key,
        topic: QUESTION_BANK[key].topic,
        text: pickVariant(key),
        hint: formatTemplate(QUESTION_BANK[key].hint)
      }));
    }

    function evaluateLocally(questionObj, answerText) {
      const clean = answerText.trim();
      const len = clean.length;
      let score = 6;
      let mood = "encouraging";
      let comment = "";
      let tip = "";

      if (len < 12) {
        score = 4;
        mood = "serious";
        comment = "คำตอบยังสั้นเกินไปนิดนึงครับ อาจารย์อยากฟังเหตุผลหรือรายละเอียดเพิ่มเติมอีกหน่อย";
        tip = `ลองขยายความเพิ่มอีก 2–3 ประโยค และเชื่อมโยงกับสาขา ${state.major} ที่ มทร.อีสาน`;
      } else if (len < 45) {
        score = 7;
        mood = "welcoming";
        comment = "สื่อสารได้เข้าใจเบื้องต้นครับ แต่ถ้าเพิ่มตัวอย่างจริงหรือเหตุผลเฉพาะตัวจะยิ่งน่าสนใจขึ้นอีก";
        tip = "ยกตัวอย่างประสบการณ์ กิจกรรม หรือทักษะที่เกี่ยวข้องประกอบคำตอบ";
      } else {
        score = 9;
        mood = "impressed";
        comment = "ตอบได้ชัดเจน มีความตั้งใจ และสื่อสารเป็นธรรมชาติครับ ฟังดูมีความพร้อมดี";
        tip = "รักษาระดับความมั่นใจและการเชื่อมโยงเป้าหมายระยะยาวแบบนี้ไว้ในวันสัมภาษณ์จริงครับ";
      }

      const mentionsMajor =
        clean.includes(state.major) ||
        clean.includes("มทร") ||
        clean.includes("ราชมงคล") ||
        clean.includes("อีสาน");

      if (mentionsMajor && score < 10) {
        score += 1;
        mood = "impressed";
      }

      if (questionObj.key === "otherUniversities") {
        const defensiveWords = ["ไม่รู้", "ยังไม่ได้คิด", "บังเอิญ"];
        if (defensiveWords.some(w => clean.includes(w))) {
          score = Math.max(5, score - 1);
          mood = "thinking";
          comment = "คำตอบยังดูลังเลเล็กน้อยครับ เวลาเจอมหาวิทยาลัยอื่นควรตอบอย่างตรงไปตรงมาและแสดงความตั้งใจกับสาขานี้";
          tip = "บอกตามตรงได้หากยื่นหลายที่ แต่เน้นย้ำว่าหากเลือกแล้วจะทุ่มเทเต็มที่กับสาขานี้";
        }
      }

      if (questionObj.key === "strengthsWeaknesses") {
        const hasWeakness = clean.includes("จุดอ่อน") || clean.includes("ข้อเสีย") || clean.includes("แก้ไข") || clean.includes("ปรับปรุง");
        if (!hasWeakness) {
          tip = "อย่าลืมบอกทั้งจุดแข็งและจุดอ่อน พร้อมวิธีพัฒนาหรือแก้ไขจุดอ่อนนั้นด้วยนะครับ";
        }
      }

      return { score, mood, comment, tip };
    }

    async function evaluateAnswer(questionObj, answerText) {
      if (!state.apiKey) {
        return evaluateLocally(questionObj, answerText);
      }

      try {
        const prompt = `คุณคือ ผศ.ดร.ธนากร กรรมการสอบสัมภาษณ์ของ ${state.faculty} มหาวิทยาลัยเทคโนโลยีราชมงคลอีสาน (มทร.อีสาน)
ผู้สมัครชื่อ "${state.studentName}" กำลังสัมภาษณ์สาขา "${state.major}"
หัวข้อ: ${questionObj.topic}
คำถาม: ${questionObj.text}
คำตอบของผู้สมัคร: "${answerText}"

โปรดประเมินคำตอบเป็นภาษาไทยแบบกันเองแต่มืออาชีพ โดยตอบกลับเป็น JSON เท่านั้น ในรูปแบบ:
{"score": 8, "mood": "impressed", "comment": "...", "tip": "..."}
โดย mood ให้เลือกจาก: welcoming, listening, thinking, impressed, serious, encouraging เท่านั้น และ score เป็นจำนวนเต็ม 1-10`;

        const resp = await fetch(
          `https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=${encodeURIComponent(state.apiKey)}`,
          {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
              contents: [{ parts: [{ text: prompt }] }]
            })
          }
        );

        if (!resp.ok) throw new Error("API error");
        const data = await resp.json();
        const rawText = data?.candidates?.[0]?.content?.parts?.[0]?.text || "";
        const jsonMatch = rawText.match(/\{[\s\S]*\}/);
        if (!jsonMatch) throw new Error("Invalid JSON");
        const parsed = JSON.parse(jsonMatch[0]);
        const validMoods = ["welcoming", "listening", "thinking", "impressed", "serious", "encouraging"];
        return {
          score: Math.min(10, Math.max(1, Number(parsed.score) || 7)),
          mood: validMoods.includes(parsed.mood) ? parsed.mood : "welcoming",
          comment: parsed.comment || "อาจารย์รับฟังคำตอบของคุณแล้วครับ",
          tip: parsed.tip || ""
        };
      } catch (_) {
        return evaluateLocally(questionObj, answerText);
      }
    }

    async function replyFreeQuestion(userText) {
      if (!state.apiKey) {
        const qLower = userText.toLowerCase();
        if (qLower.includes("ฝึกงาน") || qLower.includes("สหกิจ")) {
          return {
            mood: "impressed",
            reply: `ที่ ${state.major} มทร.อีสาน มีทั้งการฝึกงานและสหกิจศึกษาครับ ช่วยให้นักศึกษาได้เห็นหน้างานจริงและสร้างคอนเนกชันก่อนเรียนจบ เราสนใจด้านไหนเป็นพิเศษหรือเปล่าครับ?`
          };
        }
        if (qLower.includes("เตรียมตัว") || qLower.includes("อ่าน") || qLower.includes("พื้นฐาน")) {
          return {
            mood: "encouraging",
            reply: `แนะนำให้ทบทวนพื้นฐานที่เกี่ยวข้องกับ ${state.major} และฝึกเล่าสิ่งที่เราเคยทำหรือสนใจให้กระชับชัดเจนครับ แล้วตอนนี้เราเตรียมพอร์ตหรือพื้นฐานไปถึงไหนแล้ว?`
          };
        }
        if (qLower.includes("กิจกรรม") || qLower.includes("ชมรม") || qLower.includes("หอ") || qLower.includes("สังคม")) {
          return {
            mood: "welcoming",
            reply: `บรรยากาศการเรียนที่ มทร.อีสาน อบอุ่นและเน้นลงมือทำจริงครับ มีทั้งกิจกรรมวิชาการ กีฬา และชมรมให้เข้าร่วม เรามีสไตล์การเข้าสังคมหรือชอบทำกิจกรรมแบบไหนครับ?`
          };
        }
        return {
          mood: "welcoming",
          reply: `เป็นคำถามที่ดีครับ สำหรับ ${state.major} ของ ${state.faculty} อาจารย์สนับสนุนให้นักศึกษาตั้งคำถามและใฝ่รู้แบบนี้เสมอครับ มีเรื่องไหนอยากคุยต่อหรือถามเพิ่มอีกไหมครับ?`
        };
      }

      try {
        const historySnippet = state.freeChatHistory
          .slice(-6)
          .map(m => `${m.role === "user" ? "ผู้สมัคร" : "อาจารย์"}: ${m.text}`)
          .join("
");

        const prompt = `คุณคือ ผศ.ดร.ธนากร อาจารย์ผู้สัมภาษณ์ของ ${state.faculty} มทร.อีสาน กำลังคุยถาม-ตอบอิสระท้ายการสัมภาษณ์กับ "${state.studentName}" ที่สนใจสาขา "${state.major}"
ประวัติการคุยล่าสุด:
${historySnippet}
ข้อความล่าสุดของผู้สมัคร: "${userText}"

ตอบกลับเป็นภาษาไทยอย่างเป็นกันเอง ชัดเจน และชวนคุยต่อได้อีก 1 รอบ ตอบเป็น JSON:
{"mood": "welcoming", "reply": "..."}`;

        const resp = await fetch(
          `https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=${encodeURIComponent(state.apiKey)}`,
          {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ contents: [{ parts: [{ text: prompt }] }] })
          }
        );
        if (!resp.ok) throw new Error("API error");
        const data = await resp.json();
        const rawText = data?.candidates?.[0]?.content?.parts?.[0]?.text || "";
        const match = rawText.match(/\{[\s\S]*\}/);
        if (!match) throw new Error("Parse error");
        const parsed = JSON.parse(match[0]);
        return {
          mood: parsed.mood || "welcoming",
          reply: parsed.reply || "อาจารย์ตอบกลับเรียบร้อยครับ มีอะไรถามเพิ่มไหมครับ?"
        };
      } catch (_) {
        return {
          mood: "welcoming",
          reply: `อาจารย์รับฟังคำถามเรื่อง "${userText}" แล้วครับ สำหรับ ${state.major} ที่ มทร.อีสาน เรามีทั้งภาคทฤษฎีและปฏิบัติเข้มข้น อยากถามรายละเอียดส่วนไหนเพิ่มเติมไหมครับ?`
        };
      }
    }

    // ==========================================
    // 7. UI RENDERING & AUTO-ADVANCE CONTROL
    // ==========================================
    function clearAutoNextTimer() {
      if (state.autoNextTimer) {
        clearInterval(state.autoNextTimer);
        state.autoNextTimer = null;
      }
    }

    function advanceToNextStep() {
      clearAutoNextTimer();
      if (state.currentIndex < state.questions.length - 1) {
        state.currentIndex += 1;
        renderCurrentQuestion();
      } else {
        showSummaryScreen();
      }
    }

    function startAutoNextCountdown() {
      clearAutoNextTimer();
      state.autoNextPaused = false;
      state.autoNextSeconds = 4;

      const countdownEl = document.getElementById("autoNextCountdownText");
      const pauseBtn = document.getElementById("btnPauseAutoNext");
      if (pauseBtn) pauseBtn.textContent = "⏸ หยุดนับ";

      const updateText = () => {
        if (!countdownEl) return;
        if (state.autoNextPaused) {
          countdownEl.textContent = "หยุดการนับถอยหลังชั่วคราวแล้ว กดปุ่มไปข้อถัดไปได้เลยครับ";
        } else {
          countdownEl.textContent = `กำลังไปคำถามถัดไปอัตโนมัติใน ${state.autoNextSeconds} วินาที...`;
        }
      };

      updateText();

      state.autoNextTimer = setInterval(() => {
        if (state.autoNextPaused) return;
        state.autoNextSeconds -= 1;
        if (state.autoNextSeconds <= 0) {
          advanceToNextStep();
        } else {
          updateText();
        }
      }, 1000);
    }

    function populateFacultiesAndMajors() {
      const facSelect = document.getElementById("facultySelect");
      const majSelect = document.getElementById("majorSelect");
      const descBox = document.getElementById("majorDescBox");

      facSelect.innerHTML = RMUTI_DATA.map(
        f => `<option value="${f.faculty}">${f.faculty}</option>`
      ).join("");

      const renderMajors = () => {
        const selectedFac = RMUTI_DATA.find(f => f.faculty === facSelect.value) || RMUTI_DATA[0];
        state.faculty = selectedFac.faculty;
        majSelect.innerHTML = selectedFac.majors
          .map(m => `<option value="${m.name}">${m.name}</option>`)
          .join("");
        updateMajorDesc();
      };

      const updateMajorDesc = () => {
        const selectedFac = RMUTI_DATA.find(f => f.faculty === state.faculty) || RMUTI_DATA[0];
        const selectedMaj = selectedFac.majors.find(m => m.name === majSelect.value) || selectedFac.majors[0];
        state.major = selectedMaj.name;
        descBox.innerHTML = `<strong>${selectedMaj.name}:</strong> ${selectedMaj.desc}`;
        generateRandomQuestions();
        renderSetupPreview();
      };

      facSelect.addEventListener("change", renderMajors);
      majSelect.addEventListener("change", updateMajorDesc);
      renderMajors();
    }

    function renderSetupPreview() {
      document.getElementById("setupRoomContainer").innerHTML = renderInterviewSceneSVG("welcoming", false);
      const listEl = document.getElementById("setupQuestionPreview");
      listEl.innerHTML = state.questions
        .map(
          q => `
          <div class="q-preview-item">
            <span class="q-num-pill">ข้อ ${q.stepNumber}</span>
            <div><strong>${q.topic}:</strong> ${q.text}</div>
          </div>
        `
        )
        .join("");
    }

    function renderStepPills() {
      const pillsEl = document.getElementById("stepPills");
      pillsEl.innerHTML = state.questions
        .map((q, idx) => {
          let cls = "step-pill";
          if (idx === state.currentIndex) cls += " active";
          else if (idx < state.currentIndex) cls += " done";
          return `<div class="${cls}">${q.stepNumber}. ${q.topic.split(" ")[0]}</div>`;
        })
        .join("");

      const pct = ((state.currentIndex + 1) / state.questions.length) * 100;
      document.getElementById("progressFill").style.width = `${pct}%`;
    }

    function renderCurrentQuestion() {
      clearAutoNextTimer();
      const q = state.questions[state.currentIndex];
      renderStepPills();

      document.getElementById("activeMajorTag").textContent = `${state.faculty} • ${q.major || state.major}`;
      document.getElementById("activeCandidateLine").textContent = `ผู้เข้าสัมภาษณ์: ${state.studentName}`;
      document.getElementById("topicLabel").textContent = `คำถามที่ ${q.stepNumber} / ${state.questions.length} • ${q.topic}`;
      document.getElementById("questionText").textContent = q.text;

      const hintBox = document.getElementById("hintBox");
      hintBox.textContent = q.hint;
      hintBox.classList.add("hidden");

      const isFreeQa = q.key === "freeQa";
      document.getElementById("standardAnswerArea").classList.toggle("hidden", isFreeQa);
      document.getElementById("freeQaArea").classList.toggle("hidden", !isFreeQa);

      if (!isFreeQa) {
        document.getElementById("answerTextarea").value = "";
        document.getElementById("feedbackCard").classList.add("hidden");
        document.getElementById("btnSubmitAnswer").disabled = false;
        setProfessorMood("welcoming", false);
      } else {
        setProfessorMood("welcoming", true);
        if (state.freeChatHistory.length === 0) {
          state.freeChatHistory.push({
            role: "prof",
            text: q.text
          });
        }
        renderFreeChatLog();
      }

      speakThai(q.text);
    }

    function renderFreeChatLog() {
      const logEl = document.getElementById("freeChatLog");
      logEl.innerHTML = state.freeChatHistory
        .map(m => {
          const isProf = m.role === "prof";
          return `
            <div class="msg ${isProf ? "prof" : "user"}">
              <div class="msg-meta">${isProf ? "ผศ.ดร.ธนากร" : state.studentName}</div>
              <div>${m.text}</div>
            </div>
          `;
        })
        .join("");
      logEl.scrollTop = logEl.scrollHeight;
    }

    function showScreen(screenId) {
      ["setupScreen", "interviewScreen", "summaryScreen"].forEach(id => {
        document.getElementById(id).classList.toggle("hidden", id !== screenId);
      });
    }

    function showSummaryScreen() {
      clearAutoNextTimer();
      window.speechSynthesis?.cancel();
      showScreen("summaryScreen");

      const totalScore = state.results.reduce((acc, item) => acc + item.score, 0);
      const maxScore = 60;
      document.getElementById("summaryMeta").textContent =
        `ผู้เข้าสัมภาษณ์: ${state.studentName} • ${state.faculty} • สาขา${state.major}`;
      document.getElementById("summaryTotalScore").textContent = `${totalScore} / ${maxScore}`;

      let gradeText = "ต้องฝึกซ้อมเพิ่มเติม";
      let overallAdvice = "";
      if (totalScore >= 50) {
        gradeText = "ยอดเยี่ยม พร้อมสอบสัมภาษณ์จริง";
        overallAdvice = `<strong>ภาพรวมดีมากครับ:</strong> คำตอบชัดเจน มีความมั่นใจ และเชื่อมโยงกับสาขา ${state.major} ของ มทร.อีสาน ได้ดี แนะนำให้เตรียมแฟ้มผลงานและหลักฐานประกอบให้ครบถ้วนครับ`;
      } else if (totalScore >= 36) {
        gradeText = "ผ่านเกณฑ์ดี เพิ่มรายละเอียดอีกนิดจะสมบูรณ์";
        overallAdvice = `<strong>ภาพรวมน่าพอใจครับ:</strong> สามารถสื่อสารประเด็นหลักได้แล้ว หากเพิ่มตัวอย่างประสบการณ์จริง การเล่าจุดแข็ง-จุดอ่อนให้ชัด และตอบคำถามเรื่องมหาวิทยาลัยอื่นอย่างมั่นใจ จะช่วยเพิ่มคะแนนได้อีกมากครับ`;
      } else {
        gradeText = "ควรฝึกซ้อมลำดับคำตอบเพิ่มเติม";
        overallAdvice = `<strong>คำแนะนำเพิ่มเติม:</strong> ลองใช้ปุ่ม "แนวทางการตอบ" ในแต่ละข้อเพื่อจัดโครงสร้างคำตอบให้กระชับและชัดเจนขึ้น แล้วลองกดสัมภาษณ์ซ้ำอีกครั้งเพื่อสร้างความคุ้นเคยครับ`;
      }

      document.getElementById("summaryGradeText").textContent = gradeText;
      document.getElementById("summaryOverallAdvice").innerHTML = overallAdvice;

      const listEl = document.getElementById("summaryReviewList");
      listEl.innerHTML = state.results
        .map(
          (r, i) => `
          <div class="review-item">
            <div style="display:flex; justify-content:space-between; align-items:center; gap:8px; flex-wrap:wrap; margin-bottom:6px;">
              <strong>ข้อ ${i + 1}: ${r.topic}</strong>
              <span class="score-pill">${r.score} / 10</span>
            </div>
            <div style="font-size:13px; color:#475569; margin-bottom:6px;"><strong>คำถาม:</strong> ${r.question}</div>
            <div style="font-size:13.5px; margin-bottom:6px;"><strong>คำตอบของคุณ:</strong> ${r.answer}</div>
            <div style="font-size:13px; color:#15803d;"><strong>ความเห็นอาจารย์:</strong> ${r.comment}</div>
          </div>
        `
        )
        .join("");
    }

    // ==========================================
    // 8. EVENT LISTENERS
    // ==========================================
    function initEvents() {
      document.getElementById("shuffleOrderCheckbox").addEventListener("change", (e) => {
        state.shuffleOrder = e.target.checked;
        generateRandomQuestions();
        renderSetupPreview();
      });

      document.getElementById("btnReshuffleSetup").addEventListener("click", () => {
        generateRandomQuestions();
        renderSetupPreview();
      });

      document.getElementById("btnStartInterview").addEventListener("click", () => {
        state.studentName = document.getElementById("studentName").value.trim() || "ผู้เข้าสัมภาษณ์";
        state.shuffleOrder = document.getElementById("shuffleOrderCheckbox").checked;
        generateRandomQuestions();
        state.currentIndex = 0;
        state.results = [];
        state.freeChatHistory = [];
        showScreen("interviewScreen");
        renderCurrentQuestion();
      });

      document.getElementById("btnNewRandomSetInGame").addEventListener("click", () => {
        generateRandomQuestions();
        state.currentIndex = 0;
        state.results = [];
        state.freeChatHistory = [];
        renderCurrentQuestion();
      });

      document.getElementById("btnFinishEarly").addEventListener("click", showSummaryScreen);
      document.getElementById("btnCompleteInterview").addEventListener("click", showSummaryScreen);

      document.getElementById("btnBackSetup").addEventListener("click", () => {
        clearAutoNextTimer();
        window.speechSynthesis?.cancel();
        showScreen("setupScreen");
      });

      document.getElementById("btnBackToSetupFromSummary").addEventListener("click", () => {
        showScreen("setupScreen");
      });

      document.getElementById("btnRetrySameMajor").addEventListener("click", () => {
        generateRandomQuestions();
        state.currentIndex = 0;
        state.results = [];
        state.freeChatHistory = [];
        showScreen("interviewScreen");
        renderCurrentQuestion();
      });

      document.getElementById("btnToggleHint").addEventListener("click", () => {
        document.getElementById("hintBox").classList.toggle("hidden");
      });

      document.getElementById("btnSpeakQuestion").addEventListener("click", () => {
        const q = state.questions[state.currentIndex];
        if (q) speakThai(q.text);
      });

      document.getElementById("btnClearAnswer").addEventListener("click", () => {
        document.getElementById("answerTextarea").value = "";
      });

      document.getElementById("btnMicAnswer").addEventListener("click", () => {
        startSpeechRecognition("answerTextarea", "micStatusText");
      });

      document.getElementById("btnMicFreeQuestion").addEventListener("click", () => {
        startSpeechRecognition("freeQuestionInput", null);
      });

      document.getElementById("btnSubmitAnswer").addEventListener("click", async () => {
        const ta = document.getElementById("answerTextarea");
        const answerText = ta.value.trim();
        if (!answerText) {
          ta.focus();
          alert("กรุณาพิมพ์หรือพูดตอบคำถามก่อนส่งครับ");
          return;
        }

        const btnSubmit = document.getElementById("btnSubmitAnswer");
        btnSubmit.disabled = true;
        setProfessorMood("thinking", false);

        const q = state.questions[state.currentIndex];
        const evalResult = await evaluateAnswer(q, answerText);

        setProfessorMood(evalResult.mood, evalResult.mood === "impressed");
        speakThai(evalResult.comment);

        // Save or update result for this question index
        const existingIdx = state.results.findIndex(r => r.stepNumber === q.stepNumber);
        const record = {
          stepNumber: q.stepNumber,
          key: q.key,
          topic: q.topic,
          question: q.text,
          answer: answerText,
          score: evalResult.score,
          comment: evalResult.comment,
          tip: evalResult.tip
        };
        if (existingIdx >= 0) state.results[existingIdx] = record;
        else state.results.push(record);

        const fbCard = document.getElementById("feedbackCard");
        fbCard.classList.remove("hidden");
        fbCard.classList.toggle("warn", evalResult.score < 7);

        document.getElementById("feedbackScore").textContent = `คะแนน ${evalResult.score} / 10`;
        document.getElementById("feedbackComment").textContent = evalResult.comment;
        document.getElementById("feedbackTip").textContent = evalResult.tip ? `คำแนะนำ: ${evalResult.tip}` : "";

        startAutoNextCountdown();
      });

      document.getElementById("btnPauseAutoNext").addEventListener("click", () => {
        state.autoNextPaused = !state.autoNextPaused;
        document.getElementById("btnPauseAutoNext").textContent = state.autoNextPaused ? "▶ นับต่อ" : "⏸ หยุดนับ";
        const countdownEl = document.getElementById("autoNextCountdownText");
        if (countdownEl) {
          countdownEl.textContent = state.autoNextPaused
            ? "หยุดการนับถอยหลังชั่วคราวแล้ว กดปุ่มไปข้อถัดไปได้เลยครับ"
            : `กำลังไปคำถามถัดไปอัตโนมัติใน ${state.autoNextSeconds} วินาที...`;
        }
      });

      document.getElementById("btnGoNextNow").addEventListener("click", () => {
        advanceToNextStep();
      });

      document.getElementById("btnSendFreeQuestion").addEventListener("click", async () => {
        const input = document.getElementById("freeQuestionInput");
        const msg = input.value.trim();
        if (!msg) return;
        input.value = "";

        state.freeChatHistory.push({ role: "user", text: msg });
        renderFreeChatLog();
        setProfessorMood("thinking", false);

        const res = await replyFreeQuestion(msg);
        setProfessorMood(res.mood, true);
        state.freeChatHistory.push({ role: "prof", text: res.reply });
        renderFreeChatLog();
        speakThai(res.reply);
      });

      // Voice toggle
      document.getElementById("btnToggleVoice").addEventListener("click", () => {
        state.voiceEnabled = !state.voiceEnabled;
        const btn = document.getElementById("btnToggleVoice");
        btn.textContent = state.voiceEnabled ? "🔊 เสียงพูด: เปิด" : "🔇 เสียงพูด: ปิด";
        if (!state.voiceEnabled) window.speechSynthesis?.cancel();
      });

      // Settings Modal
      const modal = document.getElementById("settingsModal");
      document.getElementById("btnOpenSettings").addEventListener("click", () => {
        document.getElementById("apiKeyInput").value = state.apiKey;
        modal.classList.add("show");
      });
      document.getElementById("btnCloseSettings").addEventListener("click", () => modal.classList.remove("show"));
      modal.addEventListener("click", (e) => {
        if (e.target === modal) modal.classList.remove("show");
      });
      document.getElementById("btnSaveApiKey").addEventListener("click", () => {
        state.apiKey = document.getElementById("apiKeyInput").value.trim();
        localStorage.setItem("rmuti_gemini_api_key", state.apiKey);
        modal.classList.remove("show");
        alert("บันทึกการตั้งค่าเรียบร้อยแล้วครับ");
      });
      document.getElementById("btnClearApiKey").addEventListener("click", () => {
        state.apiKey = "";
        document.getElementById("apiKeyInput").value = "";
        localStorage.removeItem("rmuti_gemini_api_key");
      });
    }

    // Initialize App
    populateFacultiesAndMajors();
    initEvents();
  </script>
</body>
</html>
