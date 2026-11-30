pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                checkout scm
                echo 'GitHub code downloaded successfully!'
            }
        }

        stage('Build') {
            steps {
                bat '"C:\\Program Files\\Apache\\Maven\\apache-maven-3.10.2\\bin\\mvn.cmd" clean package'
            }
        }
    }

    post {
        success {
            archiveArtifacts artifacts: 'target/*.jar'
            echo 'BUILD SUCCESS!'
        }
        failure {
            echo 'BUILD FAILED!'
        }
    }
}