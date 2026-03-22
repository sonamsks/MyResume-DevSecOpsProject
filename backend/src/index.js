const express = require('express');
const { Pool } = require('pg');
const cors = require('cors');

const app = express();
const port = 3000;

// Middleware
app.use(cors());
app.use(express.json());

// PostgreSQL connection
const pool = new Pool({
  user: process.env.DB_USER || 'sonam',  // or your username
  host: process.env.DB_HOST || 'localhost',
  database: process.env.DB_NAME || 'myresume',
  port: process.env.DB_PORT || 5432,
});

// Routes
app.get('/api/resume', async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM resume LIMIT 1');
    if (result.rows.length > 0) {
      res.json(result.rows[0]);
    } else {
      // Default resume data
      res.json({
        name: 'John Doe',
        title: 'Full Stack Developer',
        about: 'Passionate developer with experience in React, Node.js, and PostgreSQL.',
        experience: [
          {
            position: 'Software Engineer',
            company: 'Tech Corp',
            duration: '2020 - Present',
            description: 'Developed web applications using modern technologies.'
          }
        ],
        skills: ['JavaScript', 'React', 'Node.js', 'PostgreSQL']
      });
    }
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
});

app.listen(port, () => {
  console.log(`Server running on port ${port}`);
});