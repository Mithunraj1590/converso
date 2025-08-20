# NextAuth + Supabase Setup Guide

## Environment Variables

Create a `.env` file in your project root with the following variables:

```env
# Sentry
SENTRY_AUTH_TOKEN=your_sentry_auth_token_here
NEXT_PUBLIC_SENTRY_DSN=https://eee977aa92a7c38e916f2c317876d69c@o4507644700917760.ingest.us.sentry.io/4509869977042944

# Vapi
NEXT_PUBLIC_VAPI_WEB_TOKEN=your_vapi_web_token_here

# NextAuth
NEXTAUTH_URL=http://localhost:3000
NEXTAUTH_SECRET=your_nextauth_secret_here

# Google OAuth
GOOGLE_CLIENT_ID=your_google_client_id_here
GOOGLE_CLIENT_SECRET=your_google_client_secret_here

# Email Provider (Optional - for magic link authentication)
EMAIL_SERVER_HOST=smtp.gmail.com
EMAIL_SERVER_PORT=587
EMAIL_SERVER_USER=your_email@gmail.com
EMAIL_SERVER_PASSWORD=your_email_app_password
EMAIL_FROM=noreply@yourdomain.com

# Supabase
NEXT_PUBLIC_SUPABASE_URL=your_supabase_project_url_here
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key_here
SUPABASE_SERVICE_ROLE_KEY=your_supabase_service_role_key_here
```

## Setup Steps

### 1. Google OAuth Setup

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing one
3. Enable Google+ API
4. Go to "Credentials" → "Create Credentials" → "OAuth 2.0 Client IDs"
5. Set application type to "Web application"
6. Add authorized redirect URIs:
   - `http://localhost:3000/api/auth/callback/google` (for development)
   - `https://yourdomain.com/api/auth/callback/google` (for production)
7. Copy the Client ID and Client Secret to your `.env` file

### 2. Supabase Setup

1. Go to [Supabase](https://supabase.com/) and create a new project
2. Go to Settings → API to get your project URL and keys
3. Copy the following to your `.env` file:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
   - `SUPABASE_SERVICE_ROLE_KEY`

### 3. Database Schema

Run the following SQL in your Supabase SQL editor:

```sql
-- Create companions table
CREATE TABLE companions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name VARCHAR NOT NULL,
  description TEXT,
  subject VARCHAR NOT NULL,
  topic VARCHAR NOT NULL,
  author UUID NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create session_history table
CREATE TABLE session_history (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID NOT NULL,
  companion_id UUID NOT NULL REFERENCES companions(id) ON DELETE CASCADE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create bookmarks table
CREATE TABLE bookmarks (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID NOT NULL,
  companion_id UUID NOT NULL REFERENCES companions(id) ON DELETE CASCADE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(user_id, companion_id)
);

-- Create indexes for better performance
CREATE INDEX idx_companions_author ON companions(author);
CREATE INDEX idx_session_history_user_id ON session_history(user_id);
CREATE INDEX idx_bookmarks_user_id ON bookmarks(user_id);
```

### 4. NextAuth Secret

Generate a secure random string for `NEXTAUTH_SECRET`:

```bash
openssl rand -base64 32
```

### 5. Email Setup (Optional)

For magic link authentication, you can use Gmail SMTP:

1. Enable 2-factor authentication on your Gmail account
2. Generate an App Password
3. Use these settings:
   - Host: `smtp.gmail.com`
   - Port: `587`
   - User: Your Gmail address
   - Password: Your App Password

## Features

### Authentication
- ✅ Google OAuth sign-in
- ✅ Email magic link sign-in
- ✅ Session management
- ✅ User profile with avatar
- ✅ Sign out functionality

### Database Integration
- ✅ Supabase client setup
- ✅ Server-side database operations
- ✅ User-specific data queries
- ✅ Real-time capabilities

### UI Components
- ✅ Custom sign-in form
- ✅ User menu dropdown
- ✅ Responsive design
- ✅ Loading states

## Usage

### Sign In
Users can sign in using:
1. **Google OAuth**: Click "Continue with Google"
2. **Email Magic Link**: Enter email address and receive a sign-in link

### User Menu
- Click the avatar in the navbar to access user menu
- View profile information
- Sign out

### Database Operations
All database operations are now handled through server actions with proper authentication checks.

## Next Steps

1. **Add subscription logic**: Implement user plans and limits
2. **Add user profiles**: Allow users to update their information
3. **Add email verification**: Require email verification for new accounts
4. **Add social providers**: Add more OAuth providers (GitHub, Discord, etc.)
5. **Add role-based access**: Implement admin and user roles
