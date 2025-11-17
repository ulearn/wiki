import { Footer, Layout, Navbar } from 'nextra-theme-docs'
import { Banner, Head } from 'nextra/components'
import { getPageMap } from 'nextra/page-map'
import 'nextra-theme-docs/style.css'

export const metadata = {
  title: 'ULearn Wiki',
  description: 'ULearn School Documentation'
}

export default async function RootLayout({ children }: { children: React.ReactNode }) {
  const pageMap = await getPageMap()

  return (
    <html lang="en" dir="ltr" suppressHydrationWarning>
      <Head />
      <body>
        <Layout
          banner={<Banner storageKey="ulearn-banner">ULearn Wiki</Banner>}
          navbar={<Navbar logo={<strong>ULearn Wiki</strong>} />}
          footer={<Footer>© 2025 ULearn School</Footer>}
          pageMap={pageMap}
          docsRepositoryBase="https://github.com/ulearn/wiki"
          sidebar={{
            defaultMenuCollapseLevel: 1,
            toggleButton: true
          }}
        >
          {children}
        </Layout>
      </body>
    </html>
  )
}
