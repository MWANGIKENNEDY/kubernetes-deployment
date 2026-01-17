docker compose up app

docker compose build app

kubectl apply -f app-k8s-production.yaml

kubectl logs -f express-app-6c45c8dd99-nn6ld --timestamps

kubectl logs -f deployment/express-app --timestamps 

 kubectl delete -f app-k8s-production.yaml