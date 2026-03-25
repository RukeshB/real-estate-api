# Real Estate API

Rails API for managing real estate listings, agents, and authentication.

## API Documentation

Postman documentation:
https://documenter.getpostman.com/view/9878875/2sBXiknB5J

## Getting Started

Install dependencies:

```bash
bundle install
```

Set up environment variables:

```bash
cp .env.example .env
```

Set up the database:

```bash
bin/rails db:create db:migrate
```

Seed data:

```bash
rails db:seed
```

Start the server:

```bash
bin/rails server
```

## Running Tests

```bash
bundle exec rspec
```
