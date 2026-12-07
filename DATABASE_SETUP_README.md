# 🚀 Shivoy Interiors - Database Setup Guide

## Admin Dashboard Loading Issues? Follow These Steps

### **Problem**: Admin dashboard takes too long to load or shows errors

### **Root Cause**: Supabase database tables haven't been created yet

---

## ✅ SOLUTION: Run Database Setup

### **Step 1: Access Supabase Dashboard**
1. Go to [supabase.com](https://supabase.com)
2. Sign in to your account
3. Open your project: `ngmexddblvmfjinuenuy` (from your `.env` file)

### **Step 2: Run SQL Setup**
1. In Supabase dashboard, go to **"SQL Editor"** (left sidebar)
2. Click **"New Query"**
3. Copy the entire contents of `database-setup.sql` from your project
4. Paste it into the SQL Editor
5. Click **"Run"** (or press Ctrl+Enter)

### **Step 3: Verify Setup**
1. Go to **"Table Editor"** in Supabase
2. You should see these tables:
   - ✅ `inquiries`
   - ✅ `site_sections`
   - ✅ `inquiry_files`

### **Step 4: Test Admin Dashboard**
1. Go back to your website: http://localhost:8080
2. Click the "Admin" link in footer
3. Login with your admin account
4. The dashboard should now load quickly!

---

## 📋 What the Setup Does

- **Creates 3 tables**: `inquiries`, `site_sections`, `inquiry_files`
- **Sets up security policies**: Row Level Security (RLS)
- **Creates storage bucket**: For file uploads
- **Inserts default data**: Site section settings

---

## 🔧 Troubleshooting

### **Still slow after setup?**
- Check browser developer tools (F12) → Network tab
- Look for failed requests to Supabase
- Verify your `.env` file has correct Supabase credentials

### **Tables exist but no data shows?**
- Check Supabase **"Table Editor"** - do you see data?
- Try the **"Refresh"** button in admin dashboard
- Check browser console for errors

### **Permission errors?**
- Make sure you're logged in with the admin email: `shivoyinteriors@gmail.com`
- Verify the email matches `VITE_ADMIN_EMAIL` in `.env`

---

## 🎯 Expected Result

After setup, admin dashboard should:
- ✅ Load in 2-3 seconds
- ✅ Show inquiry statistics
- ✅ Display customer contact forms
- ✅ Allow managing leads and notes

**Need help?** Check the admin dashboard error messages for specific guidance.