docker build -t stephengrider/multi-client:latest -t stephengrider/multi-client:$SHA -f ./client/Dockerfile ./client
docker build -t stephengrider/multi-server:latest -t stephengrider/multi-server:$SHA -f ./server/Dockerfile ./server
docker build -t stephengrider/multi-worker:latest -t stephengrider/multi-worker:$SHA -f ./worker/Dockerfile ./worker
docker build -t stephengrider/multi-nginx:latest -t stephengrider/multi-nginx:$SHA -f ./nginx/Dockerfile ./nginx    
docker build -t stephengrider/multi-postgres:latest -t stephengrider/multi-postgres:$SHA -f ./postgres/Dockerfile ./postgres
docker push stephengrider/multi-client:latest
docker push stephengrider/multi-server:latest
docker push stephengrider/multi-worker:latest
docker push stephengrider/multi-nginx:latest
docker push stephengrider/multi-postgres:latest
docker push stephengrider/multi-client:$SHA
docker push stephengrider/multi-server:$SHA
docker push stephengrider/multi-worker:$SHA
docker push stephengrider/multi-nginx:$SHA
docker push stephengrider/multi-postgres:$SHA
kubectl apply -f k8s
kubectl set image deployments/client-deployment client=stephengrider/multi-client:$SHA
kubectl set image deployments/server-deployment server=stephengrider/multi-server:$SHA
kubectl set image deployments/worker-deployment worker=stephengrider/multi-work er:$SHA
kubectl set image deployments/nginx-deployment nginx=stephengrider/multi-nginx:$SHA
kubectl set image deployments/postgres-deployment postgres=stephengrider/multi-postgres:$SHA