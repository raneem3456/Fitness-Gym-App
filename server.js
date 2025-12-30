const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
const jwt = require('jsonwebtoken');
const bcrypt = require('bcryptjs');

const app = express();
const PORT = 3000;
const SECRET_KEY = 'gym_app_secret_key_2024';

app.use(cors());
app.use(bodyParser.json());

let users = [
    {
        id: 1,
        email: 'user@gympro.com',
        password: bcrypt.hashSync('password123', 10),
        name: 'Ahmed Mohamed',
        membershipStatus: 'Active',
        membershipEnd: '12/31/2025',
    },
];

let classes = [
    {
        id: 1,
        name: 'CrossFit',
        time: '08:00 AM',
        level: 'Intermediate',
        duration: '60 min',
        icon: 'fitness_center',
        color: 'blue',
    },
    {
        id: 2,
        name: 'Yoga',
        time: '10:00 AM',
        level: 'Beginner',
        duration: '45 min',
        icon: 'self_improvement',
        color: 'purple',
    },
    {
        id: 3,
        name: 'HIIT',
        time: '06:00 PM',
        level: 'Advanced',
        duration: '30 min',
        icon: 'speed',
        color: 'red',
    },
    {
        id: 4,
        name: 'Weight Training',
        time: '08:00 PM',
        level: 'Intermediate',
        duration: '90 min',
        icon: 'sports_gymnastics',
        color: 'orange',
    },
];

let schedule = [
    {
        id: 1,
        day: 'Saturday',
        class: 'CrossFit',
        time: '08:00',
        icon: 'fitness_center',
        color: 'blue',
    },
    {
        id: 2,
        day: 'Sunday',
        class: 'Yoga',
        time: '10:00',
        icon: 'self_improvement',
        color: 'purple',
    },
    {
        id: 3,
        day: 'Monday',
        class: 'HIIT',
        time: '18:00',
        icon: 'speed',
        color: 'red',
    },
    {
        id: 4,
        day: 'Tuesday',
        class: 'Weight Training',
        time: '20:00',
        icon: 'sports_gymnastics',
        color: 'orange',
    },
    {
        id: 5,
        day: 'Wednesday',
        class: 'Cardio',
        time: '07:00',
        icon: 'directions_run',
        color: 'green',
    },
    {
        id: 6,
        day: 'Thursday',
        class: 'Pilates',
        time: '09:00',
        icon: 'accessibility_new',
        color: 'teal',
    },
];

let trainers = [
    {
        id: 1,
        name: 'Ahmed Mohamed',
        specialty: 'Strength & Muscle Building',
        experience: '10 years experience',
        rating: '4.9',
        color: 'blue',
    },
    {
        id: 2,
        name: 'Sara Ali',
        specialty: 'Yoga & Flexibility',
        experience: '7 years experience',
        rating: '4.8',
        color: 'purple',
    },
    {
        id: 3,
        name: 'Mohamed Khaled',
        specialty: 'CrossFit & HIIT',
        experience: '8 years experience',
        rating: '5.0',
        color: 'orange',
    },
    {
        id: 4,
        name: 'Fatima Ahmed',
        specialty: 'Pilates & Functional Training',
        experience: '6 years experience',
        rating: '4.7',
        color: 'teal',
    },
];

let workoutPlans = [
    {
        id: 1,
        name: 'Muscle Building Program',
        duration: '12 weeks',
        level: 'Intermediate',
        exercises: '45 exercises',
        color: 'red',
        icon: 'fitness_center',
    },
    {
        id: 2,
        name: 'Cutting Program',
        duration: '8 weeks',
        level: 'Advanced',
        exercises: '38 exercises',
        color: 'blue',
        icon: 'water_drop',
    },
    {
        id: 3,
        name: 'Full Body Beginner Program',
        duration: '6 weeks',
        level: 'Beginner',
        exercises: '30 exercises',
        color: 'green',
        icon: 'self_improvement',
    },
    {
        id: 4,
        name: 'Strength & Fitness Program',
        duration: '10 weeks',
        level: 'Intermediate',
        exercises: '42 exercises',
        color: 'orange',
        icon: 'sports_gymnastics',
    },
];

let nutritionTips = [
    {
        id: 1,
        title: 'Pre-Workout Meal',
        desc: 'Eat simple carbohydrates + light protein 60-90 minutes before exercise to increase energy and performance.',
        icon: 'restaurant_menu',
        color: 'orange',
        time: '60-90 min before',
    },
    {
        id: 2,
        title: 'Post-Workout Meal',
        desc: 'A meal rich in protein with complex carbohydrates to help with recovery and muscle building.',
        icon: 'local_dining',
        color: 'blue',
        time: 'Within 30-60 min',
    },
    {
        id: 3,
        title: 'Water Intake',
        desc: 'Keep drinking water throughout the day, especially before, during, and after exercise to hydrate your body.',
        icon: 'water_drop',
        color: 'cyan',
        time: 'Throughout the day',
    },
    {
        id: 4,
        title: 'Daily Protein',
        desc: 'Consume 1.6-2.2 grams of protein per kilogram of body weight daily to support muscle building.',
        icon: 'egg',
        color: 'red',
        time: 'Daily',
    },
    {
        id: 5,
        title: 'Complex Carbohydrates',
        desc: 'Choose complex carbohydrates like brown rice and oats for sustained energy.',
        icon: 'eco',
        color: 'green',
        time: 'In every meal',
    },
];

const authenticateToken = (req, res, next) => {
    const authHeader = req.headers['authorization'];
    const token = authHeader && authHeader.split(' ')[1];

    if (!token) {
        return res.status(401).json({ error: 'Access token required' });
    }

    jwt.verify(token, SECRET_KEY, (err, user) => {
        if (err) {
            return res.status(403).json({ error: 'Invalid or expired token' });
        }
        req.user = user;
        next();
    });
};

app.post('/api/auth/register', async (req, res) => {
    const { name, email, password } = req.body;

    if (!name || !email || !password) {
        return res.status(400).json({ error: 'Name, email, and password are required' });
    }

    // Check if user already exists
    const existingUser = users.find(u => u.email === email);
    if (existingUser) {
        return res.status(400).json({ error: 'User with this email already exists' });
    }

    // Validate password length
    if (password.length < 6) {
        return res.status(400).json({ error: 'Password must be at least 6 characters' });
    }

    // Create new user
    const hashedPassword = await bcrypt.hash(password, 10);
    const newUser = {
        id: users.length + 1,
        email,
        password: hashedPassword,
        name,
        membershipStatus: 'Active',
        membershipEnd: new Date(Date.now() + 365 * 24 * 60 * 60 * 1000).toLocaleDateString('en-US'),
    };

    users.push(newUser);

    // Generate token
    const token = jwt.sign(
        { id: newUser.id, email: newUser.email },
        SECRET_KEY,
        { expiresIn: '7d' }
    );

    res.json({
        token,
        user: {
            id: newUser.id,
            name: newUser.name,
            email: newUser.email,
            membershipStatus: newUser.membershipStatus,
            membershipEnd: newUser.membershipEnd,
        },
    });
});

app.post('/api/auth/login', async (req, res) => {
    try {
        const { email, password } = req.body;

        if (!email || !password) {
            return res.status(400).json({ error: 'Email and password are required' });
        }

        const user = users.find((u) => u.email === email);

        if (!user) {
            return res.status(401).json({ error: 'Invalid credentials' });
        }

        const isValidPassword = await bcrypt.compare(password, user.password);

        if (!isValidPassword) {
            return res.status(401).json({ error: 'Invalid credentials' });
        }

        const token = jwt.sign(
            { id: user.id, email: user.email },
            SECRET_KEY,
            { expiresIn: '24h' }
        );

        res.json({
            token,
            user: {
                id: user.id,
                email: user.email,
                name: user.name,
                membershipStatus: user.membershipStatus,
                membershipEnd: user.membershipEnd,
            },
        });
    } catch (error) {
        res.status(500).json({ error: 'Server error' });
    }
});

app.get('/api/user/profile', authenticateToken, (req, res) => {
    const user = users.find((u) => u.id === req.user.id);
    if (!user) {
        return res.status(404).json({ error: 'User not found' });
    }

    res.json({
        id: user.id,
        email: user.email,
        name: user.name,
        membershipStatus: user.membershipStatus,
        membershipEnd: user.membershipEnd,
    });
});

app.get('/api/classes', authenticateToken, (req, res) => {
    res.json(classes);
});

app.get('/api/schedule', authenticateToken, (req, res) => {
    res.json(schedule);
});

app.get('/api/trainers', authenticateToken, (req, res) => {
    res.json(trainers);
});

app.get('/api/workout-plans', authenticateToken, (req, res) => {
    res.json(workoutPlans);
});

app.get('/api/nutrition-tips', authenticateToken, (req, res) => {
    res.json(nutritionTips);
});

app.post('/api/classes/:id/book', authenticateToken, (req, res) => {
    const classId = parseInt(req.params.id);
    const classItem = classes.find((c) => c.id === classId);

    if (!classItem) {
        return res.status(404).json({ error: 'Class not found' });
    }

    res.json({
        message: 'Class booked successfully',
        class: classItem,
    });
});

app.listen(PORT, () => {
    console.log(`Server is running on http://localhost:${PORT}`);
});

