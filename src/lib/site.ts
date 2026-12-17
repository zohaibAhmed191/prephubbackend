// Single source of truth for the public site address used in canonical
// URLs, the sitemap, robots.txt, Open Graph tags and JSON-LD.
//
// The live site serves from https://www.prephubpk.com (the bare domain
// redirects there), so canonicals MUST use the www host. Pointing canonicals
// at a URL that redirects sends Google mixed signals and wastes crawl budget.
// If SITE_URL is set to the bare domain in Vercel we still normalise to www.

function normaliseSiteUrl(raw: string | undefined): string {
  let url = (raw || 'https://www.prephubpk.com').trim().replace(/\/+$/, '');
  if (/^https?:\/\/prephubpk\.com$/i.test(url)) url = 'https://www.prephubpk.com';
  return url.replace(/^http:\/\//i, 'https://');
}

export const SITE_URL = normaliseSiteUrl(process.env.SITE_URL);
export const SITE_NAME = 'PrepHub PK';
export const CURRENT_YEAR = new Date().getFullYear();

export const absoluteUrl = (path = '/') => `${SITE_URL}${path.startsWith('/') ? path : `/${path}`}`;

/** URL-safe slug for subject pages: "Wildlife & Forestry" -> "wildlife-forestry". */
export function slugify(text: string): string {
  return text
    .toLowerCase()
    .replace(/&/g, ' and ')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
}

/** Commission landing pages (/jobs/fpsc etc.). Full names help rankings and AI answers. */
export const COMMISSIONS: Record<string, { code: string; name: string; region: string; site?: string; label?: string }> = {
  fpsc: { code: 'FPSC', name: 'Federal Public Service Commission', region: 'Federal (all Pakistan)', site: 'https://www.fpsc.gov.pk' },
  ppsc: { code: 'PPSC', name: 'Punjab Public Service Commission', region: 'Punjab', site: 'https://www.ppsc.gop.pk' },
  spsc: { code: 'SPSC', name: 'Sindh Public Service Commission', region: 'Sindh', site: 'https://www.spsc.gov.pk' },
  kppsc: { code: 'KPPSC', name: 'Khyber Pakhtunkhwa Public Service Commission', region: 'Khyber Pakhtunkhwa', site: 'https://www.kppsc.gov.pk' },
  bpsc: { code: 'BPSC', name: 'Balochistan Public Service Commission', region: 'Balochistan', site: 'https://www.bpsc.gob.pk' },
  ecp: { code: 'ECP', name: 'Election Commission of Pakistan', region: 'All provinces', site: 'https://jobs.ecp.gov.pk' },
  nts: { code: 'NTS', name: 'National Testing Service', region: 'All Pakistan' },
  css: { code: 'CSS', name: 'Central Superior Services (CSS) Exam', region: 'Federal (all Pakistan)', site: 'https://www.fpsc.gov.pk' },
  pims: { code: 'PIMS', name: 'Pakistan Institute of Medical Sciences (PIMS) Islamabad', region: 'Islamabad (Federal)', site: 'https://www.pims.gov.pk' },
  scp: { code: 'SCP', name: 'Supreme Court of Pakistan', region: 'Islamabad, Lahore, Karachi & all provinces', site: 'https://www.supremecourt.gov.pk' },
  fbr: { code: 'FBR', name: 'Federal Board of Revenue (FBR)', region: 'All Pakistan (regional quotas)', site: 'https://www.fbr.gov.pk' },
  npf: { code: 'NPF', name: 'NPF Testing and Assessment Services', region: 'All Pakistan' },
  sindh: { code: 'SINDH', label: 'Sindh Govt', name: 'Sindh Government Departments', region: 'Sindh (district-wise)', site: 'https://www.sindh.gov.pk' },
};
