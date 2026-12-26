pipeline {
    agent any

    options {
        disableConcurrentBuilds()
        timeout(time: 15, unit: 'MINUTES')
    }

    environment {
        IMAGE = 'inventory-api'
        CONTAINER = 'inventory-api'
    }

    stages {
        stage('Install Dependencies') {
            steps { sh 'npm ci' }
        }

        // If this stage fails, Jenkins skips Build and Deploy.
        stage('Test') {
            steps { sh 'npm test' }
        }

        stage('Build Docker Image') {
            steps { sh 'docker build -t "$IMAGE:$BUILD_NUMBER" -t "$IMAGE:latest" .' }
        }

        stage('Deploy') {
            steps {
                sh '''
                    docker rm -f "$CONTAINER" || true
                    docker run -d --name "$CONTAINER" --restart unless-stopped \
                        -p 3000:3000 "$IMAGE:$BUILD_NUMBER"
                '''
            }
        }

        stage('Verify') {
            steps {
                sh 'curl -fsS --retry 10 --retry-delay 2 --retry-all-errors http://localhost:3000/health'
            }
        }
    }

    post {
        success { echo 'Deployment successful' }
        failure { echo 'Pipeline failed. Check which stage is red.' }
    }
}
