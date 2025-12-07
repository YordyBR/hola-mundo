const express = require('express');
const app = express();

app.get('/', (req, res) => {
  res.send('<h1>Hola Mundo desde mi práctica DevOps</h1>');
});

const port = process.env.PORT || 3000;
if (require.main === module) {
app.listen(port, '0.0.0.0', () => {
  console.log(`Servidor escuchando en puerto ${port}`);
});
}

module.exports = app;
