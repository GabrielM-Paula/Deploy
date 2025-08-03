echo "Criando as imagens..."

docker build -t gabrielpaula/projeto-backend:1.0 backend/.
docker build -t gabrielpaula/projeto-database:1.0 database/.

echo "Realizando o push das imagens..."

docker push gabrielpaula/projeto-backend:1.0
docker push gabrielpaula/projeto-database:1.0

echo "Criando serviços no cluster kubernetes..."

kubectl apply -f ./services.yml

echo "Criando os deployments......"

kubectl apply -f ./deployment.yml