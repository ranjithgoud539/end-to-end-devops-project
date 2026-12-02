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
                bat '"C:\\Users\\ranji\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" build -t ranjit08/end-to-end-devops-app:v3 .'
            }
        }

        stage('Docker Run') {
            steps {
                bat '"C:\\Users\\ranji\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" run --rm ranjit08/end-to-end-devops-app:v3'
            }
        }

        stage('Docker Hub Push') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-credentials',
                    usernameVariable: 'DOCKERHUB_USER',
                    passwordVariable: 'DOCKERHUB_TOKEN'
                )]) {

                    powershell '''
                        $docker = "C:\\Users\\ranji\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe"

                        $env:DOCKERHUB_TOKEN | & $docker login --username $env:DOCKERHUB_USER --password-stdin

                        if ($LASTEXITCODE -ne 0) {
                            exit 1
                        }

                        & $docker tag ranjit08/end-to-end-devops-app:v3 ranjit08/end-to-end-devops-app:latest

                        & $docker push ranjit08/end-to-end-devops-app:v3

                        if ($LASTEXITCODE -ne 0) {
                            exit 1
                        }

                        & $docker push ranjit08/end-to-end-devops-app:latest

                        if ($LASTEXITCODE -ne 0) {
                            exit 1
                        }

                        & $docker logout
                    '''
                }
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