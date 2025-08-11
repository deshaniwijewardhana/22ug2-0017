const express = require('express');
const redis = require('redis');
const app = express();
const client = redis.createClient({ host: 'redis', port: 6379 });

app.set('view engine', 'ejs');
app.use(express.urlencoded({ extended: true }));

app.get('/', (req, res) => {
  client.get('visits', (err, visits) => {
    res.render('index', { visits: visits || 0 });
  });
});

app.post('/visit', (req, res) => {
  client.incr('visits');
  res.redirect('/');
});

app.listen(3000, () => console.log("Server running on port 3000"));
