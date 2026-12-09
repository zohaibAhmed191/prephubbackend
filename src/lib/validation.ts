// Quick client-side checks for instant feedback. The backend re-validates
// everything authoritatively (full disposable-domain list + normalization),
// so this only needs to catch the common/obvious cases.

export function isValidPakistaniPhone(raw: string): boolean {
  return normalizePakistaniPhone(raw) !== null;
}

/** Normalizes to "03XXXXXXXXX" (11 digits), accepting +92/0092/92/0 prefixes. */
export function normalizePakistaniPhone(raw: string): string | null {
  if (!raw) return null;
  let digits = raw.replace(/\D/g, '');
  digits = digits.replace(/^(0092|92)/, '0');
  return /^03\d{9}$/.test(digits) ? digits : null;
}

// Common disposable/temp-mail providers. Not exhaustive, the backend list
// is the real gatekeeper. This just avoids an extra round trip for the
// obvious ones (Mailinator, YOPmail, 10 Minute Mail, etc.).
const COMMON_DISPOSABLE_DOMAINS = new Set([
  '10minutemail.com', '10minutemail.net', '1secmail.com', '1secmail.net', '1secmail.org',
  '20minutemail.com', '33mail.com', 'anonaddy.com', 'armyspy.com', 'burnermail.io',
  'chitthi.in', 'crazymailing.com', 'cuvox.de', 'dayrep.com', 'discard.email',
  'dispostable.com', 'dropmail.me', 'einrot.com', 'emailfake.com', 'emailnax.com',
  'emailondeck.com', 'emailtemporanea.com', 'emltmp.com', 'fakeinbox.com', 'fakemail.net',
  'fakemailgenerator.com', 'fexbox.org', 'fexpost.com', 'fleckens.hu', 'getairmail.com',
  'getnada.com', 'grr.la', 'guerrillamail.biz', 'guerrillamail.com', 'guerrillamail.de',
  'guerrillamail.info', 'guerrillamail.org', 'guerrillamailblock.com', 'gustr.com', 'inboxbear.com',
  'inboxkitten.com', 'incognitomail.org', 'jetable.org', 'jourrapide.com', 'kurzepost.de',
  'mail-temp.com', 'mailcatch.com', 'maildrop.cc', 'mailexpire.com', 'mailforspam.com',
  'mailinator.com', 'mailinator.net', 'mailinator.org', 'mailinator2.com', 'mailmetrash.com',
  'mailmoat.com', 'mailnesia.com', 'mailnull.com', 'mailpoof.com', 'mailsac.com',
  'mailtemp.info', 'mailto.plus', 'mailzilla.com', 'mintemail.com', 'minutemail.io',
  'moakt.com', 'mohmal.com', 'mohmal.in', 'mvrht.com', 'mytemp.email',
  'nada.email', 'nospamfor.us', 'objectmail.com', 'owlymail.com', 'pokemail.net',
  'proxymail.eu', 'rcpt.at', 'rhyta.com', 'rover.info', 'sharklasers.com',
  'sogetthis.com', 'spam4.me', 'spambog.com', 'spambox.info', 'spambox.us',
  'spamcero.com', 'spamex.com', 'spamfree24.org', 'spamgourmet.com', 'superrito.com',
  'teleworm.us', 'temp-mail.com', 'temp-mail.io', 'temp-mail.org', 'tempail.com',
  'tempemail.net', 'tempinbox.com', 'tempmail.co', 'tempmail.com', 'tempmail.eu',
  'tempmail.net', 'tempmail.plus', 'tempmailaddress.com', 'tempmailo.com', 'tempr.email',
  'throwam.com', 'throwawaymail.com', 'tmail.ws', 'tmails.net', 'tmpmail.net',
  'tmpmail.org', 'trashmail.com', 'trashmail.de', 'trashmail.io', 'trashmail.net',
  'wegwerfmail.de', 'wegwerfmail.net', 'yopmail.com', 'yopmail.fr', 'yopmail.net',
  'yopmail.org',
]);

export function isLikelyDisposableEmail(email: string): boolean {
  const domain = email.split('@')[1]?.toLowerCase().trim();
  if (!domain) return false;
  // Also catch subdomains such as anything.mailinator.com
  const parts = domain.split('.');
  for (let i = 0; i < parts.length - 1; i++) {
    if (COMMON_DISPOSABLE_DOMAINS.has(parts.slice(i).join('.'))) return true;
  }
  return false;
}

/** Practical email format check (stricter than the browser's built-in one). */
export function isValidEmailFormat(email: string): boolean {
  const e = email.trim();
  if (e.length > 254) return false;
  return /^[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}$/.test(e) && !e.includes('..');
}

// Common typos of big providers -> correct domain (mirrors the backend list).
const DOMAIN_TYPOS: Record<string, string> = {
  'gmial.com': 'gmail.com', 'gamil.com': 'gmail.com', 'gmai.com': 'gmail.com', 'gmal.com': 'gmail.com',
  'gmali.com': 'gmail.com', 'gmaill.com': 'gmail.com', 'gnail.com': 'gmail.com', 'gmail.co': 'gmail.com',
  'gmail.con': 'gmail.com', 'gmail.cm': 'gmail.com', 'gmail.om': 'gmail.com', 'gmail.comm': 'gmail.com',
  'gmail.cmo': 'gmail.com', 'gmail.pk': 'gmail.com', 'gmail.com.pk': 'gmail.com',
  'yaho.com': 'yahoo.com', 'yahooo.com': 'yahoo.com', 'yahoo.co': 'yahoo.com', 'yahoo.con': 'yahoo.com',
  'yhoo.com': 'yahoo.com', 'yahho.com': 'yahoo.com', 'yahoo.cm': 'yahoo.com',
  'hotmial.com': 'hotmail.com', 'hotmai.com': 'hotmail.com', 'hotmal.com': 'hotmail.com', 'hotmail.co': 'hotmail.com',
  'hotmail.con': 'hotmail.com', 'hotmil.com': 'hotmail.com', 'homail.com': 'hotmail.com',
  'outlok.com': 'outlook.com', 'outllook.com': 'outlook.com', 'outlook.co': 'outlook.com', 'outlook.con': 'outlook.com',
  'iclod.com': 'icloud.com', 'icloud.co': 'icloud.com', 'icoud.com': 'icloud.com',
};

/** Suggested corrected email for a mistyped provider (e.g. ali@gmial.com -> ali@gmail.com), or null. */
export function emailTypoSuggestion(email: string): string | null {
  const at = email.lastIndexOf('@');
  if (at < 1) return null;
  const domain = email.slice(at + 1).toLowerCase().trim();
  const fix = DOMAIN_TYPOS[domain];
  return fix ? `${email.slice(0, at)}@${fix}` : null;
}

/** Returns an error message for a first/last name, or null if it looks real. */
export function nameError(value: string, label: string): string | null {
  const v = value.trim();
  if (v.length < 2) return `Please enter your ${label}.`;
  if (v.length > 50) return `Your ${label} is too long.`;
  if (!/^\p{L}[\p{L}\p{M} .'-]*$/u.test(v)) return `Your ${label} can only contain letters, spaces, dots and hyphens.`;
  if (/(.)\1{3,}/u.test(v)) return `Please enter your real ${label}.`;
  return null;
}
