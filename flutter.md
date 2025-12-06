# Kamalingo Creator Admin Panel - Project Guidelines

## 📋 Project Overview

### App Name
**Kamalingo Creator Admin Panel**

### Purpose
Web dashboard where course creators upload language courses, lessons, quizzes, audio, and images for the Kamalingo app. Currently supports:
- **Lingala–French**
- **Kikongo–French**
- Expandable to more African languages

### Design Style
- **Modern, clean, minimal Figma-style high fidelity**
- Rounded corners, soft shadows, clean grids
- **Inspired by:** Notion + Duolingo + Google Material 3
- Focus on clarity, productivity, and easy course creation

---

## 🎨 Design System

### Color Palette

```dart
// Primary Colors
const Color primaryGreen = Color(0xFF1DBF73);      // Kamalingo Green
const Color secondaryYellow = Color(0xFFFEC400);   // Warm Yellow
const Color accentBlue = Color(0xFF2D9CDB);        // Blue

// Background & Text
const Color backgroundLight = Color(0xFFF8FAFB);   // Background light
const Color textDark = Color(0xFF1E293B);          // Text dark
```

**Usage:**
- **Primary Green (#1DBF73):** Main actions, buttons, links, active states
- **Secondary Yellow (#FEC400):** Warnings, highlights, secondary actions
- **Accent Blue (#2D9CDB):** Information, links, secondary elements
- **Background Light (#F8FAFB):** Page backgrounds, card backgrounds
- **Text Dark (#1E293B):** Primary text, headings

### Typography

```dart
// Font Family: Inter
TextStyle(
  fontFamily: 'Inter',
  fontWeight: FontWeight.bold,    // For titles
  fontWeight: FontWeight.normal,  // For body text
)
```

**Typography Rules:**
- **Titles:** Inter Bold
- **Body Text:** Inter Regular
- Use consistent font sizes and line heights
- Maintain proper hierarchy (H1, H2, H3, Body, Caption)

---

## 🧩 Key UI Components

### 1. Left Sidebar Navigation
- Fixed position on the left
- Collapsible on smaller screens
- Icons + labels
- Active state highlighting with primary green
- Menu items: Dashboard, Courses, Media Library, Analytics, Users, Settings

### 2. Top Bar
- Search bar (full-width or contained)
- User profile dropdown
- Notifications icon
- Breadcrumb navigation

### 3. Card-based Grid
- Rounded corners (8-12px radius)
- Soft shadows (elevation 2-4)
- Clean spacing (16px padding)
- Hover effects
- Consistent card heights

### 4. Data Tables
- Sortable columns
- Pagination
- Row selection
- Action buttons per row
- Responsive (scrollable on mobile)

### 5. Modal Dialogs
- Centered overlay
- Backdrop blur/darkening
- Close button (X)
- Action buttons at bottom
- Smooth animations

### 6. Upload Components
- Drag & drop zones
- File preview (audio player, image thumbnail)
- Progress indicators
- Error messages
- File metadata display

### 7. Step-by-Step Course Creator Wizard
- Progress indicator at top
- Step navigation (Previous/Next)
- Form validation
- Save draft functionality
- Preview mode

---

## 🎯 Main Admin Features

### Core Functionality
1. **Create Course** - Full course creation workflow
2. **Add Categories** - Organize lessons by category
3. **Add Lessons** - Create individual lessons with content
4. **Add Quizzes** - Build quizzes with various question types
5. **Upload Audio** - Audio file management
6. **Upload Images** - Image file management
7. **Publish/Unpublish** - Course lifecycle management
8. **User Management** - Admin, creator, editor roles
9. **Analytics Dashboard** - Course performance metrics

### UI Generation Rules
- **Generate all UI in a consistent visual theme**
- Follow Material 3 design principles
- Maintain Duolingo-inspired clarity
- Use Notion-style productivity patterns

---

## 📐 Wireframe Requirements (Low-Fidelity)

Generate low-fidelity wireframes (gray boxes, layout-only) for:

1. **Login Screen**
   - Email/password fields
   - Login button
   - Forgot password link

2. **Dashboard Home (Analytics)**
   - Stats cards (total courses, users, etc.)
   - Charts/graphs
   - Recent activity feed

3. **Course List**
   - Table/grid of courses
   - Filter/search
   - Create new course button

4. **Create Course Wizard**
   - **Step 1:** Course details (name, description, language pair)
   - **Step 2:** Levels (6 levels structure)
   - **Step 3:** Categories (12 per level)
   - **Step 4:** Lessons (add/edit lessons)
   - **Step 5:** Quizzes (create quiz questions)
   - **Step 6:** Media Upload (audio + images)

5. **Lesson Editor**
   - Text editor
   - Audio upload
   - Image upload
   - Translation fields

6. **Quiz Editor**
   - Question type selector
   - Answer options
   - Correct answer marking

7. **Media Library**
   - Grid/list view
   - Filter by type (audio/image)
   - Upload button
   - File metadata

8. **Publish Flow**
   - Review screen
   - Publish confirmation
   - Status indicators

**Wireframe Style:** Clear rectangles and labels only — classic wireframe style

---

## 🎨 High-Fidelity Design Requirements (Figma-Style)

Create high-fidelity UI mockups with:

- **Full color and branding** (use color palette above)
- **Realistic shadows** (Material elevation)
- **Clean top bar and sidebar**
- **Modern cards and tables**
- **Action buttons** (Save, Publish, Upload) with proper styling
- **Icons** (Material Icons or custom)
- **Consistent spacing** (8px grid system)
- **Typography** consistent with Material-3 and Duolingo UI principles

### Screens to Render:
1. Dashboard Home
2. Course Management
3. Course Editor
4. Lesson Creator screen
5. Quiz Creator screen
6. Media upload modals

---

## 🗄️ Database Structure

### Firebase Firestore (Main Schema)

```javascript
// Collections Structure

courses/
  {courseId}/
    - name: string
    - description: string
    - languagePair: string (e.g., "lingala-french")
    - status: "draft" | "published" | "archived"
    - createdAt: timestamp
    - updatedAt: timestamp
    - createdBy: userId
    - levels: array[levelId]

levels/
  {levelId}/
    - courseId: string
    - levelNumber: int (1-6)
    - name: string
    - description: string
    - categories: array[categoryId]

categories/
  {categoryId}/
    - levelId: string
    - categoryNumber: int (1-12)
    - name: string
    - description: string
    - lessons: array[lessonId]

lessons/
  {lessonId}/
    - categoryId: string
    - lessonNumber: int
    - title: string
    - content: {
        text: string,
        audioUrl: string,
        imageUrl: string,
        translation: string
      }
    - createdAt: timestamp

quizzes/
  {quizId}/
    - lessonId: string (optional)
    - categoryId: string
    - questions: array[{
        type: "mcq" | "audio" | "image",
        question: string,
        options: array[string],
        correctAnswer: int,
        audioUrl: string (if audio type),
        imageUrl: string (if image type)
      }]

media/
  {mediaId}/
    - fileName: string
    - fileType: "audio" | "image"
    - filePath: string (Firebase Storage path)
    - fileSize: int (bytes)
    - duration: int (seconds, for audio)
    - languageTag: string
    - uploadedBy: userId
    - uploadedAt: timestamp
    - courseId: string (optional)
    - levelId: string (optional)
    - categoryId: string (optional)
```

### Firebase Storage Structure

```
media/
  audio/
    {courseId}/
      {levelId}/
        {categoryId}/
          {filename}.mp3
  images/
    {courseId}/
      {levelId}/
        {categoryId}/
          {filename}.jpg
```

### JSON Export/Import Structure

```json
{
  "course": {
    "name": "Lingala-French Course",
    "description": "...",
    "languagePair": "lingala-french",
    "levels": [
      {
        "levelNumber": 1,
        "name": "Beginner",
        "categories": [
          {
            "categoryNumber": 1,
            "name": "Greetings",
            "lessons": [
              {
                "lessonNumber": 1,
                "title": "Hello",
                "content": {
                  "text": "Mbote",
                  "audioUrl": "path/to/audio.mp3",
                  "imageUrl": "path/to/image.jpg",
                  "translation": "Bonjour"
                }
              }
            ],
            "quizzes": [
              {
                "questions": [
                  {
                    "type": "mcq",
                    "question": "What does 'Mbote' mean?",
                    "options": ["Hello", "Goodbye", "Thank you"],
                    "correctAnswer": 0
                  }
                ]
              }
            ]
          }
        ]
      }
    ]
  }
}
```

### Core Data Mapping (iOS)

```swift
// Entity: Course
- name: String
- description: String
- languagePair: String
- status: String
- createdAt: Date
- updatedAt: Date
- levels: Relationship (one-to-many)

// Entity: Level
- levelNumber: Int16
- name: String
- course: Relationship (many-to-one)
- categories: Relationship (one-to-many)

// Entity: Category
- categoryNumber: Int16
- name: String
- level: Relationship (many-to-one)
- lessons: Relationship (one-to-many)

// Entity: Lesson
- lessonNumber: Int16
- title: String
- text: String
- audioUrl: String
- imageUrl: String
- translation: String
- category: Relationship (many-to-one)

// Entity: Quiz
- category: Relationship (many-to-one)
- questions: Relationship (one-to-many)

// Entity: Question
- type: String
- questionText: String
- correctAnswer: Int16
- quiz: Relationship (many-to-one)
```

### Local Caching Logic

- Cache courses, lessons, and media metadata locally
- Sync with Firestore on app start
- Offline support for viewing cached content
- Queue uploads when offline

---

## 🔄 Course Creation Workflow

### Step-by-Step Wizard Process

1. **Create Course**
   - Enter course name
   - Select language pair (Lingala-French, Kikongo-French, etc.)
   - Add description
   - Set cover image

2. **Define 6 Levels**
   - For each level (1-6):
     - Level name
     - Level description
     - Difficulty indicator

3. **Add Categories (12 per Level)**
   - For each category:
     - Category name
     - Category description
     - Category icon/image

4. **Add Lessons**
   - For each lesson in category:
     - Lesson title
     - Text content (source language)
     - Audio upload
     - Image upload
     - Translation (target language)

5. **Create Quizzes**
   - Question types:
     - **MCQ:** Multiple choice questions
     - **Audio Identification:** Play audio, select correct answer
     - **Image Matching:** Match image to text/translation
   - Add questions with:
     - Question text
     - Answer options
     - Correct answer
     - Media attachments (if needed)

6. **Media Upload**
   - Upload audio files (mp3, wav)
   - Upload images (jpg, png, webp)
   - Organize by course/level/category
   - Preview before saving

7. **Preview Mode**
   - Review entire course structure
   - Test lessons and quizzes
   - Check media files

8. **Publish Mode**
   - Final review
   - Publish to production
   - Set visibility status

**Visualization:** Step-by-step wizard diagram with progress indicator

---

## 📤 Media Upload System

### UI Components

1. **Audio Uploader**
   - Supported formats: mp3, wav
   - Drag & drop zone
   - File picker button
   - Audio player preview
   - Metadata fields:
     - File name
     - Duration
     - File size
     - Language tag
   - Upload progress bar
   - Error messages

2. **Image Uploader**
   - Supported formats: jpg, png, webp
   - Drag & drop zone
   - File picker button
   - Image thumbnail preview
   - Metadata fields:
     - File name
     - Dimensions
     - File size
     - Language tag
   - Upload progress bar
   - Error messages

3. **File Metadata Viewer**
   - Display all metadata
   - Edit file name
   - View file path
   - Download option

4. **Bulk Upload**
   - Multiple file selection
   - Batch upload progress
   - Individual file status
   - Error handling per file

5. **File Management**
   - Rename files
   - Delete files
   - Replace files
   - Move files between folders

6. **Automatic Folder Structure**
   ```
   media/
     {courseId}/
       {levelId}/
         {categoryId}/
           audio/
           images/
   ```

---

## 👥 Admin System & Role Management

### User Roles

1. **Owner**
   - Full system access
   - User management
   - All permissions

2. **Content Creator**
   - Create/edit courses
   - Upload media
   - Publish own courses
   - View analytics for own courses

3. **Editor**
   - Edit existing courses
   - Cannot publish
   - Can save drafts
   - View all courses

4. **Reviewer**
   - View courses
   - Add comments/feedback
   - Cannot edit or publish

### Permission Matrix

| Action | Owner | Content Creator | Editor | Reviewer |
|--------|-------|-----------------|--------|----------|
| Create Course | ✅ | ✅ | ❌ | ❌ |
| Edit Course | ✅ | ✅ (own) | ✅ | ❌ |
| Delete Course | ✅ | ✅ (own) | ❌ | ❌ |
| Publish Course | ✅ | ✅ (own) | ❌ | ❌ |
| Upload Media | ✅ | ✅ | ✅ | ❌ |
| View Analytics | ✅ | ✅ (own) | ✅ | ✅ |
| Manage Users | ✅ | ❌ | ❌ | ❌ |
| Review/Comment | ✅ | ✅ | ✅ | ✅ |

### Firestore Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Helper functions
    function isOwner() {
      return request.auth != null && 
             get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'owner';
    }
    
    function isCreator() {
      return request.auth != null && 
             (get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'owner' ||
              get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'content_creator');
    }
    
    function isEditor() {
      return request.auth != null && 
             (get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'owner' ||
              get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'content_creator' ||
              get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'editor');
    }
    
    // Courses collection
    match /courses/{courseId} {
      allow read: if isEditor();
      allow create: if isCreator();
      allow update: if isCreator() && 
                      (resource.data.createdBy == request.auth.uid || isOwner());
      allow delete: if isOwner() || 
                      (isCreator() && resource.data.createdBy == request.auth.uid);
    }
    
    // Users collection
    match /users/{userId} {
      allow read: if isEditor();
      allow write: if isOwner();
    }
  }
}
```

---

## 📥 Export/Import JSON System

### JSON Schema

```json
{
  "version": "1.0",
  "exportDate": "2024-01-01T00:00:00Z",
  "course": {
    "metadata": {
      "name": "string",
      "description": "string",
      "languagePair": "string",
      "version": "string"
    },
    "levels": [
      {
        "levelNumber": 1,
        "name": "string",
        "description": "string",
        "categories": [
          {
            "categoryNumber": 1,
            "name": "string",
            "description": "string",
            "lessons": [
              {
                "lessonNumber": 1,
                "title": "string",
                "content": {
                  "text": "string",
                  "audioUrl": "string",
                  "imageUrl": "string",
                  "translation": "string"
                }
              }
            ],
            "quizzes": [
              {
                "questions": [
                  {
                    "type": "mcq | audio | image",
                    "question": "string",
                    "options": ["string"],
                    "correctAnswer": 0,
                    "audioUrl": "string (optional)",
                    "imageUrl": "string (optional)"
                  }
                ]
              }
            ]
          }
        ]
      }
    ],
    "media": [
      {
        "fileName": "string",
        "fileType": "audio | image",
        "filePath": "string",
        "fileSize": 0,
        "duration": 0
      }
    ]
  }
}
```

### UI Components

1. **Export Flow**
   - Select course
   - Choose export format (JSON)
   - Include media references (yes/no)
   - Download JSON file

2. **Import Flow**
   - Upload JSON file
   - **Validate JSON** (schema validation)
   - Preview course structure
   - Map media files
   - Confirm import
   - Show import progress
   - Error handling

3. **Validate JSON Flow**
   - Schema validation
   - Required fields check
   - Data type validation
   - Media file existence check
   - Show validation errors
   - Fix suggestions

---

## 📱 Responsive Design

### Breakpoints

- **Desktop:** ≥ 1024px (full sidebar, full table)
- **Tablet:** 768px - 1023px (collapsible sidebar, card-based tables)
- **Mobile:** < 768px (drawer sidebar, stacked cards)

### Responsive Behaviors

1. **Sidebar Navigation**
   - Desktop: Always visible, fixed width
   - Tablet: Collapsible, overlay on click
   - Mobile: Drawer menu, hidden by default

2. **Data Tables**
   - Desktop: Full table with all columns
   - Tablet: Horizontal scroll, fewer columns
   - Mobile: Card-based list view

3. **Buttons**
   - Desktop: Horizontal layout
   - Tablet: Horizontal, smaller padding
   - Mobile: Full-width, stacked vertically

4. **Cards**
   - Desktop: Grid layout (3-4 columns)
   - Tablet: Grid layout (2 columns)
   - Mobile: Single column, full width

5. **Modals**
   - Desktop: Centered, max-width 600px
   - Tablet: Full-width with margins
   - Mobile: Full-screen

### Maintain Visual Clarity
- Consistent spacing (8px grid)
- Readable font sizes on all devices
- Touch-friendly targets (min 44px)
- Proper contrast ratios
- Accessible color combinations

---

## 🎯 Implementation Guidelines for AI

### When Generating Code:

1. **Always use the color palette** defined above
2. **Follow Material 3 design principles** for components
3. **Use Inter font family** for all text
4. **Maintain 8px grid spacing** throughout
5. **Apply rounded corners** (8-12px radius) to cards and buttons
6. **Use soft shadows** for elevation (Material elevation 2-4)
7. **Follow the component structure** outlined above
8. **Implement responsive design** for all screens
9. **Use Firebase Firestore** for data storage
10. **Follow the database schema** exactly as defined
11. **Implement role-based permissions** as specified
12. **Include proper error handling** and loading states
13. **Add smooth animations** for state changes
14. **Ensure accessibility** (ARIA labels, keyboard navigation)

### Code Style:
- Use Flutter best practices
- Follow Dart style guide
- Add comments for complex logic
- Use meaningful variable names
- Implement proper state management (Provider/Riverpod/Bloc)
- Handle async operations properly
- Add proper error boundaries

---

## 📝 Notes

- This is a **web-first** application (Flutter Web)
- Support for **offline functionality** with local caching
- **Real-time updates** using Firestore streams
- **File uploads** to Firebase Storage
- **JSON import/export** for course portability
- **Multi-language support** (expandable to more African languages)

---

**Last Updated:** 2024
**Version:** 1.0

