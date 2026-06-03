pipeline {
    agent any

    stages {

        stage('scm checkout') {
            steps {
    
                
                checkout scmGit(branches: [[name: '*/master']], extensions: [], userRemoteConfigs: [[url: 'https://github.com/Paresh-G/terraform-jenkins.git']])
            }
        }

        stage('Terraform Init') {
            steps {
                    dir('simple-ec2-with-remote-backend') {
                       sh 'terraform init'
                }
            }
        }

        stage('Terraform Format') {
            steps {
                dir('simple-ec2-with-remote-backend') {
                    sh 'terraform fmt'
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir('simple-ec2-with-remote-backend') {
                    sh 'terraform plan'
                }
            }
        }

        stage('Manual Approval') {
            steps {
                input message: 'Do you want to apply the Terraform changes?',
                      ok: 'Apply'
            }
        }

        stage('Terraform Apply') {
            steps {
                dir('simple-ec2-with-remote-backend') {
                    sh 'terraform apply -auto-approve'
                }
            }
        }
    }
}
