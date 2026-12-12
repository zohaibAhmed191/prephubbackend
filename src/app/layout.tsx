import type { Metadata, Viewport } from "next";
import Script from "next/script";
import "./globals.css";
import { AuthProvider } from "@/lib/auth-context";
import { Toaster } from "react-hot-toast";
import MotionReveal from "@/components/MotionReveal";
import JsonLd from "@/components/JsonLd";
import PwaInstall from "@/components/PwaInstall";
import { SITE_NAME, SITE_URL } from "@/lib/site";
import { organizationLd, websiteLd } from "@/lib/seo";

const siteTitle = "PrepHub PK: Govt Jobs in Pakistan, MCQs & Mock Tests";
const siteDescription = "Latest FPSC, PPSC, SPSC, KPPSC, NTS and CSS government jobs in Pakistan, with free subject-wise MCQs with answers and timed mock tests for every job.";
// Google Tag Manager container ID (e.g. GTM-XXXXXXX). Set GTM_ID in Vercel's
// environment variables. If it's not set, GTM is simply not loaded.
const GTM_ID = process.env.GTM_ID?.trim();
// Google AdSense publisher ID (e.g. ca-pub-1234567890123456). Set ADSENSE_CLIENT
// in Vercel when you apply: it adds the AdSense code + account meta tag to every
// page and fills /ads.txt. If it's not set, nothing AdSense-related is loaded.
const ADSENSE_CLIENT = process.env.ADSENSE_CLIENT?.trim();

// Note: no canonical here on purpose. A canonical in the root layout would be
// inherited by every page that doesn't set its own and point them all at the
// homepage. Each page sets its own canonical via pageMeta() in lib/seo.ts.
export const metadata: Metadata = {
  metadataBase: new URL(SITE_URL),
  title: { default: siteTitle, template: `%s | ${SITE_NAME}` },
  description: siteDescription,
  applicationName: SITE_NAME,
  robots: {
    index: true,
    follow: true,
    googleBot: { index: true, follow: true, "max-image-preview": "large", "max-snippet": -1, "max-video-preview": -1 },
  },
  // Paste the code from Google Search Console / Bing Webmaster Tools into
  // these Vercel env vars to verify ownership (no redeploy of code needed).
  verification: {
    ...(process.env.GOOGLE_SITE_VERIFICATION ? { google: process.env.GOOGLE_SITE_VERIFICATION } : {}),
    other: {
      ...(process.env.BING_SITE_VERIFICATION ? { "msvalidate.01": process.env.BING_SITE_VERIFICATION } : {}),
    },
  },
  other: {
    ...(ADSENSE_CLIENT ? { "google-adsense-account": ADSENSE_CLIENT } : {}),
  },
  openGraph: {
    title: siteTitle,
    description: siteDescription,
    siteName: SITE_NAME,
    type: "website",
    locale: "en_PK",
  },
  twitter: {
    card: "summary_large_image",
    title: siteTitle,
    description: siteDescription,
  },
  category: "education",
  // Installed app (PWA): iPhone home-screen title and status bar style.
  appleWebApp: { capable: true, title: "PrepHub PK", statusBarStyle: "default" },
  formatDetection: { telephone: false },
};

export const viewport: Viewport = {
  width: "device-width",
  initialScale: 1,
  themeColor: "#1B4FD8",
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en-PK" suppressHydrationWarning data-scroll-behavior="smooth">
      <head>
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossOrigin="anonymous" />
        <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700;800&family=DM+Sans:ital,wght@0,300;0,400;0,500;0,600;1,400&display=swap" rel="stylesheet" />
        <Script src="https://accounts.google.com/gsi/client" strategy="afterInteractive" />
        {GTM_ID && (
          <Script id="gtm" strategy="afterInteractive">
            {`(function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({'gtm.start':new Date().getTime(),event:'gtm.js'});var f=d.getElementsByTagName(s)[0],j=d.createElement(s),dl=l!='dataLayer'?'&l='+l:'';j.async=true;j.src='https://www.googletagmanager.com/gtm.js?id='+i+dl;f.parentNode.insertBefore(j,f);})(window,document,'script','dataLayer','${GTM_ID}');`}
          </Script>
        )}
        {ADSENSE_CLIENT && (
          // Plain <script> (not next/script): AdSense rejects the data-nscript attribute.
          <script
            async
            src={`https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=${ADSENSE_CLIENT}`}
            crossOrigin="anonymous"
          />
        )}
      </head>
      <body suppressHydrationWarning>
        {GTM_ID && (
          <noscript>
            <iframe
              src={`https://www.googletagmanager.com/ns.html?id=${GTM_ID}`}
              height="0"
              width="0"
              style={{ display: 'none', visibility: 'hidden' }}
            />
          </noscript>
        )}
        <JsonLd data={[organizationLd, websiteLd]} />
        <AuthProvider googleClientId={process.env.GOOGLE_CLIENT_ID || ''}>
          {children}
          <MotionReveal />
          <PwaInstall />
          <Toaster position="top-center" toastOptions={{ duration: 4000 }} />
        </AuthProvider>
      </body>
    </html>
  );
}