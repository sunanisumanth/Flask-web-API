pipeline {
  agent any
  environment {
    DOCKER_REPO = "sumanthiton/devops-demo"
    IMAGE_TAG   = "${env.BRANCH_NAME}-${env.BUILD_NUMBER}"
    FULL_IMAGE  = "${DOCKER_REPO}:${IMAGE_TAG}"
  }
  options { ansiColor('xterm'); timestamps() }
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }

    stage('Set up Python & Test') {
      steps {
        sh '''
          python3 -m venv .venv
          . .venv/bin/activate
          pip install --no-cache-dir -r app/requirements.txt
          pytest -q --junitxml=pytest-report.xml
        '''
      }
      post {
        always { junit allowEmptyResults: true, testResults: 'pytest-report.xml' }
      }
    }

    stage('Build Docker Image') {
      steps {
        sh '''
          docker build -t ${DOCKER_REPO}:latest -t ${FULL_IMAGE} .
        '''
      }
    }

    stage('Push Image') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', usernameVariable: 'USER', passwordVariable: 'PASS')]) {
          sh '''
            echo "$PASS" | docker login -u "$USER" --password-stdin
            docker push ${FULL_IMAGE}
            docker push ${DOCKER_REPO}:latest
          '''
        }
      }
    }

    stage('Deploy to Kubernetes') {
      steps {
        withKubeConfig([credentialsId: 'kubeconfig-dev']) {
          sh '''
            kubectl apply -f k8s/namespace.yaml || true
            kubectl -n devops-demo apply -f k8s/deployment.yaml
            kubectl -n devops-demo apply -f k8s/service.yaml
            kubectl -n devops-demo set image deployment/devops-demo devops-demo=${FULL_IMAGE} --record
            kubectl -n devops-demo rollout status deployment/devops-demo
          '''
        }
      }
    }
  }
  post {
    success {
      echo "✅ Deployed ${FULL_IMAGE} to namespace devops-demo"
    }
  }
}
