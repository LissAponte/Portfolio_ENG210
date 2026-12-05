# Joralis Aponte Rivera – Portfolio

My personal portfolio website, built for ENG210 at Neumont University. It showcases who I am, my skills, the projects I've worked on, my resume and how to reach me. I'll keep adding projects, finished or ongoing, as I learn and grow.

## Pages

| Page | What's on it |
|------|--------------|
| **Home** | Introduction, photo and a short bio |
| **Skills** | Programming languages, spoken languages and professional skills |
| **Projects** | Featured projects with links to their GitHub repositories, including my capstone, StudyMyWay |
| **Resume** | My resume as an image, with a PDF download |
| **Contact** | Email, LinkedIn and GitHub |

## Built with

- **HTML & CSS**: responsive layout using CSS Grid and Flexbox, with a shared stylesheet and one stylesheet per page
- **Java 17 & Spring Boot**: serves the site as a web application
- **Docker**: packages the app for deployment
- **Render**: hosts the live site

## Project structure

```
src/main/resources/
├── application.properties    # Server settings (port)
└── static/                   # The website itself
    ├── index.html            # Home
    ├── skills.html
    ├── projects.html
    ├── resume.html
    ├── contact.html
    ├── styles.css            # Shared styles and color palette
    ├── *.css                 # Page-specific styles
    └── images and resume files
Dockerfile                    # Builds and runs the app for Render
```

## Running it locally

**With Maven** (requires Java 17 or newer):

```bash
./mvnw spring-boot:run
```

**With Docker:**

```bash
docker build -t portfolio .
docker run -p 8081:8081 portfolio
```

Then open <http://localhost:8081>.

You can also open `src/main/resources/static/index.html` directly in a browser to preview the pages without running the server.

## Updating the resume

Replace `Resume_JoralisAponte.png` and `Resume_JoralisAponte.pdf` in `src/main/resources/static/` with new files of the same name, then commit and push. Render redeploys automatically.

## Credits

Contact icons belong to their respective brands (Gmail, Outlook, LinkedIn, GitHub).

---

© 2026 Joralis Aponte Rivera
