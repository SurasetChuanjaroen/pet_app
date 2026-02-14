// ======================================
// Backend API Example (Node.js + Express)
// ======================================
// 
// นี่คือตัวอย่างโค้ด Backend API ที่สามารถใช้งานร่วมกับ Flutter App
// ใช้ Node.js + Express + MongoDB
//
// ติดตั้ง Dependencies:
// npm install express mongoose cors dotenv
// npm install express-rate-limit helmet morgan

const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
require('dotenv').config();

const app = express();

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// ======================================
// Database Schema (MongoDB)
// ======================================

const placeSchema = new mongoose.Schema({
  name: { type: String, required: true },
  category: { type: String, required: true },
  petTypes: [String],
  location: {
    lat: { type: Number, required: true },
    lng: { type: Number, required: true },
    address: String,
  },
  contact: {
    phone: String,
    facebook: String,
    instagram: String,
    website: String,
  },
  menu: [{
    name: String,
    description: String,
    imageUrl: String,
    price: Number,
  }],
  services: [String],
  photos: [String],
  rating: { type: Number, default: 0 },
  reviews: [{
    userId: String,
    userName: String,
    rating: Number,
    comment: String,
    date: { type: Date, default: Date.now },
    photos: [String],
  }],
  openingHours: mongoose.Schema.Types.Mixed,
  lastUpdated: { type: Date, default: Date.now },
  dataSources: [String],
  isActive: { type: Boolean, default: true },
}, { timestamps: true });

// Calculate average rating before saving
placeSchema.pre('save', function(next) {
  if (this.reviews.length > 0) {
    const sum = this.reviews.reduce((acc, review) => acc + review.rating, 0);
    this.rating = sum / this.reviews.length;
  }
  next();
});

const Place = mongoose.model('Place', placeSchema);

// ======================================
// API Routes
// ======================================

// GET /api/places - ดึงรายการสถานที่ทั้งหมด
app.get('/api/places', async (req, res) => {
  try {
    const { 
      category, 
      petType, 
      minRating, 
      limit = 20, 
      page = 1 
    } = req.query;

    let query = { isActive: true };

    // Filter by category
    if (category) {
      query.category = category;
    }

    // Filter by pet type
    if (petType) {
      query.petTypes = petType;
    }

    // Filter by rating
    if (minRating) {
      query.rating = { $gte: parseFloat(minRating) };
    }

    const skip = (page - 1) * limit;

    const places = await Place.find(query)
      .sort({ rating: -1, createdAt: -1 })
      .limit(parseInt(limit))
      .skip(skip);

    const total = await Place.countDocuments(query);

    res.json({
      success: true,
      data: places,
      pagination: {
        page: parseInt(page),
        limit: parseInt(limit),
        total,
        pages: Math.ceil(total / limit),
      },
    });
  } catch (error) {
    res.status(500).json({ 
      success: false, 
      error: error.message 
    });
  }
});

// GET /api/places/nearby - ค้นหาสถานที่ใกล้เคียง
app.get('/api/places/nearby', async (req, res) => {
  try {
    const { lat, lng, radius = 5000 } = req.query;

    if (!lat || !lng) {
      return res.status(400).json({ 
        success: false, 
        error: 'lat and lng are required' 
      });
    }

    // Convert radius from meters to radians (for MongoDB)
    const radiusInRadians = parseFloat(radius) / 6371000;

    const places = await Place.find({
      isActive: true,
      'location.lat': {
        $gte: parseFloat(lat) - radiusInRadians,
        $lte: parseFloat(lat) + radiusInRadians,
      },
      'location.lng': {
        $gte: parseFloat(lng) - radiusInRadians,
        $lte: parseFloat(lng) + radiusInRadians,
      },
    });

    // Calculate actual distance and sort
    const placesWithDistance = places.map(place => {
      const distance = calculateDistance(
        parseFloat(lat),
        parseFloat(lng),
        place.location.lat,
        place.location.lng
      );
      return {
        ...place.toObject(),
        distance,
      };
    }).filter(p => p.distance <= parseFloat(radius));

    placesWithDistance.sort((a, b) => a.distance - b.distance);

    res.json({
      success: true,
      data: placesWithDistance,
    });
  } catch (error) {
    res.status(500).json({ 
      success: false, 
      error: error.message 
    });
  }
});

// GET /api/places/:id - ดึงรายละเอียดสถานที่
app.get('/api/places/:id', async (req, res) => {
  try {
    const place = await Place.findById(req.params.id);

    if (!place) {
      return res.status(404).json({ 
        success: false, 
        error: 'Place not found' 
      });
    }

    res.json({
      success: true,
      data: place,
    });
  } catch (error) {
    res.status(500).json({ 
      success: false, 
      error: error.message 
    });
  }
});

// POST /api/places - สร้างสถานที่ใหม่ (Admin only)
app.post('/api/places', async (req, res) => {
  try {
    const place = new Place(req.body);
    await place.save();

    res.status(201).json({
      success: true,
      data: place,
    });
  } catch (error) {
    res.status(400).json({ 
      success: false, 
      error: error.message 
    });
  }
});

// POST /api/places/:id/reviews - เพิ่มรีวิว
app.post('/api/places/:id/reviews', async (req, res) => {
  try {
    const place = await Place.findById(req.params.id);

    if (!place) {
      return res.status(404).json({ 
        success: false, 
        error: 'Place not found' 
      });
    }

    const review = {
      userId: req.body.userId,
      userName: req.body.userName,
      rating: req.body.rating,
      comment: req.body.comment,
      date: new Date(),
      photos: req.body.photos || [],
    };

    place.reviews.push(review);
    await place.save();

    res.status(201).json({
      success: true,
      data: review,
    });
  } catch (error) {
    res.status(400).json({ 
      success: false, 
      error: error.message 
    });
  }
});

// GET /api/search - ค้นหาสถานที่
app.get('/api/search', async (req, res) => {
  try {
    const { q } = req.query;

    if (!q) {
      return res.status(400).json({ 
        success: false, 
        error: 'Search query is required' 
      });
    }

    const places = await Place.find({
      isActive: true,
      $or: [
        { name: { $regex: q, $options: 'i' } },
        { category: { $regex: q, $options: 'i' } },
        { 'location.address': { $regex: q, $options: 'i' } },
        { services: { $regex: q, $options: 'i' } },
      ],
    }).limit(20);

    res.json({
      success: true,
      data: places,
    });
  } catch (error) {
    res.status(500).json({ 
      success: false, 
      error: error.message 
    });
  }
});

// ======================================
// Helper Functions
// ======================================

function calculateDistance(lat1, lng1, lat2, lng2) {
  const R = 6371000; // Earth radius in meters
  const dLat = toRad(lat2 - lat1);
  const dLng = toRad(lng2 - lng1);
  const a = 
    Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos(toRad(lat1)) * Math.cos(toRad(lat2)) *
    Math.sin(dLng / 2) * Math.sin(dLng / 2);
  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
  return R * c;
}

function toRad(degrees) {
  return degrees * (Math.PI / 180);
}

// ======================================
// Database Connection & Server Start
// ======================================

const PORT = process.env.PORT || 3000;
const MONGODB_URI = process.env.MONGODB_URI || 'mongodb://localhost:27017/petfriendly';

mongoose.connect(MONGODB_URI, {
  useNewUrlParser: true,
  useUnifiedTopology: true,
})
.then(() => {
  console.log('Connected to MongoDB');
  app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
  });
})
.catch(err => {
  console.error('MongoDB connection error:', err);
});

// ======================================
// Environment Variables (.env file)
// ======================================
/*
PORT=3000
MONGODB_URI=mongodb://localhost:27017/petfriendly
JWT_SECRET=your_jwt_secret_here
GOOGLE_MAPS_API_KEY=your_google_maps_api_key
*/

// ======================================
// Deploy to Production
// ======================================
/*
1. Heroku:
   - heroku create
   - git push heroku main
   - heroku config:set MONGODB_URI=...

2. Railway:
   - railway login
   - railway init
   - railway up

3. Vercel (Serverless):
   - vercel --prod

4. AWS EC2:
   - Setup Ubuntu server
   - Install Node.js & MongoDB
   - Use PM2 for process management
   - Setup Nginx as reverse proxy
*/
