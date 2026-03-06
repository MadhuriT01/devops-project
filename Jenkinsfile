pipeline {
    agent any

    stages {

        stage('Build Frontend Image') {
            steps {
                sh 'docker build -t myfrontend ./frontend'
            }
        }

        stage('Run Frontend Container') {
            steps {
                sh 'docker run -d -p 80:80 myfrontend'
            }
        }

        stage('Run MySQL Database') {
            steps {
                sh '''
                docker run -d \
                --name mysql-db \
                -e MYSQL_ROOT_PASSWORD=root \
                -e MYSQL_DATABASE=company \
                -p 3306:3306 \
                mysql:8
                '''
            }
        }

    }
}