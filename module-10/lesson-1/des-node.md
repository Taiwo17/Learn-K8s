Name:               network-policy-lab-control-plane
Roles:              control-plane
Labels:             beta.kubernetes.io/arch=amd64
                    beta.kubernetes.io/os=linux
                    kubernetes.io/arch=amd64
                    kubernetes.io/hostname=network-policy-lab-control-plane
                    kubernetes.io/os=linux
                    node-role.kubernetes.io/control-plane=
Annotations:        csi.volume.kubernetes.io/nodeid: {"csi.tigera.io":"network-policy-lab-control-plane"}
                    node.alpha.kubernetes.io/ttl: 0
                    projectcalico.org/IPv4Address: 172.18.0.4/16
                    projectcalico.org/IPv4VXLANTunnelAddr: 192.168.116.128
                    projectcalico.org/Interfaces: [{"name":"eth0","addresses":["172.18.0.4"]}]
                    volumes.kubernetes.io/controller-managed-attach-detach: true
CreationTimestamp:  Tue, 24 Nov 2026 16:14:16 +0100
Taints:             <none>
Unschedulable:      false
Lease:
  HolderIdentity:  network-policy-lab-control-plane
  AcquireTime:     <unset>
  RenewTime:       Sat, 28 Nov 2026 14:10:33 +0100
Conditions:
  Type                 Status  LastHeartbeatTime                 LastTransitionTime                Reason                       Message
  ----                 ------  -----------------                 ------------------                ------                       -------
  NetworkUnavailable   False   Sat, 28 Nov 2026 07:06:53 +0100   Sat, 28 Nov 2026 07:06:53 +0100   CalicoIsUp                   Calico is running on this node
  MemoryPressure       False   Sat, 28 Nov 2026 14:07:06 +0100   Tue, 24 Nov 2026 16:14:13 +0100   KubeletHasSufficientMemory   kubelet has sufficient memory available
  DiskPressure         False   Sat, 28 Nov 2026 14:07:06 +0100   Tue, 24 Nov 2026 16:14:13 +0100   KubeletHasNoDiskPressure     kubelet has no disk pressure
  PIDPressure          False   Sat, 28 Nov 2026 14:07:06 +0100   Tue, 24 Nov 2026 16:14:13 +0100   KubeletHasSufficientPID      kubelet has sufficient PID available
  Ready                True    Sat, 28 Nov 2026 14:07:06 +0100   Sat, 28 Nov 2026 13:00:23 +0100   KubeletReady                 kubelet is posting ready status
Addresses:
  InternalIP:  172.18.0.4
  Hostname:    network-policy-lab-control-plane
Capacity:
  cpu:                4
  ephemeral-storage:  1081101176832
  hugepages-1Gi:      0
  hugepages-2Mi:      0
  memory:             8077904Ki
  pods:               110
Allocatable:
  cpu:                4
  ephemeral-storage:  1081101176832
  hugepages-1Gi:      0
  hugepages-2Mi:      0
  memory:             8077904Ki
  pods:               110
System Info:
  Machine ID:                 8e5e618a07764fbba473fd1e3b72dab4
  System UUID:                8e5e618a07764fbba473fd1e3b72dab4
  Boot ID:                    8d73a272-30c4-4b2a-a199-41f4ba132db8
  Kernel Version:             6.18.54.1-microsoft-standard-WSL2
  OS Image:                   Debian GNU/Linux 13 (trixie)
  Operating System:           linux
  Architecture:               amd64
  Container Runtime Version:  containerd://2.3.4
  Kubelet Version:            v1.37.0
PodCIDR:                      192.168.0.0/24
PodCIDRs:                     192.168.0.0/24
ProviderID:                   kind://docker/network-policy-lab/network-policy-lab-control-plane
Non-terminated Pods:          (60 in total)
  Namespace                   Name                                                        CPU Requests  CPU Limits  Memory Requests  Memory Limits  Age
  ---------                   ----                                                        ------------  ----------  ---------------  -------------  ---
  app-config-lab              backend-85f5ff754b-rwt5m                                    50m (1%)      250m (6%)   64Mi (0%)        128Mi (1%)     44h
  app-config-lab              backend-85f5ff754b-sggbs                                    50m (1%)      250m (6%)   64Mi (0%)        128Mi (1%)     44h
  calico-system               calico-kube-controllers-7bfff7fd5d-4vc62                    0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d21h
  calico-system               calico-node-w9nww                                           0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d21h
  calico-system               calico-typha-69fc85c9cd-z2s2g                               0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d21h
  calico-system               csi-node-driver-7nsml                                       0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d21h
  config-lab                  configmap-env-demo                                          0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d6h
  config-lab                  configmap-envfrom-demo                                      0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d6h
  config-lab                  environment-demo                                            0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d6h
  config-lab                  fleetrify-api-58fbb47c5f-dfx5j                              0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d5h
  config-lab                  fleetrify-api-58fbb47c5f-q9jnz                              0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d5h
  config-lab                  fleetrify-app                                               0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d5h
  config-lab                  fleetrify-config-demo-7bd9d98b76-nmbpc                      0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d5h
  config-lab                  fleetrify-config-demo-7bd9d98b76-nx7sm                      0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d5h
  config-lab                  fleetrify-config-test                                       0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d14h
  config-lab                  fleetrify-env-pod                                           0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d20h
  config-lab                  fleetrify-envfrom-pod                                       0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d14h
  config-lab                  fleetrify-secret-env                                        0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d2h
  config-lab                  fleetrify-secret-volume                                     0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d2h
  config-lab                  fleetrify-selected-config                                   0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d5h
  config-lab                  fleetrify-volume-pod                                        0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d14h
  config-lab                  precedence-demo                                             0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d6h
  default                     resource-demo                                               100m (2%)     250m (6%)   64Mi (0%)        128Mi (1%)     20h
  envoy-gateway-system        envoy-default-eg-e41e7b31-768c8b48d7-nwk82                  110m (2%)     0 (0%)      544Mi (6%)       0 (0%)         3d5h
  envoy-gateway-system        envoy-gateway-867b7df877-qmqrq                              100m (2%)     0 (0%)      256Mi (3%)       1Gi (12%)      3d20h
  external-secrets-lab        backend-86c6c4789f-7jxqv                                    0 (0%)        0 (0%)      0 (0%)           0 (0%)         45h
  external-secrets            external-secrets-68c5b95f44-782jx                           0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d
  external-secrets            external-secrets-cert-controller-5c986cfd69-d5wzn           0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d
  external-secrets            external-secrets-webhook-74f5789fdc-l5llt                   0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d
  fleetrify                   backend-7b5cc85f76-6vntt                                    0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d21h
  fleetrify                   database-6bd8489895-2lknh                                   0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d21h
  fleetrify                   frontend-57bbdbf7c7-dffrl                                   0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d21h
  kube-system                 coredns-559f6c778d-fnpmj                                    100m (2%)     0 (0%)      70Mi (0%)        170Mi (2%)     3d21h
  kube-system                 coredns-559f6c778d-krhjd                                    100m (2%)     0 (0%)      70Mi (0%)        170Mi (2%)     3d21h
  kube-system                 etcd-network-policy-lab-control-plane                       100m (2%)     0 (0%)      100Mi (1%)       0 (0%)         2d6h
  kube-system                 kube-apiserver-network-policy-lab-control-plane             250m (6%)     0 (0%)      0 (0%)           0 (0%)         2d6h
  kube-system                 kube-controller-manager-network-policy-lab-control-plane    200m (5%)     0 (0%)      0 (0%)           0 (0%)         3d21h
  kube-system                 kube-proxy-p66kf                                            0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d21h
  kube-system                 kube-scheduler-network-policy-lab-control-plane             100m (2%)     0 (0%)      0 (0%)           0 (0%)         3d21h
  kube-system                 metrics-server-7f676bdd68-44dmx                             100m (2%)     0 (0%)      200Mi (2%)       0 (0%)         4h53m
  kube-system                 snapshot-controller-9f5b9576c-dhlrz                         0 (0%)        0 (0%)      0 (0%)           0 (0%)         20h
  kube-system                 snapshot-controller-9f5b9576c-pk2bk                         0 (0%)        0 (0%)      0 (0%)           0 (0%)         20h
  kube-system                 vpa-admission-controller-54bf55d747-5vl4x                   50m (1%)      200m (5%)   200Mi (2%)       500Mi (6%)     138m
  kube-system                 vpa-recommender-785f59768d-22rqt                            50m (1%)      200m (5%)   500Mi (6%)       1000Mi (12%)   138m
  kube-system                 vpa-updater-7d644d7885-n9j2g                                50m (1%)      200m (5%)   500Mi (6%)       1000Mi (12%)   138m
  local-path-storage          local-path-provisioner-7c7ff4f446-rxhmb                     0 (0%)        0 (0%)      0 (0%)           0 (0%)         38h
  resource-internals-lab      resource-demo-5698cd9445-2xsl8                              200m (5%)     500m (12%)  128Mi (1%)       256Mi (3%)     19h
  resource-lab                web-6946fc4648-hrpp8                                        100m (2%)     300m (7%)   64Mi (0%)        128Mi (1%)     20h
  resource-lab                web-6946fc4648-zkqlt                                        100m (2%)     300m (7%)   64Mi (0%)        128Mi (1%)     20h
  resource-management-lab     cpu-demo-5bb55ff5d8-68vvj                                   100m (2%)     500m (12%)  64Mi (0%)        256Mi (3%)     96m
  resource-management-lab     cpu-demo-5bb55ff5d8-f7p4b                                   100m (2%)     500m (12%)  64Mi (0%)        256Mi (3%)     96m
  scheduler-lab               scheduler-web-77b8999b4d-cthg2                              100m (2%)     300m (7%)   64Mi (0%)        128Mi (1%)     3m42s
  scheduler-lab               scheduler-web-77b8999b4d-jdq5z                              100m (2%)     300m (7%)   64Mi (0%)        128Mi (1%)     3m42s
  scheduler-lab               scheduler-web-77b8999b4d-pcjbh                              100m (2%)     300m (7%)   64Mi (0%)        128Mi (1%)     3m42s
  secret-lab                  fleetrify-api                                               0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d1h
  stateful-lab                storage-demo-0                                              0 (0%)        0 (0%)      0 (0%)           0 (0%)         37h
  stateful-lab                storage-demo-1                                              0 (0%)        0 (0%)      0 (0%)           0 (0%)         37h
  stateful-lab                storage-demo-2                                              0 (0%)        0 (0%)      0 (0%)           0 (0%)         37h
  storage-lab                 storage-consumer                                            0 (0%)        0 (0%)      0 (0%)           0 (0%)         40h
  tigera-operator             tigera-operator-7c96ff8686-vttmn                            0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d21h
Allocated resources:
  (Total limits may be over 100 percent, i.e., overcommitted.)
  Resource           Requests      Limits
  --------           --------      ------
  cpu                2410m (60%)   4350m (108%)
  memory             3208Mi (40%)  5656Mi (71%)
  ephemeral-storage  0 (0%)        0 (0%)
  hugepages-1Gi      0 (0%)        0 (0%)
  hugepages-2Mi      0 (0%)        0 (0%)
Events:
  Type    Reason          Age                From             Message
  ----    ------          ----               ----             -------
  Normal  RegisteredNode  77m                node-controller  Node network-policy-lab-control-plane event: Registered Node network-policy-lab-control-plane in Controller
  Normal  NodeNotReady    70m (x3 over 23h)  kubelet          Node network-policy-lab-control-plane status is now: NodeNotReady
  Normal  NodeReady       70m (x3 over 23h)  kubelet          Node network-policy-lab-control-plane status is now: NodeReady
  Normal  RegisteredNode  69m                node-controller  Node network-policy-lab-control-plane event: Registered Node network-policy-lab-control-plane in Controller
  Normal  RegisteredNode  65m                node-controller  Node network-policy-lab-control-plane event: Registered Node network-policy-lab-control-plane in Controller
  Normal  RegisteredNode  31m                node-controller  Node network-policy-lab-control-plane event: Registered Node network-policy-lab-control-plane in Controller
  Normal  RegisteredNode  30m                node-controller  Node network-policy-lab-control-plane event: Registered Node network-policy-lab-control-plane in Controller
  Normal  RegisteredNode  27m                node-controller  Node network-policy-lab-control-plane event: Registered Node network-policy-lab-control-plane in Controller
  Normal  RegisteredNode  24m                node-controller  Node network-policy-lab-control-plane event: Registered Node network-policy-lab-control-plane in Controller
  Normal  RegisteredNode  21m                node-controller  Node network-policy-lab-control-plane event: Registered Node network-policy-lab-control-plane in Controller
  Normal  RegisteredNode  14m                node-controller  Node network-policy-lab-control-plane event: Registered Node network-policy-lab-control-plane in Controller
  Normal  RegisteredNode  8m8s               node-controller  Node network-policy-lab-control-plane event: Registered Node network-policy-lab-control-plane in Controller
