ipipeline {
    agent any

    environment {
        DATA_DIR = "${WORKSPACE}/data"
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        stage('Setup') {
            steps {
                sh 'python3 -m venv venv'
                sh 'venv/bin/pip install -r requirements.txt pytest'
            }
        }
        stage('Test') {
            steps {
                sh 'venv/bin/pytest'
            }
        }
        stage('Deploy') {
            steps {
                sh 'pkill -f "[f]lask --app app run" || true'
                sh 'JENKINS_NODE_COOKIE=dontKillMe nohup venv/bin/flask --app app run --host 0.0.0.0 --port 5001 > flask.log 2>&1 &'
            }
        }
        stage('Verify') {
            steps {
                sh 'sleep 5'
                sh 'curl -f http://localhost:5001'
                sh 'echo "Build $BUILD_NUMBER" > version.txt'
                archiveArtifacts artifacts: 'app.py, requirements.txt, test_app.py, version.txt'
            }
        }
    }
}

