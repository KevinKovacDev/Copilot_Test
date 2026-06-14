const express = require('express')
const app = express()

app.get('/', (req, res) => {
  res.json({ result: 10 + 5 })
})

app.listen(3000, () => console.log('läuft auf 3000'))