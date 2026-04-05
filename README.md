# Mini Sales CRM

A polished single-user sales CRM built with Rails 8, PostgreSQL, Hotwire, and Tailwind CSS.

Designed as a realistic internal SaaS-style tool for managing companies, contacts, deals, follow-ups, and a live drag-and-drop pipeline.

## Features
- Secure authentication with Devise
- Companies, contacts, and deals CRUD
- Deal notes and follow-up dates
- Search and stage filters
- Interactive drag-and-drop kanban pipeline
- Real-time dashboard analytics
- Seeded realistic demo data
- Responsive Tailwind UI
- PostgreSQL-backed production-style schema

## Tech Stack
- Ruby on Rails 8
- PostgreSQL
- Hotwire (Turbo + Stimulus)
- Tailwind CSS
- Devise
- Propshaft
- ESBuild

## Demo Login (after seeding)
demo@crm.com
password123

## Setup
bundle install
npm install
rails db:create
rails db:migrate
rails db:seed
bin/dev

## Why this project

The goal was to create something that feels closer to internal SaaS tooling than plain tutorial CRUD

Focus was placed on:

* workflow speed
* clean UI
* realistic seeded data
* business-centric dashboards
* strong demo-ability

## Future Improvements

* role-based access
* activity timeline
* Team collaboration
* email reminders
* API integrations
* reporting exports
* etc.
