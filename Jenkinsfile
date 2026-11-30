pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                checkout scm
                echo 'GitHub checkout successful!'
            }
        }

        stage('Maven Build') {
            steps {
                bat '"C:\\Program Files\\Apache\\Maven\\apache-maven-3.10.2\\bin\\mvn.cmd" clean package'
            }
        }

        stage('Docker Build') {
            steps {
                bat '"C:\\Users\\ranji\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" build -t end-to-end-devops-app:v3 .'
            }
        }

        stage('Docker Run') {
            steps {
                bat '"C:\\Users\\ranji\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" run --rm end-to-end-devops-app:v3'
            }
        }
    }

    post {
        success {
            echo 'CI/CD PIPELINE SUCCESS!'
        }

        failure {
            echo 'PIPELINE FAILED - Check Console Output'
        }
    }
}