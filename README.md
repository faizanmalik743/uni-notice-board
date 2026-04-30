# University Digital Notice Board

This project is a static University Digital Notice Board website created for the **DevOps for Cloud Computing** lab midterm project.

## Features

- Home page with navigation
- Academic notices page
- Exam schedules page
- Admission updates page
- Contact page
- HTMLHint quality checking
- Stylelint CSS quality checking
- Parcel production build
- Docker multi-stage image build
- GitHub Actions CI/CD pipeline
- Docker Hub push through GitHub Actions only

## Required Pages and Responsibilities

| Page | Description | Responsibility |
| --- | --- | --- |
| `src/index.html` | Homepage and navigation | Team Lead |
| `src/notices.html` | Academic notices | Member 1 |
| `src/exams.html` | Exam schedules | Member 2 |
| `src/admissions.html` | Admission updates | Member 3 |
| `src/contact.html` | Contact details | Member 4 |

## Folder Structure

```text
uni-notice-board/
├── .github/
│   └── workflows/
│       └── ci.yml
├── .dockerignore
├── .gitignore
├── .htmlhintrc
├── .stylelintrc.json
├── Dockerfile
├── package.json
├── README.md
├── screenshots/
├── src/
│   ├── index.html
│   ├── notices.html
│   ├── exams.html
│   ├── admissions.html
│   └── contact.html
└── styles/
    └── style.css
```

## Local Setup

```bash
npm install
```

## Local Verification Commands

Each member must run these commands locally before pushing code.

```bash
npm run lint:html
npm run lint:css
npm run build
docker build -t uni-notice-board:local .
docker run -d -p 8080:80 --name uni-notice-board uni-notice-board:local
```

Open this URL in your browser:

```text
http://localhost:8080
```

Stop and remove the container after testing:

```bash
docker stop uni-notice-board
docker rm uni-notice-board
```

## Git Branching Strategy

1. Team Lead creates a new GitHub repository.
2. Team Lead creates a `develop` branch.
3. Each member creates a separate feature branch from `develop`.
4. Each member works only on the assigned page.
5. Each member runs all local verification commands.
6. Each member pushes the feature branch.
7. Each member creates a Pull Request into `develop`.
8. Only Team Lead reviews and merges Pull Requests.
9. Team Lead creates branch protection rule on `develop`.

Example branch names:

```text
feature/homepage
feature/notices-page
feature/exams-page
feature/admissions-page
feature/contact-page
```

## GitHub Secrets Required

Add these secrets in GitHub repository settings:

| Secret Name | Purpose |
| --- | --- |
| `DOCKERHUB_USERNAME` | Docker Hub username |
| `DOCKERHUB_TOKEN` | Docker Hub access token |

## CI/CD Pipeline Jobs

The GitHub Actions workflow has three separate jobs:

1. `quality-checks`
   - Checkout code
   - Install dependencies
   - Run HTMLHint
   - Run Stylelint

2. `parcel-build`
   - Checkout code
   - Install dependencies
   - Build website using Parcel
   - Upload build artifact

3. `docker-build-and-push`
   - Checkout code
   - Login to Docker Hub
   - Build Docker image
   - Push Docker image to Docker Hub

## Docker Hub Image Format

After successful GitHub Actions run, image tags will be created like this:

```text
DOCKERHUB_USERNAME/uni-notice-board:latest
DOCKERHUB_USERNAME/uni-notice-board:<github-sha>
```

## Submission Checklist

- GitHub repository URL added in submission document
- Docker Hub repository link added in submission document
- Group details completed
- Screenshots pasted for each member
- Local verification completed by each member
- Pull Requests created and merged by Team Lead only
- Branch protection rule added on `develop`
- GitHub Actions pipeline successful

## Reflection

This project helped us understand an industry-style DevOps workflow for a static website. We used feature branches, Pull Requests, code quality checks, automated Parcel builds, and Docker image publishing through GitHub Actions. The workflow ensured that Docker images were pushed only after successful linting and build stages.
