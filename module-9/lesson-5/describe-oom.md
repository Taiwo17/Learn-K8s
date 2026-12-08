Name:             oom-demo
Namespace:        node-pressure-lab
Priority:         0
Service Account:  default
Node:             network-policy-lab-control-plane/172.18.0.4
Start Time:       Sat, 28 Nov 2026 08:50:49 +0100
Labels:           <none>
Annotations:      cni.projectcalico.org/containerID: ff1cd3c65a68a7c858d2287e16bc989c6e97406ca976f666cf46a5b5382fd629
                  cni.projectcalico.org/podIP: 192.168.116.135/32
                  cni.projectcalico.org/podIPs: 192.168.116.135/32
Status:           Running
IP:               192.168.116.135
IPs:
  IP:  192.168.116.135
Containers:
  memory-eater:
    Container ID:  containerd://6c28a7bc8a21de1a8909f21ff50b582c5fcd045319fd2358ffa5ceae35174cab
    Image:         python:3.12-alpine
    Image ID:      docker.io/library/python@sha256:c5ba3deef00c7758561a0f03c26f44f10589263d40e732b8748e0d1f38f6dd89
    Port:          <none>
    Host Port:     <none>
    Command:
      python
      -c
      import time
      blocks = []
      while True:
        blocks.append(bytearray(10 * 1024 * 1024))
        print(f"Allocated approximately {len(blocks) * 10} MiB", flush=True)
        time.sleep(0.2)
      
    State:          Terminated
      Reason:       OOMKilled
      Exit Code:    137
      Started:      Sat, 28 Nov 2026 08:51:56 +0100
      Finished:     Sat, 28 Nov 2026 08:51:58 +0100
    Last State:     Terminated
      Reason:       OOMKilled
      Exit Code:    137
      Started:      Sat, 28 Nov 2026 08:51:30 +0100
      Finished:     Sat, 28 Nov 2026 08:51:32 +0100
    Ready:          False
    Restart Count:  3
    Limits:
      memory:  64Mi
    Requests:
      memory:     32Mi
    Environment:  <none>
    Mounts:
      /var/run/secrets/kubernetes.io/serviceaccount from kube-api-access-rgwkw (ro)
Conditions:
  Type                        Status
  PodReadyToStartContainers   True 
  Initialized                 True 
  Ready                       False 
  ContainersReady             False 
  PodScheduled                True 
Volumes:
  kube-api-access-rgwkw:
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
  Type     Reason     Age                From               Message
  ----     ------     ----               ----               -------
  Normal   Scheduled  103s               default-scheduler  Successfully assigned node-pressure-lab/oom-demo to network-policy-lab-control-plane
  Normal   Pulling    98s                kubelet            spec.containers{memory-eater}: Pulling image "python:3.12-alpine"
  Normal   Pulled     82s                kubelet            spec.containers{memory-eater}: Successfully pulled image "python:3.12-alpine" in 15.872s (15.872s including waiting). Image size: 18062755 bytes.
  Normal   Created    36s (x4 over 82s)  kubelet            spec.containers{memory-eater}: Container created
  Normal   Started    36s (x4 over 82s)  kubelet            spec.containers{memory-eater}: Container started
  Normal   Pulled     36s (x3 over 78s)  kubelet            spec.containers{memory-eater}: Container image "python:3.12-alpine" already present on machine and can be accessed by the pod
  Warning  BackOff    33s (x3 over 75s)  kubelet            spec.containers{memory-eater}: Back-off restarting failed container memory-eater in pod oom-demo_node-pressure-lab(614f4df6-9c5d-461a-a5f0-13cfecedfffb)
