# Ruby Task List Application

A modern task management application built with Ruby on Rails 8.1.2 and PostgreSQL. Features multi-user support, task organization into lists, priority levels, and completion tracking.

## Quick Start

### System Requirements

- **Ruby**: 3.4.0+
- **Rails**: 8.1.2
- **PostgreSQL**: 15 or higher
- **Node.js**: Latest LTS version
- **Docker & Docker Compose** (optional, for containerized setup)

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

3. **Setup Start database using Docker**

```bash
# Build and start containers
docker-compose up -d
```

4. **Setup database**

   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

5. **Build Tailwind CSS**

   ```bash
   rails tailwindcss:build
   ```

6. **Start the development server**

   ```bash
   rails server
   # Server runs on http://localhost:3000
   ```

   > **Tailwind CSS Watch - To keep styles updated during development, run in a separate terminal:**
   >
   > ```bash
   > rails tailwindcss:watch
   > ```

---

## Database Schema

### Models & Relationships

```
User
├── has_many :task_lists
└── has_many :tasks (through task_lists)

TaskList
├── belongs_to :user
└── has_many :tasks (dependent: :destroy)

Task
└── belongs_to :task_list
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
| priority     | integer  | DEFAULT: 1 (0=low, 1=medium, 2=high) |
| due_date     | date     |                                      |
| position     | integer  | DEFAULT: 0                           |
| created_at   | datetime |                                      |
| updated_at   | datetime |                                      |

---

## Database Operations

### Creating the Database

```bash
rails db:create
```

### Running Migrations

```bash
# Run all pending migrations
rails db:migrate

# Rollback last migration
rails db:rollback

# Rollback specific number of migrations
rails db:rollback STEP=2
```

### Seeding Sample Data

```bash
rails db:seed
```

This creates:

- **2 Users** with sample data
- **5 TaskLists** distributed across users
- **20 Tasks** with varied priorities, due dates, and completion states

### Database Schema Info

```bash
# Display schema
rails db:schema:dump

# Check current migration status
rails db:migrate:status
```

---

## Application Architecture

### Directory Structure

```
app/
├── controllers/
│   ├── application_controller.rb
│   ├── task_lists_controller.rb      # RESTful CRUD for lists
│   └── tasks_controller.rb            # Nested RESTful CRUD for tasks
├── models/
│   ├── user.rb                        # User model with validations & relationships
│   ├── task_list.rb                   # TaskList model with scopes & callbacks
│   └── task.rb                        # Task model with 10+ scopes & validations
├── views/
│   ├── layouts/application.html.erb   # Master layout with embedded CSS
│   ├── task_lists/
│   │   ├── index.html.erb             # List all task lists
│   │   ├── show.html.erb              # Show tasks in a list (with JavaScript toggle)
│   │   ├── new.html.erb               # Create new list form
│   │   └── edit.html.erb              # Edit list form
│   └── tasks/
│       ├── new.html.erb               # Create task form
│       └── edit.html.erb              # Edit task form
├── helpers/
│   ├── task_lists_helper.rb
│   └── tasks_helper.rb                # Priority display methods
├── jobs/
└── mailers/

config/
├── routes.rb                          # Nested routes configuration
├── database.yml                       # Database configuration
├── environments/
│   ├── development.rb
│   ├── test.rb
│   └── production.rb
└── initializers/

db/
├── migrate/                           # Migration files
├── schema.rb                          # Database schema snapshot
└── seeds.rb                           # Seed data script
```

### Routing Architecture

```ruby
# Nested resources for tasks within task_lists
resources :task_lists do
  resources :tasks
end
```

**Routes Generated:**
| Method | Path | Controller#Action | Purpose |
|--------|------|-------------------|---------|
| GET | /task_lists | task_lists#index | List all lists |
| GET | /task_lists/new | task_lists#new | Form to create list |
| POST | /task_lists | task_lists#create | Save new list |
| GET | /task_lists/:id | task_lists#show | Show list with tasks |
| GET | /task_lists/:id/edit | task_lists#edit | Edit list form |
| PATCH | /task_lists/:id | task_lists#update | Update list |
| DELETE | /task_lists/:id | task_lists#destroy | Delete list |
| GET | /task_lists/:task_list_id/tasks | tasks#index | List tasks (shown in parent) |
| GET | /task_lists/:task_list_id/tasks/new | tasks#new | Create task form |
| POST | /task_lists/:task_list_id/tasks | tasks#create | Save new task |
| GET | /task_lists/:task_list_id/tasks/:id/edit | tasks#edit | Edit task form |
| PATCH | /task_lists/:task_list_id/tasks/:id | tasks#update | Update task |
| DELETE | /task_lists/:task_list_id/tasks/:id | tasks#destroy | Delete task |

---

## Code Flow & Features

### User Flow

1. **Dashboard** (TaskLists#index)
   - User sees all their task lists
   - Stats show completion percentage per list
   - Can create, edit, or delete lists

2. **List View** (TaskLists#show)
   - View all tasks in a specific list
   - See 4 stats: Total tasks, Completed, Pending, Progress %
   - Tasks display with priority badges and due dates
   - Toggle task completion with checkbox (instant AJAX)
   - Add, edit, or delete individual tasks

3. **Create/Edit List** (TaskLists#new, #edit)
   - Form with title, description, and user selector
   - Form validation and error handling

4. **Create/Edit Task** (Tasks#new, #edit)
   - Form with: title, description, priority select, due date picker
   - Priority options: Low (0), Medium (1), High (2)
   - Edit form includes completion checkbox

### Key Features

#### Model Validations

- **User**: Email uniqueness and format
- **TaskList**: Title required, belongs to user
- **Task**: Title required, priority inclusion (0-2)

#### Task Scopes (10+)

```ruby
Task.completed          # Tasks marked as done
Task.pending            # Incomplete tasks
Task.overdue            # Past due_date
Task.high_priority      # Priority = 2
Task.medium_priority    # Priority = 1
Task.low_priority       # Priority = 0
Task.by_priority        # Ordered by priority DESC
Task.by_due_date        # Ordered by due_date ASC
Task.recent_first       # Ordered by created_at DESC
Task.with_due_date      # Only tasks with due_date set
```

#### UI Components

- **Navbar**: Purple gradient background with app title
- **Cards**: Task lists and individual tasks in card layout
- **Priority Badges**: Color-coded (Red=High, Orange=Medium, Blue=Low)
- **Stat Cards**: Summary statistics for each list
- **Forms**: Clean input styling with focus states
- **Responsive Design**: Works on desktop and mobile

#### JavaScript Features

- Checkbox toggle for task completion (instant update without page refresh)
- Form validation feedback
- Smooth transitions and hover effects

---

## Testing

### Run All Tests

```bash
rails test
# or
bundle exec rake test
```

### Test Files Location

```
test/
├── models/
│   ├── user_test.rb
│   ├── task_list_test.rb
│   └── task_test.rb
├── controllers/
│   └── task_lists_controller_test.rb
└── fixtures/
    ├── users.yml
    ├── task_lists.yml
    └── tasks.yml
```

### Test Coverage

- Model validations
- Relationships
- Scopes
- Controller actions
- Fixture associations

**Current Status**: 8 tests, 8 assertions, all passing.

---

## Code Quality & Security

### Linting & Code Standards

```bash
# RuboCop (style checking)
bundle exec rubocop

# Bundler Audit (security vulnerabilities)
bundle exec bundler-audit

# Brakeman (Rails security scanning)
bundle exec brakeman
```

### Run All CI Checks Locally

```bash
./scripts/run-ci-locally.ps1    # Windows PowerShell
./bin/ci                        # Linux/Mac
```

---

## Styling

### CSS Approach

- **No external frameworks** (no Bootstrap, Tailwind)
- All styles embedded in `app/views/layouts/application.html.erb`
- **Color Scheme**:
  - Primary: Purple gradient (#667eea → #764ba2)
  - Backgrounds: White cards on gradient background
  - Text: Dark gray (#333) for primary, light gray (#666) for secondary
  - Accents: Red (danger), Orange (medium priority), Blue (low priority)

### Key CSS Classes

| Class                                             | Purpose                  |
| ------------------------------------------------- | ------------------------ |
| `.navbar`                                         | Top navigation bar       |
| `.container`                                      | Main content wrapper     |
| `.card`                                           | Content card with shadow |
| `.btn`                                            | Button base styles       |
| `.btn-primary` / `.btn-secondary` / `.btn-danger` | Button variants          |
| `.task-list-item`                                 | TaskList display item    |
| `.task-item`                                      | Task display item        |
| `.priority-badge`                                 | Priority label styling   |
| `.stat-card`                                      | Statistics display       |
| `.form-group`                                     | Form input wrapper       |
| `.alert`                                          | Alert/notice messages    |
| `.empty-state`                                    | Empty list message       |

---

## Deployment

### Environment Variables

Create `.env` file or set in production environment:

```env
RAILS_ENV=production
DATABASE_URL=postgres://user:password@host:5432/dbname
RAILS_MASTER_KEY=<master-key-from-credentials.yml.enc>
```

### Production Build

```bash
RAILS_ENV=production rails db:migrate
RAILS_ENV=production rails db:seed
RAILS_ENV=production bundle exec rails server
```

### Docker Production

```bash
docker-compose -f docker-compose.yml build
docker-compose up -d
```

---

## Helper Methods

### TasksHelper

```ruby
priority_name(priority)        # Returns 'low', 'medium', or 'high'
priority_label(priority)       # Returns 'Low Priority', 'Medium Priority', or 'High Priority'
priority_options               # Array for form select: [['Low Priority', 0], ...]
checked_attribute(completed)   # Returns 'checked' if true, empty string if false
```

### TaskListsHelper

Available for task list specific helpers (extensible)

---

## Troubleshooting

### Database Issues

```bash
# Drop and recreate
rails db:drop db:create db:migrate db:seed

# Check migrations
rails db:migrate:status
```

### Port Already In Use

```bash
# Change default port
rails server -p 3001
```

### JavaScript Not Working

```bash
# Rebuild assets
rails importmap:install
bundle exec importmap pin all
```

---

## Additional Resources

- [Rails 8.1 Documentation](https://guides.rubyonrails.org/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Hotwire Documentation](https://hotwired.dev/)
