const express = require('express');
const app = express();
const mysql = require('mysql2');
const port = 3000;

app.use(express.json());

const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',
  password: 'vvv@edouard',
  database: 'db_money_lending'
});

if (db) {
  console.log('Connected to the database');
} else {
  console.error('Error connecting to the database');
}

app.get('/', (req, res) => {
  const sql = 'SELECT * FROM firm';
  db.query(sql, (err, results) => {
    if (err) {
      console.error('Error executing query:', err);
      res.status(500).send('Error executing query');
    } else {
      res.json(results);
    }
  });
});

app.post('/add-firm', (req, res) => {
  const { firmName, contactName, phone, email, status } = req.body;
  const sql = 'INSERT INTO firm (firmName, contactName, phone, email, status) VALUES (?, ?, ?, ?, ?)';
  db.query(sql, [firmName, contactName, phone, email, status], (err, results) => {
    if (err) {
      console.error('Error executing query:', err);
      res.status(500).send('Error executing query');
    } else {
      res.json({ message: 'Firm added successfully', firmId: results.insertId });
    }
  });
}); 

app.put('/update-firm/:id', (req, res) => {
    const firmId = req.params.id;
  const { firmName, contactName, phone, email, status } = req.body;
  const sql = 'UPDATE firm SET firmName = ?, contactName = ?, phone = ?, email = ?, status = ? WHERE id = ?';
  db.query(sql, [firmName, contactName, phone, email, status, firmId], (err, results) => {
    if (err) {
      console.error('Error executing query:', err);
      res.status(500).send('Error executing query');
    } else {
      res.json({ message: 'Firm updated successfully' });
    }
  });
});

app.delete('/delete-firm/:id', (req, res) => {
    const firmId = req.params.id;
  const sql = 'DELETE FROM firm WHERE id = ?';
  db.query(sql, [firmId], (err, results) => {
    if (err) {
      console.error('Error executing query:', err);
      res.status(500).send('Error executing query');
    } else {
      res.json({ message: 'Firm deleted successfully' });
    }
  });
});


app.listen(port, () => {
  console.log(`Server is running on http://localhost:${port}`);
});