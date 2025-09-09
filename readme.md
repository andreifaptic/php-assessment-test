- [Project Description](#project-description)
- [Stack Constraints](#stack-constraints)
- [Getting Started](#getting-started)

# Project Description

Please implement a mini-helpdesk application based on tickets.

A few notes:
- You are free to structure your code however you wish, as long as you use vanilla PHP (no frameworks).
- The features listed below are described in a generic manner, so it is up to you as the developer to interpret and implement them thoughtfully, making appropriate architectural and design decisions.
- While doing this test assignment, please pay attention to these aspects: security, tests, documentation and best practices

### Features to implement

1. Session based authentication   
    1.1. Only login / logout
2. Ticket listing  
    2.1. Anyone can see the created tickets
    2.2. Tickets can be sorted by created_at or priority
    2.3. Tickets can be filtered by title, status, or assignee
3. Ticket creation   
    3.1. Any user can submit a ticket
4. Ticket moderation    
    4.1. Moderators can view individual tickets (as well as the user who created the ticket)
    4.2. Moderators can update the `status` or `priority` of a ticket
    4.3. Moderators have the possibility of assigning tickets to themselves
    4.4. Moderators will have a specific section where they'll see only their own tickets
5. Ticket comments
    5.1. Only the user who created the ticket or the assigned moderator can comment on the ticket
    5.2. In the ticket listing view, everyone can see the total number of comments for each ticket

# Stack constraints: 
Backend: 
- PHP ≥ 8.1
- MySQL ≥ 8.0

Frontend:
- Javascript (jQuery) 
- CSS (any)

# Getting Started

### 1. Create a Github repository

Use this repository as your starting point, but **do not** fork it. Create a public repository on GitHub for your application and send the link to us.

### 2. Start the application

```bash
docker compose up --build -d
```

### 3. Run the setup script

```bash
./setup.sh
```

The setup script will:
- Create the `.env` file
- Install PHP dependencies via Composer
- Create the `helpdesk` database
- Run database migrations
- Seed the database

## Application access

### Main application
- **URL**: http://localhost:8080

### PHPMyAdmin
- **URL**: http://localhost:8081

### Application login
- **Moderator User** (from seeder):
  - Email: `john.moderator@helpdesk.com`
  - Password: `password`
- **Normal User** (from seeder):
  - Email: `user1@example.com`
  - Password: `password`

### PHPMyAdmin access
- **Username**: `root`
- **Password**: `rootpassword`