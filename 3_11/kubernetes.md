# Kubernetes architecture

```mermaid
flowchart TB
  pc[Your computer: kubectl] -->|deployment instructions| api
  internet[Internet client] -->|HTTP| ingress
  subgraph cluster[Kubernetes Cluster]
    api[API server and controllers]
    ingress[Ingress controller]
    web[Web Service]
    game[Game Service]
    ingress --> web
    ingress --> game
    subgraph node1[Host machine 1]
      wp[Web Pod: web Container]
    end
    subgraph node2[Host machine 2]
      gp[Game Pod: game Container]
    end
    subgraph node3[Host machine 3]
      db[Database Pod: postgres Container]
      vol[Persistent Volume]
      db --> vol
    end
    api -.-> wp
    api -.-> gp
    api -.-> db
    web --> wp
    game --> gp
  end
```

The API server receives deployment requests from kubectl. Controllers reconcile
the desired state, and the scheduler assigns pods to hosts. The ingress
controller routes HTTP traffic through Services to the application pods.
The database pod stores its data on a persistent volume.
