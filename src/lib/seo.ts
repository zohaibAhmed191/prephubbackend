import type { Metadata } from 'next';
import { SITE_NAME, SITE_URL, absoluteUrl } from '@/lib/site';

/** Consistent title / description / canonical / Open Graph for a page. */
export function pageMeta({
  title,
  description,
  path,
  noindex = false,
  absoluteTitle = false,
}: {
  title: string;
  description: string;
  path: string;
  noindex?: boolean;
  absoluteTitle?: boolean;
}): Metadata {
  const url = absoluteUrl(path);
  const fullTitle = absoluteTitle ? title : `${title} | ${SITE_NAME}`;
  return {
    title: absoluteTitle ? { absolute: title } : title,
    description,
    alternates: { canonical: url },
    openGraph: { title: fullTitle, description, url, siteName: SITE_NAME, type: 'website', locale: 'en_PK' },
    twitter: { card: 'summary_large_image', title: fullTitle, description },
    ...(noindex ? { robots: { index: false, follow: true } } : {}),
  };
}

export const breadcrumbLd = (items: { name: string; path: string }[]) => ({
  '@context': 'https://schema.org',
  '@type': 'BreadcrumbList',
  itemListElement: items.map((item, i) => ({
    '@type': 'ListItem',
    position: i + 1,
    name: item.name,
    item: absoluteUrl(item.path),
  })),
});

export const faqLd = (faqs: { q: string; a: string }[]) => ({
  '@context': 'https://schema.org',
  '@type': 'FAQPage',
  mainEntity: faqs.map(f => ({
    '@type': 'Question',
    name: f.q,
    acceptedAnswer: { '@type': 'Answer', text: f.a },
  })),
});

export const organizationLd = {
  '@context': 'https://schema.org',
  '@type': 'Organization',
  '@id': `${SITE_URL}/#organization`,
  name: SITE_NAME,
  alternateName: ['PrepHub', 'PrepHub Pakistan', 'prephubpk.com'],
  url: `${SITE_URL}/`,
  logo: absoluteUrl('/icon.png'),
  description:
    'PrepHub PK is a free Pakistani platform for government job alerts and exam preparation: FPSC, PPSC, SPSC, KPPSC, BPSC, NTS, CSS and NPF jobs, subject-wise MCQs with answers, and timed mock tests.',
  areaServed: { '@type': 'Country', name: 'Pakistan' },
  knowsAbout: [
    'FPSC jobs', 'PPSC jobs', 'SPSC jobs', 'CSS exam', 'NTS test preparation',
    'Government jobs in Pakistan', 'MCQs for competitive exams', 'Mock tests',
  ],
  contactPoint: { '@type': 'ContactPoint', contactType: 'customer support', url: absoluteUrl('/contact') },
};

export const websiteLd = {
  '@context': 'https://schema.org',
  '@type': 'WebSite',
  '@id': `${SITE_URL}/#website`,
  name: SITE_NAME,
  url: `${SITE_URL}/`,
  inLanguage: 'en-PK',
  publisher: { '@id': `${SITE_URL}/#organization` },
  potentialAction: {
    '@type': 'SearchAction',
    target: { '@type': 'EntryPoint', urlTemplate: `${SITE_URL}/jobs?q={search_term_string}` },
    'query-input': 'required name=search_term_string',
  },
};
