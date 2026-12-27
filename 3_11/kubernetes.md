# Kubernetes architecture

```mermaid
flowchart TB
  pc["Your computer: kubectl"]
  client["Internet client"]
  subgraph cluster["Kubernetes Cluster"]
    api["API server"]
    controllers["Controllers"]
    scheduler["Scheduler"]
    ingress["Ingress controller"]
    web["Web Service"]
    game["Game Service"]
    dbsvc["Database Service"]
    subgraph host1["Host machine 1"]
      subgraph webpod["Web Pod"]
        webcontainer["Web Container"]
      end
    end
    subgraph host2["Host machine 2"]
      subgraph gamepod["Game Pod"]
        gamecontainer["Game Container"]
      end
    end
    subgraph host3["Host machine 3"]
      subgraph dbpod["Database Pod"]
        dbcontainer["PostgreSQL Container"]
      end
      volume["Persistent Volume"]
    end
    api -.-> controllers
    api -.-> scheduler
    scheduler -.-> webpod
    scheduler -.-> gamepod
    scheduler -.-> dbpod
    ingress -->|HTTP web route| web
    ingress -->|HTTP game route| game
    web --> webcontainer
    game --> gamecontainer
    gamecontainer --> dbsvc
    dbsvc --> dbcontainer
    dbcontainer --> volume
  end
  pc -->|deployment instructions| api
  client -->|HTTP| ingress
```

kubectl sends deployment requests to the API server. Controllers reconcile
the desired state and the scheduler assigns pods to hosts. The ingress
controller routes incoming HTTP requests to the appropriate Service.
Services direct traffic to containers in pods. The database stores its data
on a persistent volume.
