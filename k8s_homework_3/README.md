# WordPress + MySQL on Kubernetes

Kubernetes manifests for the [awesome-compose `wordpress-mysql`](https://github.com/docker/awesome-compose/tree/master/wordpress-mysql) application (UI + backend database), converted from Docker Compose.

## Resources

| File | Object | Purpose |
|---|---|---|
| `app-deployment.yaml` | Deployment `wordpress-mysql-app` | WordPress (UI) |
| `app-service.yaml` | Service `wordpress-mysql-app-service` (LoadBalancer, port 80) | External access to WordPress |
| `mysql-statefulset.yaml` | StatefulSet `mysql` (MySQL 8.4) | Database; gets its own 100Mi volume via `volumeClaimTemplates` |
| `mysql-service.yaml` | Service `mysql-service` (ClusterIP, port 3306) | Internal access to MySQL; WordPress connects to it by this DNS name |
| `configmap.yaml` | ConfigMap `test-app-configmap` | Non-sensitive config: DB host and DB name |
| `secret.yaml` | Secret `test-app-secret` | DB credentials |

## Compose → Kubernetes

| Docker Compose | Kubernetes |
|---|---|
| `wordpress` service | Deployment + LoadBalancer Service |
| `db` service | StatefulSet + internal Service |
| `db_data` volume | PersistentVolumeClaim from `volumeClaimTemplates` |
| `environment:` values | ConfigMap (host, DB name) + Secret (user, passwords) |
| `ports: 80:80` | LoadBalancer Service, port 80 |

MySQL 8.4 is used instead of MariaDB from the original Compose file; WordPress supports both.

## Deploy (Minikube)

```bash
kubectl apply -f .
kubectl get pods,svc,secrets,configmaps,pvc
minikube tunnel          # keep running; may ask for a password because port 80 is privileged
```

Open http://localhost/ and complete the WordPress setup.

## Clean up

```bash
kubectl delete -f .
kubectl delete pvc wordpress-mysql-data-mysql-0   # StatefulSet volumes are not deleted automatically
```

> Secret values are demo credentials. Base64 is encoding, not encryption: in production, secrets should come from a secret manager, not from the repository.
