import nextra from 'nextra'
import path from 'path'
import { fileURLToPath } from 'url'

const __filename = fileURLToPath(import.meta.url)
const __dirname = path.dirname(__filename)

const withNextra = nextra({
  defaultShowCopyCode: true
})

export default withNextra({
  basePath: '/wiki',
  images: {
    unoptimized: true
  },
  turbopack: {
    root: __dirname
  }
})
