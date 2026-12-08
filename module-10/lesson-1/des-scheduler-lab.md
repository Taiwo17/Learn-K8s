Name:             scheduler-web-77b8999b4d-cthg2
Namespace:        scheduler-lab
Priority:         0
Service Account:  default
Node:             network-policy-lab-control-plane/172.18.0.4
Start Time:       Sat, 28 Nov 2026 14:06:58 +0100
Labels:           app=scheduler-web
                  pod-template-hash=77b8999b4d
Annotations:      cni.projectcalico.org/containerID: 6bdd05f5fc76e5a0275d519450964215b933287cdfd2b6494f502054fe127d64
                  cni.projectcalico.org/podIP: 192.168.116.131/32
                  cni.projectcalico.org/podIPs: 192.168.116.131/32
Status:           Running
IP:               192.168.116.131
IPs:
  IP:           192.168.116.131
Controlled By:  ReplicaSet/scheduler-web-77b8999b4d
Containers:
  nginx:
    Container ID:   containerd://4cd91993ece2473a85481dcdafe3ad209994acb2eb132895c7b949fb36d0ebba
    Image:          nginx:1.27-alpine
    Image ID:       docker.io/library/nginx@sha256:65645c7bb6a0661892a8b03b89d0743208a18dd2f3f17a54ef4b76fb8e2f2a10
    Port:           80/TCP (http)
    Host Port:      0/TCP (http)
    State:          Running
      Started:      Sat, 28 Nov 2026 14:07:08 +0100
    Ready:          True
    Restart Count:  0
    Limits:
      cpu:     300m
      memory:  128Mi
    Requests:
      cpu:        100m
      memory:     64Mi
    Environment:  <none>
    Mounts:
      /var/run/secrets/kubernetes.io/serviceaccount from kube-api-access-r86jl (ro)
Conditions:
  Type                        Status
  PodReadyToStartContainers   True 
  Initialized                 True 
  Ready                       True 
  ContainersReady             True 
  PodScheduled                True 
Volumes:
  kube-api-access-r86jl:
    Type:                    Projected (a volume that contains injected data from multiple sources)
    TokenExpirationSeconds:  3607
    ConfigMapName:           kube-root-ca.crt
    Optional:                false
    DownwardAPI:             true
QoS Class:                   Burstable
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
                             node.kubernetes.io/unreachable:NoExecute op=Exists for 300s
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  86s   default-scheduler  Successfully assigned scheduler-lab/scheduler-web-77b8999b4d-cthg2 to network-policy-lab-control-plane
  Normal  Pulled     76s   kubelet            spec.containers{nginx}: Container image "nginx:1.27-alpine" already present on machine and can be accessed by the pod
  Normal  Created    76s   kubelet            spec.containers{nginx}: Container created
  Normal  Started    76s   kubelet            spec.containers{nginx}: Container started
