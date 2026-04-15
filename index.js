const express = require('express');
const cors = require('cors');

const app = express();
const port = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());

// Content-Type application/json is the default for res.json() in Express.
// All endpoints return 200 OK by default.

app.get('/', (req, res) => {
    res.json({ message: 'API is running' });
});

app.get('/health', (req, res) => {
    res.json({ message: 'healthy' });
});

app.get('/me', (req, res) => {
    res.json({
        name: 'Zamijude Ekundayo',
        email: 'proyo2k@gmail.com',
        github: 'https://github.com/Rexien'
    });
});

app.listen(port, () => {
    console.log(`Server is running on port ${port}`);
});
