# DevOps Demo Project

A small **Flask API** deployed to **Kubernetes** using **Docker** and automated with **Jenkins**.

## Manual steps
```bash
make venv test
make docker-build TAG=manual
make docker-push TAG=manual
./scripts/deploy_k8s.sh devops-demo sumanthiton/devops-demo:manual
```

## Jenkins setup
- Create credentials:
  - `dockerhub-creds` → Docker Hub username/password
  - `kubeconfig-dev` → kubeconfig file
- Run the pipeline → it builds, pushes, and deploys automatically 🎯
