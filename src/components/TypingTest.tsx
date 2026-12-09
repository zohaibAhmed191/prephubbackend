'use client';
import { memo, useCallback, useEffect, useMemo, useRef, useState, useSyncExternalStore } from 'react';
import Link from 'next/link';
import { Keyboard, RotateCcw, Shuffle, Timer, Target, Trophy, CheckCircle2, XCircle, ArrowRight, Languages } from 'lucide-react';
import {
  DURATIONS, TARGETS, buildText, charsMatch, computeStats, formatClock, splitWords,
  type TextMode, type TypingLang, type TypingStats,
} from '@/lib/typing';

type Status = 'idle' | 'running' | 'done';

// ---------- personal best (saved in this browser only) ----------
const BEST_KEY = 'ph-typing-best-v1';
const BEST_EVENT = 'ph-typing-best-changed';

function subscribeBest(cb: () => void) {
  window.addEventListener('storage', cb);
  window.addEventListener(BEST_EVENT, cb);
  return () => {
    window.removeEventListener('storage', cb);
    window.removeEventListener(BEST_EVENT, cb);
  };
}
function readBestRaw(): string | null {
  try {
    return localStorage.getItem(BEST_KEY) || '{}';
  } catch {
    return '{}';
  }
}
function parseBest(raw: string | null): Record<string, number> {
  if (!raw) return {};
  try {
    const v = JSON.parse(raw) as unknown;
    return v && typeof v === 'object' ? (v as Record<string, number>) : {};
  } catch {
    return {};
  }
}
function saveBest(key: string, wpm: number): boolean {
  try {
    const all = parseBest(readBestRaw());
    if ((all[key] ?? 0) >= wpm) return false;
    all[key] = wpm;
    localStorage.setItem(BEST_KEY, JSON.stringify(all));
    window.dispatchEvent(new Event(BEST_EVENT));
    return true;
  } catch {
    return false;
  }
}

// ---------- one word of the passage ----------
interface WordProps {
  word: string;
  typedPart: string;
  cursorAt: number; // index inside this word where the cursor is, or -1
  urdu: boolean;
}

const Word = memo(function Word({ word, typedPart, cursorAt, urdu }: WordProps) {
  if (urdu) {
    // Urdu letters join together, so colour the whole word instead of each letter.
    const body = word.trimEnd();
    const space = word.slice(body.length);
    const isCurrent = cursorAt >= 0;
    let cls = 'tt-w';
    if (typedPart.length >= body.length && typedPart.length > 0 && !isCurrent) {
      let ok = true;
      for (let i = 0; i < word.length && i < typedPart.length; i++) if (!charsMatch(word[i], typedPart[i])) ok = false;
      cls += ok ? ' tt-w-ok' : ' tt-w-bad';
    } else if (isCurrent) {
      let ok = true;
      for (let i = 0; i < typedPart.length; i++) if (!charsMatch(word[i], typedPart[i])) ok = false;
      cls += ok ? ' tt-w-cur' : ' tt-w-cur tt-w-curbad';
    }
    return (
      <span className={cls} data-cursor={isCurrent ? '1' : undefined}>
        {body}
        {space}
      </span>
    );
  }
  return (
    <span className="tt-word">
      {Array.from(word).map((ch, i) => {
        let cls = 'tt-c';
        if (i < typedPart.length) cls += charsMatch(ch, typedPart[i]) ? ' tt-ok' : ch === ' ' ? ' tt-bad tt-bad-space' : ' tt-bad';
        if (i === cursorAt) cls += ' tt-cur';
        return (
          <span key={i} className={cls} data-cursor={i === cursorAt ? '1' : undefined}>
            {ch}
          </span>
        );
      })}
    </span>
  );
});

// ---------- main component ----------
export default function TypingTest({ compact = false }: { compact?: boolean }) {
  const [lang, setLang] = useState<TypingLang>('en');
  const [mode, setMode] = useState<TextMode>('paragraph');
  const [minutes, setMinutes] = useState<number>(1);
  const [targetId, setTargetId] = useState<string>('30');
  const [seed, setSeed] = useState<number>(1);

  const [typed, setTyped] = useState('');
  const [keystrokes, setKeystrokes] = useState(0);
  const [mistakes, setMistakes] = useState(0);
  const [status, setStatus] = useState<Status>('idle');
  const [startedAt, setStartedAt] = useState(0);
  const [now, setNow] = useState(0);
  const [finishedAt, setFinishedAt] = useState(0);
  const [focused, setFocused] = useState(false);
  const [newBest, setNewBest] = useState(false);

  const inputRef = useRef<HTMLTextAreaElement>(null);
  const boxRef = useRef<HTMLDivElement>(null);
  // Mirrors of the latest values for the timer callback (never read during render).
  const live = useRef({ typed: '', keystrokes: 0, mistakes: 0 });

  const urdu = lang === 'ur';
  const textMode: TextMode = urdu ? 'paragraph' : mode;
  const durationMs = minutes * 60000;
  const target = TARGETS.find(t => t.id === targetId) ?? TARGETS[0];

  const text = useMemo(() => buildText(lang, textMode, minutes, seed), [lang, textMode, minutes, seed]);
  const words = useMemo(() => splitWords(text), [text]);

  const bestRaw = useSyncExternalStore(subscribeBest, readBestRaw, () => null);
  const bestKey = `${lang}-${textMode}-${minutes}`;
  const best = parseBest(bestRaw)[bestKey] ?? 0;

  const elapsed =
    status === 'idle' ? 0 : Math.min(durationMs, Math.max(0, (status === 'done' ? finishedAt : now) - startedAt));
  const remaining = durationMs - elapsed;
  const stats: TypingStats = computeStats(text, typed, elapsed, keystrokes, mistakes);
  const showLiveWpm = elapsed >= 2000;

  const finish = useCallback(
    (endTime: number, start: number, finalTyped: string, ks: number, mk: number) => {
      const end = Math.min(endTime, start + durationMs);
      setStatus('done');
      setFinishedAt(end);
      setNow(end);
      const s = computeStats(text, finalTyped, end - start, ks, mk);
      setNewBest(s.typedChars > 0 && saveBest(bestKey, s.netWpm));
      inputRef.current?.blur();
    },
    [durationMs, text, bestKey],
  );

  // Countdown timer while a test is running.
  useEffect(() => {
    if (status !== 'running') return;
    const id = window.setInterval(() => {
      const t = Date.now();
      if (t - startedAt >= durationMs) {
        window.clearInterval(id);
        const l = live.current;
        finish(startedAt + durationMs, startedAt, l.typed, l.keystrokes, l.mistakes);
      } else {
        setNow(t);
      }
    }, 200);
    return () => window.clearInterval(id);
  }, [status, startedAt, durationMs, finish]);

  // Keep the line being typed in view (scrolls the text box, not the page).
  useEffect(() => {
    const box = boxRef.current;
    if (!box) return;
    const el = box.querySelector<HTMLElement>('[data-cursor="1"]');
    if (!el) {
      box.scrollTop = 0;
      return;
    }
    const line = parseFloat(getComputedStyle(box).lineHeight) || 36;
    const wanted = Math.max(0, el.offsetTop - line);
    if (Math.abs(box.scrollTop - wanted) > 2) box.scrollTop = wanted;
  }, [typed.length, text]);

  const reset = useCallback((nextSeed?: number) => {
    setTyped('');
    setKeystrokes(0);
    setMistakes(0);
    setStatus('idle');
    setStartedAt(0);
    setNow(0);
    setFinishedAt(0);
    setNewBest(false);
    live.current = { typed: '', keystrokes: 0, mistakes: 0 };
    if (nextSeed !== undefined) setSeed(nextSeed);
    window.setTimeout(() => inputRef.current?.focus({ preventScroll: true }), 0);
  }, []);

  const newText = () => reset(Math.floor(Math.random() * 1_000_000) + 2);

  const onInput = (e: React.ChangeEvent<HTMLTextAreaElement>) => {
    if (status === 'done') return;
    let v = e.target.value.replace(/[\r\n\t]/g, ' ');
    if (v.length > text.length) v = v.slice(0, text.length);
    const prev = live.current.typed;
    let ks = live.current.keystrokes;
    let mk = live.current.mistakes;
    if (v.length > prev.length) {
      // Count only newly typed characters (backspace is free; mistakes still count).
      const from = v.startsWith(prev) ? prev.length : 0;
      for (let i = from; i < v.length; i++) {
        if (i < prev.length && prev[i] === v[i]) continue;
        ks++;
        if (!charsMatch(text[i], v[i])) mk++;
      }
    }
    let start = startedAt;
    if (status === 'idle') {
      if (v.length === 0) return;
      start = Date.now();
      setStartedAt(start);
      setNow(start);
      setStatus('running');
    }
    live.current = { typed: v, keystrokes: ks, mistakes: mk };
    setTyped(v);
    setKeystrokes(ks);
    setMistakes(mk);
    if (v.length >= text.length) finish(Date.now(), start, v, ks, mk);
  };

  // Keep the caret at the end so the text can only be typed in order.
  const keepCaretAtEnd = (e: React.SyntheticEvent<HTMLTextAreaElement>) => {
    const el = e.currentTarget;
    const end = el.value.length;
    if (el.selectionStart !== end || el.selectionEnd !== end) el.setSelectionRange(end, end);
  };

  const onKeyDown = (e: React.KeyboardEvent<HTMLTextAreaElement>) => {
    if (e.key === 'Enter') e.preventDefault();
    if (e.key === 'Escape') {
      e.preventDefault();
      reset();
    }
  };

  const changeSetting = (fn: () => void) => {
    fn();
    reset();
  };

  // Map the typed string onto words.
  const cursor = typed.length;
  const passed = target.wpm > 0 && stats.netWpm >= target.wpm && stats.accuracy >= 90;
  const shownDurations = compact ? DURATIONS.filter(d => d <= 3) : DURATIONS;

  return (
    <div className={`tt-root${compact ? ' tt-compact' : ''}`}>
      {/* settings */}
      <div className="tt-controls" aria-label="Typing test settings">
        {!compact && (
          <div className="tt-group">
            <span className="tt-glabel"><Languages size={14} /> Language</span>
            <div className="tt-seg" role="group" aria-label="Language">
              {([['en', 'English'], ['ur', 'اردو Urdu']] as const).map(([v, l]) => (
                <button key={v} type="button" className={lang === v ? 'on' : ''} aria-pressed={lang === v}
                  onClick={() => changeSetting(() => setLang(v))}>{l}</button>
              ))}
            </div>
          </div>
        )}
        {!compact && !urdu && (
          <div className="tt-group">
            <span className="tt-glabel"><Keyboard size={14} /> Text</span>
            <div className="tt-seg" role="group" aria-label="Text type">
              {([['paragraph', 'Paragraphs'], ['words', 'Common words']] as const).map(([v, l]) => (
                <button key={v} type="button" className={mode === v ? 'on' : ''} aria-pressed={mode === v}
                  onClick={() => changeSetting(() => setMode(v))}>{l}</button>
              ))}
            </div>
          </div>
        )}
        <div className="tt-group">
          <span className="tt-glabel"><Timer size={14} /> Time</span>
          <div className="tt-seg" role="group" aria-label="Test duration">
            {shownDurations.map(d => (
              <button key={d} type="button" className={minutes === d ? 'on' : ''} aria-pressed={minutes === d}
                onClick={() => changeSetting(() => setMinutes(d))}>{d} min</button>
            ))}
          </div>
        </div>
        <div className="tt-group">
          <span className="tt-glabel"><Target size={14} /> Target</span>
          <div className="tt-seg tt-seg-wrap" role="group" aria-label="Target speed">
            {TARGETS.filter(t => !compact || ['none', '30', '40'].includes(t.id)).map(t => (
              <button key={t.id} type="button" className={targetId === t.id ? 'on' : ''} aria-pressed={targetId === t.id}
                title={t.note} onClick={() => setTargetId(t.id)}>{t.wpm ? `${t.wpm} WPM` : 'None'}</button>
            ))}
          </div>
        </div>
      </div>

      {target.wpm > 0 && !compact && <p className="tt-note">{target.note}</p>}

      {/* live stats */}
      <div className="tt-stats" aria-live="off">
        <div className="tt-stat"><span className="tt-sv">{formatClock(remaining)}</span><span className="tt-sl">Time left</span></div>
        <div className="tt-stat"><span className="tt-sv">{showLiveWpm || status === 'done' ? stats.netWpm : '–'}</span><span className="tt-sl">WPM</span></div>
        <div className="tt-stat"><span className="tt-sv">{status === 'idle' ? '–' : `${Math.round(stats.accuracy)}%`}</span><span className="tt-sl">Accuracy</span></div>
        <div className="tt-stat"><span className="tt-sv">{stats.errors}</span><span className="tt-sl">Errors</span></div>
      </div>
      <div className="tt-progress" aria-hidden="true">
        <div className="tt-progress-bar" style={{ width: `${(elapsed / durationMs) * 100}%` }} />
      </div>

      {/* text + hidden input */}
      <div className={`tt-area${focused ? ' focused' : ''}${status === 'done' ? ' done' : ''}`}>
        <div ref={boxRef} className={`tt-text${urdu ? ' tt-urdu' : ''}`} dir={urdu ? 'rtl' : 'ltr'} lang={urdu ? 'ur' : 'en'} aria-hidden="true">
          {words.map(({ word, start }) => {
            const end = start + word.length;
            const typedPart = cursor > start ? typed.slice(start, Math.min(cursor, end)) : '';
            const cursorAt = status !== 'done' && cursor >= start && cursor < end ? cursor - start : -1;
            return <Word key={start} word={word} typedPart={typedPart} cursorAt={cursorAt} urdu={urdu} />;
          })}
        </div>
        <textarea
          ref={inputRef}
          className="tt-input"
          value={typed}
          onChange={onInput}
          onKeyDown={onKeyDown}
          onSelect={keepCaretAtEnd}
          onPaste={e => e.preventDefault()}
          onDrop={e => e.preventDefault()}
          onFocus={() => setFocused(true)}
          onBlur={() => setFocused(false)}
          disabled={status === 'done'}
          dir={urdu ? 'rtl' : 'ltr'}
          lang={urdu ? 'ur' : 'en'}
          autoComplete="off"
          autoCorrect="off"
          autoCapitalize="off"
          spellCheck={false}
          aria-label={`Typing test: type the ${urdu ? 'Urdu' : 'English'} text shown. Timer starts with your first key.`}
        />
        {!focused && status !== 'done' && (
          <div className="tt-overlay" aria-hidden="true">
            <Keyboard size={20} />
            {status === 'idle' ? 'Click here and start typing. The timer starts with your first key.' : 'Click here to continue typing. The timer is still running.'}
          </div>
        )}
      </div>

      {urdu && status !== 'done' && (
        <p className="tt-note">
          Urdu typing needs an Urdu keyboard on your device (Windows: Settings → Time &amp; Language → Language → add Urdu;
          Android/iPhone: add Urdu in your keyboard settings). Arabic and Urdu forms of letters such as ی/ي and ک/ك are both accepted.
        </p>
      )}

      {/* buttons */}
      <div className="tt-actions">
        <button type="button" className="tt-btn" onClick={() => reset()}><RotateCcw size={16} /> Restart</button>
        <button type="button" className="tt-btn" onClick={newText}><Shuffle size={16} /> New text</button>
        {best > 0 && <span className="tt-best"><Trophy size={15} /> Your best ({minutes} min): <strong>{best} WPM</strong></span>}
        {compact && (
          <Link href="/typing-test" className="tt-link">Full typing test (Urdu, 5 &amp; 10 min) <ArrowRight size={15} /></Link>
        )}
      </div>

      {/* result */}
      {status === 'done' && (
        <div className="tt-result" role="status" aria-live="polite">
          <div className="tt-result-head">
            <div>
              <div className="tt-big">{stats.netWpm} <span>WPM</span></div>
              <div className="tt-sub">{Math.round(stats.accuracy)}% accuracy in {formatClock(elapsed)}</div>
            </div>
            {target.wpm > 0 && (
              <div className={`tt-verdict ${passed ? 'pass' : 'fail'}`}>
                {passed ? <CheckCircle2 size={18} /> : <XCircle size={18} />}
                {passed ? `Target ${target.wpm} WPM achieved` : `Below target of ${target.wpm} WPM`}
              </div>
            )}
          </div>
          <div className="tt-grid">
            <div><span>{stats.grossWpm}</span>Gross WPM</div>
            <div><span>{stats.netWpm}</span>Net WPM</div>
            <div><span>{stats.typedChars}</span>Characters typed</div>
            <div><span>{stats.correctChars}</span>Correct characters</div>
            <div><span>{stats.errors}</span>Uncorrected errors</div>
            <div><span>{mistakes}</span>Total mistakes</div>
          </div>
          {newBest && <p className="tt-newbest"><Trophy size={16} /> New personal best for {minutes} minute{minutes > 1 ? 's' : ''}!</p>}
          {target.wpm > 0 && !passed && stats.accuracy < 90 && stats.netWpm >= target.wpm && (
            <p className="tt-tip">Your speed is enough, but most departments also expect 90%+ accuracy. Slow down slightly and avoid errors.</p>
          )}
          {target.wpm > 0 && !passed && stats.netWpm < target.wpm && (
            <p className="tt-tip">You need {target.wpm - stats.netWpm} more WPM. Practise 10–15 minutes daily and keep your eyes on the screen.</p>
          )}
          <div className="tt-actions">
            <button type="button" className="tt-btn primary" onClick={() => reset()}><RotateCcw size={16} /> Try same text again</button>
            <button type="button" className="tt-btn" onClick={newText}><Shuffle size={16} /> New text</button>
          </div>
        </div>
      )}

      <style>{`
        .tt-root{background:var(--white);border:1.5px solid var(--border);border-radius:20px;padding:22px;box-shadow:0 10px 30px -18px rgba(15,23,42,.25)}
        .tt-compact{padding:18px}
        .tt-controls{display:flex;flex-wrap:wrap;gap:14px 22px;margin-bottom:12px}
        .tt-group{display:flex;flex-direction:column;gap:6px}
        .tt-glabel{display:flex;align-items:center;gap:6px;font-size:12px;font-weight:700;color:var(--muted);letter-spacing:.3px;text-transform:uppercase}
        .tt-seg{display:inline-flex;flex-wrap:wrap;max-width:100%;background:var(--bg);border:1px solid var(--border);border-radius:12px;padding:3px;gap:2px}
        .tt-seg-wrap{flex-wrap:wrap}
        .tt-seg button{border:0;background:transparent;padding:7px 12px;border-radius:9px;font-size:13px;font-weight:600;color:var(--dark-3);cursor:pointer;font-family:inherit;white-space:nowrap;transition:background .15s,color .15s}
        .tt-seg button:hover{color:var(--primary)}
        .tt-seg button.on{background:var(--primary);color:#fff;box-shadow:0 4px 10px -4px rgba(27,79,216,.6)}
        .tt-seg button:focus-visible,.tt-btn:focus-visible{outline:2px solid var(--primary);outline-offset:2px}
        .tt-note{font-size:13px;color:var(--muted);margin:4px 0 12px}
        .tt-stats{display:grid;grid-template-columns:repeat(4,1fr);gap:10px;margin:8px 0 10px}
        .tt-stat{background:var(--bg);border:1px solid var(--border);border-radius:14px;padding:10px 8px;text-align:center}
        .tt-sv{display:block;font-family:Sora,sans-serif;font-size:24px;font-weight:800;color:var(--dark);line-height:1.2;font-variant-numeric:tabular-nums}
        .tt-sl{font-size:12px;color:var(--muted);font-weight:600}
        .tt-progress{height:5px;background:var(--border);border-radius:99px;overflow:hidden;margin-bottom:14px}
        .tt-progress-bar{height:100%;background:linear-gradient(90deg,#1B4FD8,#6366F1);transition:width .2s linear}
        .tt-area{position:relative;border:2px solid var(--border);border-radius:16px;background:#FBFCFE;transition:border-color .15s,box-shadow .15s}
        .tt-area.focused{border-color:var(--primary);box-shadow:0 0 0 4px var(--primary-light)}
        .tt-area.done{opacity:.75}
        .tt-text{height:calc(3 * 1.9em);overflow:hidden;position:relative;margin:16px 18px;padding:0;font-family:'DM Mono','Consolas','Menlo',monospace;font-size:20px;line-height:1.9em;color:#94A3B8;white-space:pre-wrap;word-break:normal;overflow-wrap:break-word;user-select:none}
        .tt-compact .tt-text{font-size:18px}
        .tt-urdu{font-family:'Noto Nastaliq Urdu','Jameel Noori Nastaleeq','Urdu Typesetting','Noto Naskh Arabic','Segoe UI',sans-serif;font-size:24px;line-height:2.4em;height:calc(3 * 2.4em)}
        .tt-c.tt-ok{color:var(--dark)}
        .tt-c.tt-bad{color:#DC2626;background:#FEE2E2;border-radius:3px}
        .tt-c.tt-bad-space{background:#FCA5A5}
        .tt-c.tt-cur{border-left:2px solid var(--primary);margin-left:-2px;animation:ttBlink 1s step-end infinite}
        .tt-w{border-radius:6px;padding:0 1px}
        .tt-w-ok{color:var(--dark)}
        .tt-w-bad{color:#DC2626;background:#FEE2E2}
        .tt-w-cur{color:var(--primary);background:var(--primary-light)}
        .tt-w-curbad{color:#DC2626;background:#FEE2E2;text-decoration:underline}
        @keyframes ttBlink{50%{border-left-color:transparent}}
        .tt-input{position:absolute;inset:0;width:100%;height:100%;opacity:0;resize:none;border:0;padding:0;margin:0;font-size:16px;cursor:text;color:transparent;caret-color:transparent;background:transparent}
        .tt-input:disabled{cursor:default}
        .tt-overlay{position:absolute;inset:0;display:flex;align-items:center;justify-content:center;gap:10px;text-align:center;padding:16px;font-size:15px;font-weight:600;color:var(--primary);background:rgba(255,255,255,.82);border-radius:14px;pointer-events:none}
        .tt-actions{display:flex;flex-wrap:wrap;align-items:center;gap:10px;margin-top:14px}
        .tt-btn{display:inline-flex;align-items:center;gap:7px;padding:9px 16px;border-radius:11px;border:1.5px solid var(--border);background:var(--white);color:var(--dark-3);font-weight:600;font-size:14px;cursor:pointer;font-family:inherit}
        .tt-btn:hover{border-color:var(--primary);color:var(--primary)}
        .tt-btn.primary{background:var(--primary);border-color:var(--primary);color:#fff}
        .tt-btn.primary:hover{background:var(--primary-dark);color:#fff}
        .tt-best{display:inline-flex;align-items:center;gap:6px;font-size:13px;color:var(--muted)}
        .tt-best strong{color:var(--dark)}
        .tt-link{margin-left:auto;display:inline-flex;align-items:center;gap:6px;font-size:14px;font-weight:700;color:var(--primary);text-decoration:none}
        .tt-result{margin-top:18px;border-radius:16px;padding:20px;background:linear-gradient(135deg,#EEF3FF,#F5F3FF);border:1.5px solid #DCE4FF}
        .tt-result-head{display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:12px;margin-bottom:14px}
        .tt-big{font-family:Sora,sans-serif;font-size:44px;font-weight:800;color:var(--primary);line-height:1}
        .tt-big span{font-size:18px;color:var(--muted)}
        .tt-sub{font-size:14px;color:var(--muted);margin-top:6px}
        .tt-verdict{display:inline-flex;align-items:center;gap:8px;padding:9px 14px;border-radius:12px;font-weight:700;font-size:14px}
        .tt-verdict.pass{background:var(--success-light);color:#166534}
        .tt-verdict.fail{background:#FEE2E2;color:#991B1B}
        .tt-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:10px}
        .tt-grid div{background:var(--white);border:1px solid var(--border);border-radius:12px;padding:10px;text-align:center;font-size:12px;color:var(--muted);font-weight:600}
        .tt-grid span{display:block;font-family:Sora,sans-serif;font-size:20px;font-weight:800;color:var(--dark)}
        .tt-newbest{display:flex;align-items:center;gap:8px;margin:12px 0 0;font-weight:700;color:#B45309}
        .tt-tip{margin:12px 0 0;font-size:14px;color:var(--dark-3)}
        @media(max-width:640px){
          .tt-root{padding:14px;border-radius:16px}
          .tt-controls{gap:12px}
          .tt-seg button{padding:7px 10px}
          .tt-stats{grid-template-columns:repeat(2,1fr)}
          .tt-text{font-size:17px}
          .tt-urdu{font-size:21px}
          .tt-grid{grid-template-columns:repeat(2,1fr)}
          .tt-link{margin-left:0}
          .tt-big{font-size:36px}
        }
        @media(prefers-reduced-motion:reduce){.tt-c.tt-cur{animation:none}.tt-progress-bar{transition:none}}
      `}</style>
    </div>
  );
}
