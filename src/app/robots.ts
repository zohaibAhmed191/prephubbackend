import type { MetadataRoute } from 'next';
import { SITE_URL } from '@/lib/site';

export default function robots(): MetadataRoute.Robots {
  // Login-gated / interactive pages have nothing useful to index. Everything
  // else, including for AI search crawlers (GPTBot, ClaudeBot, PerplexityBot,
  // Google-Extended), is open so PrepHub can be cited in AI answers.
  const disallow = ['/profile', '/auth/', '/jobs/*/quiz', '/subjects/*/quiz', '/api/'];
  return {
    rules: [
      { userAgent: '*', allow: '/', disallow },
      {
        userAgent: ['GPTBot', 'OAI-SearchBot', 'ChatGPT-User', 'ClaudeBot', 'Claude-SearchBot', 'PerplexityBot', 'Google-Extended', 'Applebot-Extended', 'Bingbot'],
        allow: '/',
        disallow,
      },
    ],
    sitemap: `${SITE_URL}/sitemap.xml`,
  };
}
