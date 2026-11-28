Codev — Developer Community & Knowledge Platform

Built for Atlassian Codegeist 2026
Connecting developers through collaboration, community, AI, and knowledge sharing.»

🌐 Live Application: https://codev-dabb.onrender.com
🏆 Hackathon: Atlassian Codegeist 2026

---

🚀 About Codev

Codev is a developer-focused community platform designed to help developers connect, collaborate, share knowledge, discover opportunities, and grow together.

Developers often work in isolation, struggle to find collaborators, have difficulty sharing technical knowledge, and lack a centralized place to discover opportunities, exchange resources, or showcase what they can offer.

Codev brings these activities together into one platform.

More importantly, Codev integrates with Atlassian Confluence through a Forge application, connecting community-generated developer knowledge with the Atlassian ecosystem.

Codev combines a developer community platform, AI-powered content creation, a knowledge-sharing system, and an integrated Confluence experience.

---

💡 The Problem

Developers face several challenges when trying to grow and collaborate:

- Finding people with similar technical interests.
- Discovering collaborators for projects and ideas.
- Offering their skills to people who need them.
- Finding resources, services, and technical assistance.
- Sharing knowledge in a structured and discoverable way.
- Creating quality technical content consistently.
- Connecting community knowledge with professional knowledge-management tools.

Existing platforms often focus on only one aspect of this experience.

Codev aims to bring these activities together into a connected developer community.

---

💡 Our Solution

Codev provides a centralized platform where developers can:

- Publish offers and requests.
- Connect with other developers.
- Share technical knowledge through articles.
- Use AI to assist with content creation.
- Access developer articles integrated with Atlassian Confluence.
- Participate in a membership-based platform with additional capabilities.

Instead of separating collaboration, knowledge sharing, and developer opportunities across multiple platforms, Codev brings them into a single experience.

---

✨ Features

1. Developer Community

Codev provides a community space for developers to share opportunities, skills, resources, and requests.

Users can publish two types of posts:

Offers

- Offer development services.
- Share technical skills.
- Provide assistance or mentorship.
- Share resources or opportunities.
- Collaborate on projects.

Requests

- Find developers for collaboration.
- Request technical assistance.
- Discover resources.
- Seek project contributors.
- Ask for services or support.

Posts include titles, descriptions, categories, locations, and optional images.

---

2. AI-Powered Post Generation

Codev includes AI-assisted content creation to make publishing easier.

Users can generate post descriptions with the help of AI instead of starting from a blank page.

The AI functionality is integrated into the backend and uses AI providers to generate content.

AI technology:

- Groq API
- Gemini API as an additional provider/fallback

AI-generated content helps users create descriptions for offers, requests, and community posts more efficiently.

---

3. Developer Articles

Codev includes an article publishing and knowledge-sharing feature.

Developers can create and publish technical articles through the platform's article workflow.

Articles can include topics such as:

- Programming and development.
- Software engineering.
- Tutorials.
- Problem-solving.
- Technical explanations.
- Development tools.
- Project experiences.

Article metadata is stored in the Codev database, while the actual article content is hosted on Atlassian Confluence.

This connects Codev's community knowledge with Confluence's knowledge-management capabilities.

---

4. Atlassian Confluence Integration — Forge

One of the core aspects of Codev is its integration with the Atlassian ecosystem.

Codev includes a custom Atlassian Forge application that adds a Codev Articles macro to Confluence.

The macro allows users to browse developer articles from Codev directly inside a Confluence page.

How the integration works

1. Articles are published through Codev.
2. Article content is hosted in Confluence.
3. Codev stores article metadata and the corresponding Confluence page identifiers.
4. The Codev backend exposes an API for retrieving article information.
5. The Atlassian Forge application retrieves the articles through the backend API.
6. The Codev Articles macro displays the articles inside Confluence.
7. Users can search, browse, and open articles directly from the macro.

Forge application

- Platform: Atlassian Forge
- Product: Confluence
- Module: Confluence macro
- Rendering: Native
- Macro name: Codev Articles
- Macro key: "codev-articles"
- Backend resolver: Forge resolver function

The integration demonstrates how a third-party community platform can extend Confluence and make external developer knowledge accessible within the Atlassian environment.

---

5. Search and Discovery

Codev provides a community discovery experience that helps users browse posts and find relevant opportunities.

Users can explore offers and requests based on the content available on the platform.

The community is organized into categories to make discovering relevant content easier.

---

6. User Profiles

Codev includes user accounts and profiles.

Profiles provide space for users to share information about themselves, including:

- Name.
- Bio.
- Location.
- Profile image.

This helps community members understand who is offering a service, requesting help, or sharing knowledge.

---

7. Membership System

Codev includes a membership system with FREE and PLUS plans.

Membership information is stored in the database and used by the backend to control access to premium functionality.

The system supports membership expiration and payment tracking.

FREE membership provides access to the core community experience with usage limits on selected features.

PLUS membership provides expanded access to supported premium features, including AI-powered functionality and additional posting capabilities.

The membership system is integrated with PayPal payment processing.

---

8. Payment Integration

Codev includes PayPal integration for membership payments.

The backend handles payment-related operations, including order creation, payment capture, transaction records, and membership activation.

Payment records are stored in the database to maintain transaction history and membership-related information.

---

9. Technical Architecture

Codev uses a web application architecture with a Node.js backend, relational database, AI services, payment integration, and an Atlassian Forge application.

Main Components

Component| Technology
Frontend| HTML, CSS, JavaScript
Backend| Node.js
Web framework| Express.js
Database| TiDB Cloud / MySQL-compatible SQL
AI generation| Groq API, Gemini API
AI model| OpenAI GPT-OSS 120B through Groq
Payments| PayPal
Knowledge management| Atlassian Confluence
Atlassian integration| Forge
Forge application| JavaScript / React
Hosting| Render
Database hosting| TiDB Cloud

---

🔄 System Architecture

flowchart TD
    A[Developer / User] --> B[Codev Web Application]

    B --> C[Node.js / Express Backend]

    C --> D[(TiDB Cloud Database)]

    C --> E[Groq AI]
    C --> F[Gemini AI]

    C --> G[PayPal Payment Services]

    C --> H[Confluence API]

    I[Confluence Workspace] --> J[Codev Articles Forge Macro]

    J --> K[Forge Resolver]

    K --> L[Codev Backend Articles API]

    L --> D

    H --> I

---

🗄️ Database Structure

Codev uses a relational database to manage users, profiles, community posts, articles, memberships, payments, and AI usage.

The database is named:

"codev_db"

Database Tables

Table| Purpose
"user_account"| User registration and account information
"user_profile"| Additional user profile data
"posts"| Community offers and requests
"articles"| Article metadata and Confluence references
"codev_memberships"| Membership plans and expiration
"codev_payments"| PayPal transaction records
"codev_ai_usage"| Daily AI request usage tracking

The database schema is included in the repository as "codev_db.sql".

---

🔐 Security

Codev uses backend-side processing for sensitive operations.

Security-related implementation includes:

- Password hashing rather than storing plaintext passwords.
- Backend-controlled API integrations.
- Protected AI API credentials.
- Server-side payment processing.
- Membership authorization.
- Session-based authentication.
- Database constraints and relationships.
- Access restrictions for premium features.

API credentials and production secrets should be configured through deployment environment variables and must not be committed to the public repository.

---

🧰 Project Structure

codev/
│
├── server.js
├── index.html
├── dashboard.html
├── codev_db.sql
├── README.md
│
├── public/
│   └── Frontend assets
│
├── project_images/
│   └── Project images
│
└── forge-app/
    ├── manifest.yml
    ├── package.json
    └── src/
        ├── index.js
        └── frontend/
            └── index.jsx

The structure above represents the main application components; additional files may exist in the repository.

---

⚙️ Running the Project Locally

Requirements

- Node.js
- npm
- MySQL-compatible database (MySQL, MariaDB, or TiDB)
- AI API credentials for AI functionality
- PayPal credentials for payment functionality
- Confluence credentials for article integration

1. Clone the repository

git clone YOUR_REPOSITORY_URL
cd codev

2. Install dependencies

npm install

3. Configure the database

Create a database named:

CREATE DATABASE codev_db;

Import the database schema from:

codev_db.sql

Configure your database connection details in the backend.

4. Configure API credentials

Set the required configuration values for:

- Database connection.
- Groq API.
- Gemini API.
- PayPal.
- Confluence.
- Forge backend authentication.

Do not commit real credentials.

5. Start the application

Run the backend using the project's configured start command.

npm start

If no start script is configured, the application can be started using Node.js directly:

node server.js

6. Open the application

Open the local URL provided by the server.

---

🌐 Deployment

Codev's web application is deployed on Render.

Live website:

https://codev-dabb.onrender.com

The application uses a hosted database through TiDB Cloud.

The deployment architecture separates the web application hosting from database hosting, allowing the application to connect to a managed relational database.

---

🧪 Testing the Application

A dedicated demo account can be used to explore the application.

Demo Account

Field| Value
Email| "user@gmail.com"
Password| "12345678"
Membership| PLUS (configure on the account before demo)

Note: This is a demo account intended for testing the application. Do not use it for personal accounts or sensitive information. The account should contain only demonstration data.

Suggested Testing Flow

1. Log in using the demo account.
2. Explore the community dashboard.
3. Browse existing offers and requests.
4. Create a community post.
5. Explore AI-assisted post generation.
6. Visit the Articles section.
7. Browse technical articles.
8. Open the Confluence integration.
9. Test the Codev Articles macro inside Confluence.
10. Explore the membership experience.

---


Codev was developed for Atlassian Codegeist, with a focus on integrating a developer community experience with the Atlassian ecosystem.

The project explores how Atlassian Forge can be used to bring external community knowledge into Confluence through a native macro.

Rather than building an isolated integration, Codev connects the integration to a complete application that provides:

- A developer community.
- Offers and requests.
- AI-assisted content creation.
- Technical articles.
- User profiles.
- Membership functionality.
- Payment integration.
- A Confluence-powered knowledge experience.

Why Atlassian?

Confluence is widely used for documentation, knowledge sharing, and team collaboration.

Codev extends that experience by providing access to developer-generated articles through a custom Forge application.

The integration allows Codev content to become accessible within Confluence, helping bridge the gap between an external developer community and a team's knowledge workspace.

What We Built With Forge

- A custom Confluence macro.
- A Forge resolver.
- Native macro rendering.
- Article retrieval from the Codev backend.
- Search and browsing capabilities.
- Links to the original Confluence articles.

This integration is a central part of the project and demonstrates the use of Atlassian Forge to extend Confluence with external application functionality.

---

🎯 Vision

Our vision is to build a platform where developers don't just learn independently, but actively help each other grow.

Codev aims to create an environment where:

- Skills become opportunities.
- Requests become collaborations.
- Knowledge becomes accessible.
- Developers discover each other.
- AI makes publishing easier.
- Community knowledge connects with professional workspaces.

We believe the developer ecosystem becomes stronger when knowledge, opportunities, and collaboration are connected.

Codev is a step toward building that connected ecosystem.

---

👥 Team

Built as a solo project for Atlassian Codegeist 2026.

---

# Acknowledgements

- Atlassian and the Codegeist hackathon.
- Atlassian Forge.
- Confluence.
- TiDB Cloud.
- Render.
- Groq.
- Google Gemini.
- PayPal.

---

Codev — Connect. Collaborate. Build. Grow.
