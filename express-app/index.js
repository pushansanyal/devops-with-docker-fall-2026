const express = require('express')
const app = express()

app.get('/', (_req, res) => {
  res.type('text').send('DevOps with Docker: Express deployment is running (release 2).\n')
})

app.get('/health', (_req, res) => {
  res.set('Cache-Control', 'no-store').json({
    status: 'ok',
    revision: process.env.RENDER_GIT_COMMIT || 'local'
  })
})

const port = Number(process.env.PORT || 8080)
app.listen(port, '0.0.0.0', () => console.log(`Server listening on port ${port}`))


