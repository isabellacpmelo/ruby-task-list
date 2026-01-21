# Ruby Task List

A modern task management application built with Ruby on Rails 8.1.2 and PostgreSQL. Features a dark carbon theme interface in Portuguese, multi-user support, list organization, priority levels, and completion tracking.

<div align="center">
<a href="https://ruby-task-list.up.railway.app/"><img height="355em" alt="The internet monitor" src="https://i.imgur.com/wskv5Ns.gif" /></a>
</br>
<a href="https://ruby-task-list.up.railway.app/">Clique aqui para acessar o site</a>

</br>
</br>
</div>

![Ruby](https://img.shields.io/badge/Ruby-3.4.0+-CC342D?logo=ruby&logoColor=white)
![Rails](https://img.shields.io/badge/Rails-8.1.2-CC0000?logo=rubyonrails&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15+-4169E1?logo=postgresql&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-4.1-06B6D4?logo=tailwindcss&logoColor=white)

---

## Features

### Simplified Authentication

- Passwordless login (name + email)
- Automatic account creation for new users
- Persistent session with logout

### List Management

- Create multiple task lists
- Edit title and description
- Delete lists (with confirmation)
- Expandable accordion interface

### Task Management

- Add tasks to any list
- Mark as completed (instant checkbox)
- 3 priority levels (Low, Medium, High)
- Due date with overdue highlighting
- Edit and delete tasks

### Progress Tracking

- Task counter per list
- Completion percentage
- Visual status indicators

### Admin Panel

- View all users
- Statistics per user (lists and tasks)
- Restricted access to admin user

### Modern Interface

- Dark carbon theme
- Responsive design
- Bootstrap Icons
- Tailwind CSS styling

---

## Quick Start

### Requirements

- **Ruby**: 3.4.0+
- **Rails**: 8.1.2
- **PostgreSQL**: 15+
- **Docker** (optional, for database)

### Installation

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd ruby-task-list
   ```

2. **Install dependencies**

   ```bash
   bundle install
   ```

3. **Start the database with Docker**

   ```bash
   docker-compose up -d
   ```

4. **Setup the database**

   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

5. **Build Tailwind CSS**

   ```bash
   rails tailwindcss:build
   ```

6. **Start the server**

   ```bash
   rails server
   ```

   Access: http://localhost:3000

7. **For development with CSS auto-reload**

   ```bash
   rails tailwindcss:watch
   ```

---

## Database Structure

### Relationships

```
User (1) ──────── (N) TaskList (1) ──────── (N) Task
     has_many           belongs_to        belongs_to
                        has_many
```

### Tables

#### users

| Column     | Type     | Constraints      |
| ---------- | -------- | ---------------- |
| id         | bigint   | PRIMARY KEY      |
| name       | string   | NOT NULL         |
| email      | string   | NOT NULL, UNIQUE |
| created_at | datetime |                  |
| updated_at | datetime |                  |

#### task_lists

| Column      | Type     | Constraints           |
| ----------- | -------- | --------------------- |
| id          | bigint   | PRIMARY KEY           |
| user_id     | bigint   | NOT NULL, FOREIGN KEY |
| title       | string   | NOT NULL              |
| description | text     |                       |
| created_at  | datetime |                       |
| updated_at  | datetime |                       |

#### tasks

| Column       | Type     | Constraints                          |
| ------------ | -------- | ------------------------------------ |
| id           | bigint   | PRIMARY KEY                          |
| task_list_id | bigint   | NOT NULL, FOREIGN KEY                |
| title        | string   | NOT NULL                             |
| description  | text     |                                      |
| completed    | boolean  | DEFAULT: false                       |
| priority     | integer  | DEFAULT: 0 (0=low, 1=medium, 2=high) |
| due_date     | date     |                                      |
| position     | integer  | DEFAULT: 0                           |
| created_at   | datetime |                                      |
| updated_at   | datetime |                                      |

---

## Architecture

### Directory Structure

```
app/
├── controllers/
│   ├── application_controller.rb   # Base authentication
│   ├── sessions_controller.rb      # Login/Logout
│   ├── admin_controller.rb         # Admin panel
│   ├── task_lists_controller.rb    # Lists CRUD
│   └── tasks_controller.rb         # Tasks CRUD
├── models/
│   ├── user.rb                     # Validations and relationships
│   ├── task_list.rb                # Count/progress methods
│   └── task.rb                     # Scopes and validations
├── views/
│   ├── layouts/
│   │   ├── application.html.erb    # Main layout (navbar)
│   │   └── login.html.erb          # Login layout
│   ├── sessions/
│   │   └── new.html.erb            # Login screen
│   ├── admin/
│   │   └── users.html.erb          # Users panel
│   ├── task_lists/
│   │   ├── index.html.erb          # Dashboard (accordion)
│   │   ├── new.html.erb            # Create list
│   │   └── edit.html.erb           # Edit list
│   └── tasks/
│       ├── new.html.erb            # Create task
│       └── edit.html.erb           # Edit task
└── helpers/
    └── tasks_helper.rb             # Priority helpers
```

### Routes

| Method | Route                              | Controller#Action  | Description   |
| ------ | ---------------------------------- | ------------------ | ------------- |
| GET    | /login                             | sessions#new       | Login screen  |
| POST   | /login                             | sessions#create    | Process login |
| DELETE | /logout                            | sessions#destroy   | Logout        |
| GET    | /admin/users                       | admin#users        | Admin panel   |
| GET    | /home                              | task_lists#index   | Dashboard     |
| GET    | /home/new                          | task_lists#new     | New list      |
| POST   | /home                              | task_lists#create  | Create list   |
| GET    | /home/:id/edit                     | task_lists#edit    | Edit list     |
| PATCH  | /home/:id                          | task_lists#update  | Update list   |
| DELETE | /home/:id                          | task_lists#destroy | Delete list   |
| GET    | /home/:task_list_id/tasks/new      | tasks#new          | New task      |
| POST   | /home/:task_list_id/tasks          | tasks#create       | Create task   |
| GET    | /home/:task_list_id/tasks/:id/edit | tasks#edit         | Edit task     |
| PATCH  | /home/:task_list_id/tasks/:id      | tasks#update       | Update task   |
| DELETE | /home/:task_list_id/tasks/:id      | tasks#destroy      | Delete task   |

---

## Authentication System

### Login Flow

1. User enters **name** and **email**
2. System searches for user by email:
   - **User exists**: Validates if name matches
   - **User doesn't exist**: Automatically creates new account
3. Session is created and user is redirected to dashboard

### Admin Access

The user with name **"isamelo"** has access to the admin panel at `/admin/users`.

---

## Interface

### Dark Carbon Theme

- **Background**: gray-900 → gray-800 gradient
- **Cards**: gray-800 with gray-700 borders
- **Primary text**: white
- **Secondary text**: gray-400
- **Accent**: red-500/red-700 (Ruby inspired)

### Components

- **Navbar**: Logo, greeting, admin button (conditional), logout
- **Accordion**: Expandable lists with task counter
- **Priority Badges**: Green (low), Yellow (medium), Red (high)
- **Checkbox**: Mark task as completed instantly
- **Alerts**: Success (green), Error (red)

---

## Testing

```bash
# Run all tests
rails test

# Model tests
rails test test/models/

# Migration status
rails db:migrate:status
```

### Test Coverage

- Model validations
- Relationships
- Configured fixtures

---

## Deployment (Railway)

### Environment Variables

Configure in Railway:

- `RAILS_MASTER_KEY` - Master key for credentials
- `DATABASE_URL` - Automatically configured by Railway
- `RAILS_ENV=production`

### Automatic Deployment

1. Connect repository to Railway
2. Nixpacks automatically detects Rails
3. Build includes:
   - `bundle install`
   - `rails tailwindcss:build`
   - `rails assets:precompile`
   - `rails db:migrate`

---

## Useful Commands

### Database

```bash
rails db:create          # Create database
rails db:migrate         # Run migrations
rails db:seed            # Populate with sample data
rails db:reset           # Drop + Create + Migrate + Seed
```

### Tailwind CSS

```bash
rails tailwindcss:build  # Compile CSS
rails tailwindcss:watch  # Watch mode
```

### Server

```bash
rails server             # Start server
rails server -p 3001     # Alternative port
```

### Quality

```bash
bundle exec rubocop      # Linting
bundle exec brakeman     # Security scan
```

## Screenshots

### Login Page

#### Desktop

<div align="center">
<img height="300em" alt="Login Page Print Screen - Desktop" src="https://i.imgur.com/KURWZO7.png" />
</div>

#### Mobile

<div align="center">
<img height="500em" alt="Login Page Print Screen - Mobile" src="https://i.imgur.com/wpCwCQh.png" />
</div>

### Home Page

#### Desktop

<div align="center">
<img height="600em" alt="Home Page Print Screen - Desktop" src="https://i.imgur.com/18so0dT.png" />
</div>

#### Mobile

<div align="center">
<img height="1000em" alt="Home Page Print Screen - Mobile" src="https://i.imgur.com/GxSbruL.png" />
</div>

### Management Page

#### Desktop

<div align="center">
<img height="300em" alt="Management Page Print Screen - Desktop" src="https://i.imgur.com/rKHojaA.png" />
</div>

#### Mobile

<div align="center">
<img height="500em" alt="Management Page Print Screen - Mobile" src="https://i.imgur.com/1Dh7DwM.png" />
</div>

---
