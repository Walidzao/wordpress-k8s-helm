# WordPress Helm Chart

A production-ready Helm chart for deploying WordPress with MySQL on Kubernetes.

## Features

- WordPress 6.4.2 with MySQL 8.0
- Persistent storage for both WordPress and MySQL
- Configurable resource limits and requests
- Health checks (liveness and readiness probes)
- Ingress support with optional TLS
- Security contexts for non-root containers
- Flexible configuration via values.yaml

## Prerequisites

- Kubernetes 1.19+
- Helm 3.0+
- PV provisioner support in the underlying infrastructure
- Ingress controller (if ingress is enabled)

## Installation

### Quick Start

```bash
helm install my-wordpress ./wordpress
```

### Custom Installation

```bash
helm install my-wordpress ./wordpress \
  --set mysql.secrets.rootPassword=myRootPass \
  --set mysql.secrets.password=myUserPass \
  --set ingress.host=myblog.example.com
```

### Install from values file

```bash
helm install my-wordpress ./wordpress -f custom-values.yaml
```

## Configuration

### MySQL Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| `mysql.image.repository` | MySQL image repository | `mysql` |
| `mysql.image.tag` | MySQL image tag | `8.0` |
| `mysql.replicas` | Number of MySQL replicas | `1` |
| `mysql.storage.size` | MySQL PVC size | `1Gi` |
| `mysql.storage.storageClassName` | MySQL storage class | `standard` |
| `mysql.secrets.rootPassword` | MySQL root password | `rootpassword123` |
| `mysql.secrets.database` | MySQL database name | `wordpress` |
| `mysql.secrets.user` | MySQL user | `wpuser` |
| `mysql.secrets.password` | MySQL password | `wppassword123` |
| `mysql.resources.requests.memory` | MySQL memory request | `256Mi` |
| `mysql.resources.requests.cpu` | MySQL CPU request | `250m` |
| `mysql.resources.limits.memory` | MySQL memory limit | `512Mi` |
| `mysql.resources.limits.cpu` | MySQL CPU limit | `500m` |

### WordPress Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| `wordpress.image.repository` | WordPress image repository | `wordpress` |
| `wordpress.image.tag` | WordPress image tag | `6.4.2` |
| `wordpress.replicas` | Number of WordPress replicas | `1` |
| `wordpress.storage.size` | WordPress PVC size | `3Gi` |
| `wordpress.storage.storageClassName` | WordPress storage class | `standard` |
| `wordpress.service.type` | WordPress service type | `ClusterIP` |
| `wordpress.service.port` | WordPress service port | `80` |
| `wordpress.resources.requests.memory` | WordPress memory request | `256Mi` |
| `wordpress.resources.requests.cpu` | WordPress CPU request | `250m` |
| `wordpress.resources.limits.memory` | WordPress memory limit | `512Mi` |
| `wordpress.resources.limits.cpu` | WordPress CPU limit | `500m` |

### Ingress Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| `ingress.enabled` | Enable ingress | `true` |
| `ingress.className` | Ingress class name | `nginx` |
| `ingress.host` | Ingress hostname | `wordpress.wzops.de` |
| `ingress.annotations` | Ingress annotations | `{}` |
| `ingress.tls.enabled` | Enable TLS | `false` |
| `ingress.tls.secretName` | TLS secret name | `wordpress-tls` |

## Upgrading

```bash
helm upgrade my-wordpress ./wordpress
```

## Uninstalling

```bash
helm uninstall my-wordpress
```

**Note:** This will not delete the PVCs. To delete them:

```bash
kubectl delete pvc -l app.kubernetes.io/instance=my-wordpress
```

## Security Considerations

- Change default passwords in production
- Enable TLS for ingress
- Use secrets management solutions (e.g., External Secrets Operator)
- Review and adjust security contexts as needed
- Regularly update image tags to patch vulnerabilities

## Troubleshooting

### Check pod status
```bash
kubectl get pods -l app.kubernetes.io/instance=my-wordpress
```

### View logs
```bash
kubectl logs -l app.kubernetes.io/instance=my-wordpress,app.kubernetes.io/component=frontend
kubectl logs -l app.kubernetes.io/instance=my-wordpress,app.kubernetes.io/component=database
```

### Describe resources
```bash
kubectl describe deployment -l app.kubernetes.io/instance=my-wordpress
```

## License

This Helm chart is open source and available under the MIT License.
