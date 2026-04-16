echo "Loading environment variables..."
export $(cat .env | xargs)

echo "Generating livekit.yaml..."
envsubst < livekit.yaml.template > livekit.yaml

echo "Starting Docker containers..."
docker compose down
docker compose up -d

echo "✅ LiveKit started successfully!"