import type { MetadataRoute } from 'next';

// Web app manifest: lets users "Install" PrepHub PK on their phone or
// computer so it opens full-screen from the home screen like a real app.
export default function manifest(): MetadataRoute.Manifest {
  return {
    id: '/',
    name: 'PrepHub PK: Govt Jobs, MCQs & Mock Tests',
    short_name: 'PrepHub PK',
    description:
      'Latest PPSC, FPSC, SPSC, KPPSC and NTS jobs with job-wise MCQs, mock tests and prep material.',
    start_url: '/?source=pwa',
    scope: '/',
    display: 'standalone',
    display_override: ['standalone', 'minimal-ui'],
    orientation: 'portrait',
    background_color: '#FFFFFF',
    theme_color: '#1B4FD8',
    lang: 'en-PK',
    dir: 'ltr',
    categories: ['education'],
    icons: [
      { src: '/icons/icon-192.png', sizes: '192x192', type: 'image/png', purpose: 'any' },
      { src: '/icons/icon-512.png', sizes: '512x512', type: 'image/png', purpose: 'any' },
      { src: '/icons/icon-maskable-192.png', sizes: '192x192', type: 'image/png', purpose: 'maskable' },
      { src: '/icons/icon-maskable-512.png', sizes: '512x512', type: 'image/png', purpose: 'maskable' },
    ],
    shortcuts: [
      { name: 'Latest Jobs', short_name: 'Jobs', url: '/jobs?source=pwa', icons: [{ src: '/icons/icon-192.png', sizes: '192x192' }] },
      { name: 'Mock Test', short_name: 'Mock Test', url: '/mock-test?source=pwa', icons: [{ src: '/icons/icon-192.png', sizes: '192x192' }] },
      { name: 'Subject MCQs', short_name: 'MCQs', url: '/mcqs?source=pwa', icons: [{ src: '/icons/icon-192.png', sizes: '192x192' }] },
      { name: 'My Results', short_name: 'Results', url: '/profile?source=pwa', icons: [{ src: '/icons/icon-192.png', sizes: '192x192' }] },
    ],
  };
}
