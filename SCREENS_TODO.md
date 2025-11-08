# Buddy Care App - Screen Structure

## ✅ COMPLETED - Onboarding Flow
1. Splash Screen - "Buddy Care" logo
2. Onboarding Screens (2 pages)
3. Phone Number Screen
4. OTP Verification Screen
5. Pet Type Selection
6. Pet Category/Breed Selection
7. Pet Details Form

## 🔄 TODO - Main App Screens

### Home Screen
- **Header**: Location display, notification bell, cart icon
- **Pet Selector**: Horizontal card with pet photo, name, breed, navigation arrows
- **Quick Actions**: 4 icon buttons
  - Pet Supplies
  - Day Care
  - Consultation
  - Appointment
- **Daily Routine Section**: 
  - Date display
  - Task list with checkboxes
  - "View More" button
- **Flash Sale Section**:
  - Timer countdown
  - Category tabs (All Category, Food & Treats, Accessories)
  - Product cards with discount badges
- **Bottom Navigation**: Home, Transaction, Profile

### Transaction Screen
- **Header**: "Transaction" title
- **Category Tabs**: Pet Supplies, Day Care, Consultation, Appointment
- **Order Cards**:
  - Product image
  - Product name, quantity, size, variant
  - Status badges (Waiting for Payment, Shipped, Delivered)
  - Total transaction amount
  - Action buttons (Pay Now, Track, Give a Rating)
  - Star rating display
- **Bottom Navigation**: Home, Transaction, Profile

### Day Care Detail Screen (Happy Tails Pet Care)
- **Hero Image**: Daycare facility photo
- **Back Button & Favorite Icon**
- **Info Section**:
  - Name: "Happy Tails Pet Care"
  - Price: "$50-$75 Per Day"
  - Hours: "Mon-Fri: 7:00 AM - 7:00 PM"
  - Distance: "750 m"
  - Rating: "5.0 (2.4k reviews)"
- **Location Section**:
  - Map thumbnail
  - Address
  - "Get direction" link
- **About Section**:
  - Description text
  - "Read more" link
- **Facilities & Features**:
  - Checkmark list items
  - Supervised Playtime
  - Large Outdoor Area
  - Climate-Controlled Rooms
  - Feeding & Medication Support
  - Live Webcam Access
- **Reviews Section**:
  - Rating score
  - Review count
  - "View More" link
  - Review cards with user photo, name, date, stars, comment
- **Book Now Button** (bottom)

### Booking Form Screen
- **Header**: "Booking Form" with back button
- **Facility Card**:
  - Thumbnail image
  - Name, address
  - Distance, rating
- **Select Service**:
  - Service card with description
  - Price display
  - "Change" link
- **Select Pet**:
  - Pet card with photo, name, breed
  - Navigation arrows
- **Preferred Date**:
  - Date range picker
- **Time Selection**:
  - Drop-off Time picker
  - Pick-up Time picker
- **Pick-up Address**: Input field
- **Book Now Button** (bottom)

## 📁 File Structure Needed

```
lib/
├── screens/
│   ├── main/
│   │   ├── home_screen.dart
│   │   ├── transaction_screen.dart
│   │   └── profile_screen.dart
│   ├── daycare/
│   │   ├── daycare_detail_screen.dart
│   │   └── booking_form_screen.dart
│   ├── products/
│   │   └── product_list_screen.dart
│   └── ... (other feature screens)
├── widgets/
│   ├── pet_selector_card.dart
│   ├── quick_action_button.dart
│   ├── daily_routine_card.dart
│   ├── product_card.dart
│   ├── transaction_card.dart
│   ├── review_card.dart
│   └── bottom_nav_bar.dart
├── models/
│   ├── pet_model.dart
│   ├── routine_model.dart
│   ├── product_model.dart
│   ├── transaction_model.dart
│   ├── daycare_model.dart
│   └── review_model.dart
└── constants/
    └── app_colors.dart (already created)
```

## 🎨 Design Notes
- Primary Color: #FF9F5A (Orange)
- Background: White
- Cards: White with subtle shadows
- Bottom Navigation: Orange active state
- Status Badges: Color-coded (orange, blue, green)
- Discount Badges: Red background
