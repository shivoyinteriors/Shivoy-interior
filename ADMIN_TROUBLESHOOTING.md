# ⚡ Admin Dashboard Troubleshooting Guide

## Step 1: Check What's Showing

**Go to your website:** http://localhost:8080/admin

### Scenario A: ✓ Admin login page appears
→ Good! Your admin system is working. **Next step:** Log in with `shivoyinteriors@gmail.com`

### Scenario B: ✗ Stays on loading or shows error message
→ **Read below to fix it**

---

## Step 2: Fix the Issue (Choose Your Scenario)

### **IF YOU SEE:** "Database tables not set up yet"
Your Supabase project doesn't have the required tables. Follow these steps:

#### 2.1 Go to Supabase Console
1. Open: https://supabase.com
2. Sign in to your account
3. Click on your project
4. You should see project name similar to `ngmexddblvmfjinuenuy`

#### 2.2 Create Database Tables
1. In Supabase, go to **SQL Editor** (left sidebar)
2. Click **New Query**
3. From your project, open this file: `database-setup.sql`
4. Copy ALL the SQL code (Ctrl+A, then Ctrl+C)
5. Paste it into Supabase SQL Editor
6. Click **Run** button (green play button)
7. Wait 2-3 seconds for it to complete

#### 2.3 Verify Tables Created
1. Go to **Table Editor** in Supabase
2. You should see 3 new tables:
   - ✓ `inquiries`
   - ✓ `site_sections`
   - ✓ `inquiry_files`

#### 2.4 Refresh Admin Dashboard
1. Go back to http://localhost:8080/admin
2. Click **Refresh** button
3. Dashboard should now work!

---

### **IF YOU SEE:** "Permission denied" or RLS error
Your tables exist but permissions are wrong. Run the setup again:

1. Go to Supabase SQL Editor
2. Run `database-setup.sql` again (this fixes RLS policies)
3. Refresh the admin dashboard

---

### **IF YOU SEE:** "Failed to load inquiries: ..."
Copy the error message and check:

**Check #1: Is Supabase API Key correct?**
- Open your `.env` file
- Verify these lines exist:
  ```
  VITE_SUPABASE_URL=https://ngmexddblvmfjinuenuy.supabase.co
  VITE_SUPABASE_ANON_KEY=sb_publishable_DAgsh5EfptOj45z_OhvFvQ__K_jAJfe
  ```
- If they're missing, add them

**Check #2: Try the database setup again**
- Run `database-setup.sql` in Supabase

---

## Step 3: What Should Work After Fix

After running the setup, you should see:
- ✅ Admin dashboard loads quickly (2-3 seconds)
- ✅ Shows "Total inquiries: 0" (starts empty)
- ✅ Dashboard displays properly with charts
- ✅ Can click tabs: Overview, Pipeline, Inquiries, Files

---

## Step 4: Still Not Working?

**Check the admin footer for diagnosis:**
At the bottom of the admin page, you'll see:
```
✓ Supabase: OK | Inquiries: 0 | Files: 0
```

- ✓ = System is working
- ✗ = There's a configuration issue

**Still seeing issues?** 
- Clear your browser cache (Ctrl+Shift+Delete)
- Refresh the page (Ctrl+R)
- Check browser console for errors (F12 → Console tab)

---

## Quick Summary

1. **Login issue:** Create admin account (see admin-login instructions)
2. **Dashboard loading slow:** Run `database-setup.sql` in Supabase
3. **Dashboard shows error:** Check Supabase tables exist + RLS policies
4. **Still broken:** Clear browser cache and refresh

**Most common fix:** Just run the database-setup.sql file! 99% of issues are solved by this.