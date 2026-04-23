# DevOps Project - Week 1

A beginner-friendly learning project designed to introduce fundamental DevOps concepts through hands-on practice with deployment automation and web application basics.

---

## Overview

This project is part of a DevOps learning curriculum (Week 1) that combines simple web development with deployment automation. It demonstrates how DevOps practices streamline the process of packaging and deploying applications to servers. Perfect for anyone starting their journey into DevOps engineering.

---

## Learning Objectives

By completing this project, you will understand:

- **Deployment Automation**: How shell scripts can automate repetitive deployment tasks
- **Infrastructure Basics**: The fundamentals of deploying applications to servers
- **Version Control & Documentation**: Why proper documentation matters for DevOps projects
- **Shell Scripting**: Writing basic bash scripts for system administration tasks
- **Web Application Fundamentals**: How simple web applications are structured and served

---

## Prerequisites

Before running this project, ensure you have:

- **Bash Shell**: Available on macOS, Linux, and Windows (WSL)
- **Basic Command Line Knowledge**: Comfortable navigating directories and executing commands
- **Text Editor or IDE**: To view and edit HTML and bash script files (VS Code recommended)
- **Git** (optional): For version control and cloning repositories

---

## Project Structure

```
devops-app/
├── README.md           # Project documentation (this file)
├── deploy.sh           # Bash script that automates deployment
└── index.html          # Simple web application
```

### File Descriptions

| File | Purpose |
|------|---------|
| `deploy.sh` | Automated deployment script that prepares and deploys the application. Demonstrates basic automation concepts. |
| `index.html` | A simple HTML web application that serves as the deployable artifact in this learning project. |
| `README.md` | Complete project documentation including setup, usage, and learning resources. |

---

## Quick Start

Follow these steps to deploy the application:

### 1. Clone or Download the Repository

```bash
# If using Git
git clone <repository-url>
cd devops-app

# Or navigate to the project directory if already downloaded
cd path/to/devops-app
```

### 2. Make the Deployment Script Executable

```bash
chmod +x deploy.sh
```

### 3. Run the Deployment Script

```bash
./deploy.sh
```

### Expected Output

```
Deploying the application...
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DevOps Project1</title>
</head>
<body>
    <h1>Learning DevOps</h1>
    <p>This is my first DevOps project.</p>
</body>
</html>
Application deployed successfully!
```

---

## How It Works

The `deploy.sh` script demonstrates a basic deployment pipeline:

1. **Initialization**: Outputs a deployment message to indicate the process has started
2. **Simulation**: Uses a brief pause (`sleep 2`) to simulate deployment processing time
3. **Artifact Verification**: Reads and outputs the HTML file to verify the application
4. **Completion**: Confirms successful deployment with a completion message

This simple automation represents the core principle of DevOps: **automating repetitive tasks to ensure consistency and reduce human error**.

### Script Breakdown

```bash
#!/bin/bash                           # Specifies bash as the interpreter
echo "Deploying the application..."   # Outputs status message
sleep 2                               # Simulates deployment time
cat index.html                        # Displays the application file
echo "Application deployed successfully!" # Confirms completion
```

---

## Technologies Used

- **Bash**: Unix shell and command language for scripting
- **HTML**: Markup language for creating the web application
- **Unix/Linux**: Operating system concepts and command-line tools

---

## Next Steps & Enhancements

To extend your learning, consider these improvements:

### Beginner Enhancements
- Add error handling to the script (check if `index.html` exists before deploying)
- Create additional HTML pages and update the script to deploy multiple files
- Add a timestamp to deployment logs for tracking purposes

### Intermediate Enhancements
- Implement a rollback feature to revert to previous deployments
- Add configuration file support (e.g., environment variables for deployment paths)
- Create a health check function to verify the application after deployment

### Advanced Enhancements
- Containerize the application using Docker
- Set up a CI/CD pipeline with GitHub Actions or Jenkins
- Deploy to cloud platforms (AWS, Azure, Google Cloud)
- Implement monitoring and logging

### Learning Resources
- [Linux Foundation DevOps Course](https://www.linux.com/)
- [Bash Scripting Guide](https://www.gnu.org/software/bash/manual/)
- [DevOps Best Practices](https://www.atlassian.com/devops)

---

## Troubleshooting

### Issue: "Permission denied" when running `./deploy.sh`

**Solution**: Make the script executable with:
```bash
chmod +x deploy.sh
```

### Issue: Script not found or command not recognized

**Solution**: Ensure you're in the correct directory containing `deploy.sh`:
```bash
pwd  # Check current directory
ls   # List files to verify deploy.sh exists
```

---

## License

This project is provided as an educational resource. You're free to use, modify, and distribute this code for learning purposes.

---

## Author

Created as part of the CloudDevEng DevOps Week 1 curriculum.

**Questions or Feedback?** Feel free to reach out or create an issue in the repository.

---

**Happy Learning! 🚀**
