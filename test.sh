#!/bin/bash
#set -e
echo "Test du service PHP via Nginx..."
URL="http://$(minikube ip):30000"
echo "$URL"
OUTPUT="result.json"

for i in {1..3}; do
    curl -s -X POST -d "task=Tache_$i" $URL/send_task.php > /dev/null
done

sleep 5
kubectl logs -n microdemo -l app=node-worker > logs.txt

SUCCESS=$(grep -c "✅" logs.txt)
echo "{\"taches_envoyees\": 3, \"taches_reussies\": $SUCCESS}" | tee $OUTPUT