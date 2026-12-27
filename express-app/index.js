const express = require('express')
const app = express()

app.get('/', (_req, res) => {
  res.type('text').send('DevOps with Docker: Express deployment is running.\n')
})

const port = Number(process.env.PORT || 8080)
app.listen(port, '0.0.0.0', () => console.log(`Server listening on port ${port}`))
