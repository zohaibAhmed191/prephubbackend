// Typing test engine: passages, text building and scoring.
// Pure functions only (no React), so results are easy to test and reuse.

export type TypingLang = 'en' | 'ur';
export type TextMode = 'paragraph' | 'words';

export const DURATIONS = [1, 2, 3, 5, 10] as const; // minutes

export interface TargetPreset {
  id: string;
  label: string;
  wpm: number; // 0 = no target
  note: string;
}

// Speeds quoted here come from real advertisements listed on PrepHub PK.
export const TARGETS: TargetPreset[] = [
  { id: 'none', label: 'Free practice', wpm: 0, note: 'No target, just practise.' },
  { id: '25', label: '25 WPM', wpm: 25, note: 'Entry level for many junior clerk tests.' },
  { id: '30', label: '30 WPM', wpm: 30, note: 'Common LDC requirement (e.g. PIMS LDC 2026).' },
  { id: '35', label: '35 WPM', wpm: 35, note: 'Good speed for UDC / Assistant tests.' },
  { id: '40', label: '40 WPM', wpm: 40, note: 'Supreme Court LDC and PIMS Stenotypist (2026 adverts).' },
  { id: '50', label: '50 WPM', wpm: 50, note: 'Excellent speed for data entry and steno posts.' },
];

// Original practice passages written for PrepHub PK (office, civics and general topics).
export const EN_PASSAGES: string[] = [
  'A good clerk keeps every file in order. Each letter that reaches the office is entered in the diary register, given a number and sent to the officer concerned. When a reply is ready, it is checked, signed and posted the same day. This simple routine saves time and makes sure that no case is lost or forgotten.',
  'Pakistan came into being on 14 August 1947 after a long struggle led by Quaid-e-Azam Muhammad Ali Jinnah. The country has four provinces, two administered territories and a federal capital at Islamabad. Its people speak many languages, but Urdu is the national language that connects them all.',
  'Computers have changed the way government offices work. Records that once filled many cupboards can now be stored on a single server and searched in a few seconds. However, data must be backed up regularly and protected with strong passwords, because a lost file can cause serious problems for the public.',
  'Typing speed improves with daily practice, not with hurry. Sit straight, keep your wrists relaxed and rest your fingers on the home row keys. Look at the screen instead of the keyboard and try to type without stopping. Accuracy comes first; speed will follow once your fingers learn where every key is.',
  'The Supreme Court of Pakistan is the highest court of appeal in the country. Its main seat is in Islamabad, and it also hears cases at branch registries in Lahore, Karachi, Peshawar and Quetta. Its decisions are binding on all other courts, and every executive and judicial authority must act in its aid.',
  'Clean water is a basic need of every citizen. Many diseases such as typhoid, cholera and hepatitis spread through dirty water. Boiling water for one minute, keeping tanks covered and washing hands with soap before meals are simple habits that can protect a whole family from illness.',
  'Every application for a government job must be filled in with care. Candidates should write their name exactly as it appears on the CNIC, attach attested copies of their degrees and mention the correct domicile. An incomplete form may be rejected without any notice, so it is wise to check it twice before submitting.',
  'Hospitals run around the clock. Doctors, nurses, technicians and support staff work in shifts so that patients receive care at any hour. A ward attendant who keeps the floor clean, helps patients move safely and reports problems quickly plays an important role in saving lives.',
  'The national flag of Pakistan is dark green with a white stripe at the hoist. A white crescent and a five-pointed star sit in the middle of the green field. The green stands for the Muslim majority, while the white stripe represents the minorities who are equal citizens of the country.',
  'Before an important meeting, the office prepares an agenda and sends it to all members. During the meeting, a secretary notes the main points and decisions. After the meeting, the minutes are typed, approved by the chairman and circulated, so that everyone knows what has to be done and by whom.',
  'Saving electricity is a duty as well as a habit. Switch off lights and fans when you leave a room, use energy saver bulbs and do not keep chargers plugged in all day. Small steps taken by millions of homes and offices can reduce load shedding and lower the national import bill.',
  'Regular exercise keeps the body fit and the mind fresh. A brisk walk of thirty minutes a day improves the heart, controls weight and reduces stress. Students preparing for tests should also sleep well and eat a balanced diet, because a healthy body helps the brain to remember what it learns.',
];

export const UR_PASSAGES: string[] = [
  'پاکستان چودہ اگست انیس سو سینتالیس کو قائم ہوا۔ قائد اعظم محمد علی جناح نے اس ملک کے قیام کے لیے بڑی محنت کی۔ پاکستان کا دارالحکومت اسلام آباد ہے اور اس کی قومی زبان اردو ہے۔',
  'دفتر میں ہر خط کو رجسٹر میں درج کیا جاتا ہے۔ اس کے بعد اسے متعلقہ افسر کو بھیجا جاتا ہے۔ اچھا کلرک ہر فائل کو ترتیب سے رکھتا ہے تاکہ ضرورت کے وقت فوراً مل سکے۔',
  'صاف پانی ہر انسان کی بنیادی ضرورت ہے۔ گندے پانی سے بہت سی بیماریاں پھیلتی ہیں۔ پانی کو ابال کر پینا اور کھانے سے پہلے ہاتھ دھونا صحت کے لیے بہت ضروری ہے۔',
  'تیز ٹائپنگ کے لیے روزانہ مشق ضروری ہے۔ سیدھے بیٹھیں اور کی بورڈ کی بجائے سکرین پر نظر رکھیں۔ پہلے درستگی پر توجہ دیں، رفتار خود بخود بڑھ جائے گی۔',
  'سرکاری ملازمت کے لیے درخواست دیتے وقت تمام معلومات درست لکھیں۔ اپنا نام شناختی کارڈ کے مطابق لکھیں اور تعلیمی اسناد کی نقول ساتھ لگائیں۔ نامکمل درخواست مسترد ہو سکتی ہے۔',
  'وقت کی پابندی کامیابی کی کنجی ہے۔ جو طالب علم روزانہ وقت پر پڑھتا ہے وہ امتحان میں اچھے نمبر حاصل کرتا ہے۔ محنت اور ایمانداری سے ہر مشکل آسان ہو جاتی ہے۔',
];

export const EN_WORDS: string[] = (
  'the of and to in is for on that with as was by at from this be are it an or have not his her they we you he she which one all were their there been has more when will would who what about out if up into time can only other new some could these two may first then do any like my now over such our man me even most made after also did many before must through back years where much your way well down should because each just those people how too little state good very make world still own see men work long here get both between life being under never day same another know while last might us great old year off come since against go came right used take three states himself few house use during without again place around however home small found thought went say part once general high upon school every does got united left number course war until always away something fact though water less public put think almost hand enough far took head yet government system better set told nothing night end why called eyes find going look asked later knew point next program city business give group toward young days let room president side social given present several order national possible rather second face per among form important often things looked early white case become large big need four within felt along children saw best church ever least power development light thing seemed family interest want members mind country area others although turned done open service certain kind problem began different door thus help sense means whole matter perhaps itself times law human line above name example action company hands local show whether five history gave today either act feet across taken past quite anyone having seen death experience body word half really week field am car words already information tell college shall together money period held keep sure free real probably seems behind cannot miss political air question making office brought whose special heard major problems ago became federal moment study available known result street economic boy position reason change south board individual job areas society west close turn love community true court force full seem am policy wife future age wanted voice center woman common necessary son father value enough'
).split(' ');

/** Simple deterministic PRNG so the same seed always gives the same text. */
export function seededRandom(seed: number): () => number {
  let s = (seed >>> 0) || 1;
  return () => {
    s ^= s << 13; s >>>= 0;
    s ^= s >>> 17;
    s ^= s << 5; s >>>= 0;
    return s / 4294967296;
  };
}

/**
 * Build a practice text long enough for the chosen duration
 * (assumes a fast 90 WPM so nobody runs out of text).
 */
export function buildText(lang: TypingLang, mode: TextMode, minutes: number, seed: number): string {
  const rand = seededRandom(seed);
  const neededChars = Math.max(400, Math.ceil(minutes * 90 * 5 * 1.1));
  if (lang === 'en' && mode === 'words') {
    const out: string[] = [];
    let len = 0;
    while (len < neededChars) {
      const w = EN_WORDS[Math.floor(rand() * EN_WORDS.length)];
      out.push(w);
      len += w.length + 1;
    }
    return out.join(' ');
  }
  const pool = lang === 'ur' ? UR_PASSAGES : EN_PASSAGES;
  const order = pool.map((_, i) => i);
  for (let i = order.length - 1; i > 0; i--) {
    const j = Math.floor(rand() * (i + 1));
    [order[i], order[j]] = [order[j], order[i]];
  }
  const parts: string[] = [];
  let len = 0;
  let k = 0;
  while (len < neededChars) {
    const p = pool[order[k % order.length]];
    parts.push(p);
    len += p.length + 1;
    k++;
  }
  return parts.join(' ');
}

// Different Urdu keyboards produce different code points for the same letter
// (Arabic vs Urdu forms). Treat them as equal when scoring.
const EQUIV: Record<string, string> = {
  'ي': 'ی', // ي -> ی
  'ى': 'ی', // ى -> ی
  'ك': 'ک', // ك -> ک
  'ه': 'ہ', // ه -> ہ
  'ھ': 'ھ', // ھ
  'ة': 'ۃ', // ة -> ۃ
  '۔': '.',       // ۔ full stop
  '،': ',',       // ، comma
  '’': "'", '‘': "'", '“': '"', '”': '"',
  ' ': ' ',
};

export function normChar(c: string): string {
  return EQUIV[c] ?? c;
}

export function charsMatch(expected: string, typed: string): boolean {
  return normChar(expected) === normChar(typed);
}

export interface TypingStats {
  typedChars: number;
  correctChars: number;
  errors: number;        // uncorrected wrong characters left in the text
  grossWpm: number;
  netWpm: number;
  accuracy: number;      // % of keystrokes that were right first time
  minutes: number;
}

/**
 * Standard scoring used by typing tests:
 *  gross WPM = (characters typed / 5) / minutes
 *  net WPM   = gross WPM - (uncorrected errors / minutes)
 *  accuracy  = (keystrokes - mistakes) / keystrokes
 */
export function computeStats(target: string, typed: string, elapsedMs: number, keystrokes: number, mistakes: number): TypingStats {
  const n = Math.min(typed.length, target.length);
  let correct = 0;
  for (let i = 0; i < n; i++) if (charsMatch(target[i], typed[i])) correct++;
  const errors = n - correct;
  const minutes = Math.max(elapsedMs, 1) / 60000;
  const gross = n / 5 / minutes;
  const net = Math.max(0, gross - errors / minutes);
  const accuracy = keystrokes > 0 ? Math.max(0, ((keystrokes - mistakes) / keystrokes) * 100) : 100;
  return {
    typedChars: n,
    correctChars: correct,
    errors,
    grossWpm: Math.round(gross),
    netWpm: Math.round(net),
    accuracy: Math.round(accuracy * 10) / 10,
    minutes,
  };
}

/** Split text into words, each keeping its trailing space, with start offsets. */
export function splitWords(text: string): { word: string; start: number }[] {
  const out: { word: string; start: number }[] = [];
  const re = /\S+\s*/g;
  let m: RegExpExecArray | null;
  while ((m = re.exec(text)) !== null) out.push({ word: m[0], start: m.index });
  return out;
}

export function formatClock(ms: number): string {
  const total = Math.max(0, Math.ceil(ms / 1000));
  const m = Math.floor(total / 60);
  const s = total % 60;
  return `${m}:${s.toString().padStart(2, '0')}`;
}
