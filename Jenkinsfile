pipeline {
    agent any

    stages {
        stage('Clone Repository') {
            steps {
                git branch: 'main', url: 'https://github.com/Hem4nth7/node-docker-app.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    docker.build('node-js-sample')
                }
            }
        }

        stage('Run Docker Container') {
            steps {
                script {
                    sh 'docker stop my-node-app || true'
                    sh 'docker rm my-node-app || true'
                    sh 'docker run -d -p 5000:5000 --name my-node-app node-js-sample'
                }
            }
        }
    }
}
