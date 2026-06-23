pipeline {
    agent any

    environment {
        AWS_ACCESS_KEY_ID     = credentials('aws-access-key')
        AWS_SECRET_ACCESS_KEY = credentials('aws-secret-key')
        AWS_DEFAULT_REGION    = 'ap-south-1'
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Pulling Terraform code from GitHub...'
                checkout scm
            }
        }

        stage('Terraform Init') {
            steps {
                echo 'Initializing Terraform...'
                sh 'terraform init'
            }
        }

        stage('Terraform Plan') {
            steps {
                echo 'Planning infrastructure changes...'
                sh 'terraform plan'
            }
        }

        stage('Terraform Apply') {
            steps {
                echo 'Creating AWS infrastructure...'
                sh 'terraform apply -auto-approve'
            }
        }
    }

    post {
        success {
            echo 'Infrastructure created successfully!'
        }
        failure {
            echo 'Infrastructure creation failed - check logs!'
        }
    }
}