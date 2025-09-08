pipeline {
    agent any

    stages {
        stage('Checkout Code') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/<your-username>/shalini-bakes.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    sh 'docker build -t shalini-bakes:latest .'
                }
            }
        }

        stage('Run Docker Container') {
            steps {
                script {
                    // Stop old container if running
                    sh 'docker stop shalini-bakes-container || true && docker rm shalini-bakes-container || true'
                    // Run new container
                    sh 'docker run -d -p 8080:80 --name shalini-bakes-container shalini-bakes:latest'
                }
            }
        }
    }
}
