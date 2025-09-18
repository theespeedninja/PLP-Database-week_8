# Maringo Sports Club Management Database

A MySQL database system for managing a sports club with multiple institutions, members, coaches, and sports activities.

## Database Structure

### Core Tables
- **Institutions** - Member schools and colleges
- **Sports** - Available sports activities
- **Club_Members** - Individual club members/players
- **Coaches** - Sport coaches with contact information

### Junction Tables
- **Institution_Sports** - Links institutions to sports they participate in
- **Member_Sports** - Links members to sports they play (max 3 per member)

## Key Features
- Multi-institutional sports club management
- Member registration with institution affiliation
- Sport assignment with player limits
- Coach management per sport
- Automatic enforcement of 3-sport limit per member (via trigger)

## Setup
1. Run the SQL script to create the database and tables
2. The database will be created as `Maringo_Sports_Club`
3. All tables and constraints will be automatically set up

## Business Rules
- Each member can register for maximum 3 sports
- Institutions track number of registered members
- Sports track total number of players
- Each coach is assigned to one specific sport
- Contact information must be unique for members and coaches

## Usage
Use standard SQL queries to:
- Register new members and assign to institutions
- Add sports and assign coaches
- Track participation across institutions and sports
- Manage coach assignments and contact information