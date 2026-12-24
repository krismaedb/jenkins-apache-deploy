# Jenkins CI/CD: GitHub to Apache

A Jenkins job that pulls a website from GitHub and deploys it to an Apache web server on Ubuntu.

```
GitHub repo  ->  Jenkins job  ->  deploy.sh  ->  Apache (/var/www/html)
```

Based on a team lab for the Network and Systems Administration Diploma at MITT, where I was the lead for implementation.

## What it covers

- Installing Jenkins (Java 17 or 21), Git and Apache on Ubuntu
- Connecting Jenkins to GitHub with a personal access token kept in the Jenkins credential store
- A Freestyle job with manual builds or SCM polling
- A deploy script that stops on errors and verifies the result

## Setup

1. Install the packages (Jenkins comes from its [official apt repository](https://www.jenkins.io/doc/book/installing/linux/)):

   ```bash
   sudo apt update
   sudo apt install openjdk-17-jdk git apache2 jenkins
   ```

2. Let the `jenkins` user write to the web root. No sudo rights are needed:

   ```bash
   sudo chown -R jenkins:jenkins /var/www/html
   ```

3. In Jenkins, create a **Freestyle project**:
   - **Source Code Management:** Git, this repository, branch `*/main`
   - **Credentials:** GitHub token from the credential store (private repositories only)
   - **Build Triggers:** Poll SCM, `H/5 * * * *` (optional)
   - **Build Steps:** Execute shell, `bash deploy.sh`

4. Click **Build Now**, then open `http://<server-ip>`.

## Troubleshooting

| Problem | Fix |
| --- | --- |
| `Authentication failed` | The token is expired or lacks access to the repository. Create a new one and update the Jenkins credential |
| `no write access to /var/www/html` | Repeat step 2 |
| Jenkins does not start | Check `java -version`. Jenkins needs 17 or newer |
| Old page still shows | Clear the browser cache, then check the build's Console Output |
