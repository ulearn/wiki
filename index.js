const { createServer } = require('http')
const { parse } = require('url')
const next = require('next')
const { setupLogger } = require('./logger')

// Setup logging
setupLogger()

const dev = process.env.NODE_ENV !== 'production'
const hostname = 'localhost'
const port = process.env.PORT || 3000

// Run Next.js from the current directory
const app = next({ dev })
const handle = app.getRequestHandler()

app.prepare().then(() => {
  createServer(async (req, res) => {
    try {
      const parsedUrl = parse(req.url, true)
      await handle(req, res, parsedUrl)
    } catch (err) {
      console.error('Error occurred handling', req.url)
      console.error('Error stack:', err.stack || err)
      console.error('Error details:', JSON.stringify(err, Object.getOwnPropertyNames(err)))
      res.statusCode = 500
      res.end('internal server error')
    }
  })
    .once('error', (err) => {
      console.error('Server error:', err)
      console.error('Error stack:', err.stack || err)
      process.exit(1)
    })
    .listen(port, () => {
      console.log(`> Ready on http://${hostname}:${port}`)
    })
}).catch(err => {
  console.error('Failed to prepare Next.js app')
  console.error('Error:', err)
  console.error('Error stack:', err.stack || err)
  console.error('Error details:', JSON.stringify(err, Object.getOwnPropertyNames(err)))
  process.exit(1)
})
