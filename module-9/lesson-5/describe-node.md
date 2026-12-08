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
  RenewTime:       Sat, 28 Nov 2026 08:54:56 +0100
Conditions:
  Type                 Status  LastHeartbeatTime                 LastTransitionTime                Reason                       Message
  ----                 ------  -----------------                 ------------------                ------                       -------
  NetworkUnavailable   False   Sat, 28 Nov 2026 07:06:53 +0100   Sat, 28 Nov 2026 07:06:53 +0100   CalicoIsUp                   Calico is running on this node
  MemoryPressure       False   Sat, 28 Nov 2026 08:51:26 +0100   Tue, 24 Nov 2026 16:14:13 +0100   KubeletHasSufficientMemory   kubelet has sufficient memory available
  DiskPressure         False   Sat, 28 Nov 2026 08:51:26 +0100   Tue, 24 Nov 2026 16:14:13 +0100   KubeletHasNoDiskPressure     kubelet has no disk pressure
  PIDPressure          False   Sat, 28 Nov 2026 08:51:26 +0100   Tue, 24 Nov 2026 16:14:13 +0100   KubeletHasSufficientPID      kubelet has sufficient PID available
  Ready                True    Sat, 28 Nov 2026 08:51:26 +0100   Fri, 27 Nov 2026 18:49:52 +0100   KubeletReady                 kubelet is posting ready status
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
Non-terminated Pods:          (53 in total)
  Namespace                   Name                                                        CPU Requests  CPU Limits  Memory Requests  Memory Limits  Age
  ---------                   ----                                                        ------------  ----------  ---------------  -------------  ---
  app-config-lab              backend-85f5ff754b-rwt5m                                    50m (1%)      250m (6%)   64Mi (0%)        128Mi (1%)     38h
  app-config-lab              backend-85f5ff754b-sggbs                                    50m (1%)      250m (6%)   64Mi (0%)        128Mi (1%)     38h
  calico-system               calico-kube-controllers-7bfff7fd5d-4vc62                    0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d15h
  calico-system               calico-node-w9nww                                           0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d15h
  calico-system               calico-typha-69fc85c9cd-z2s2g                               0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d15h
  calico-system               csi-node-driver-7nsml                                       0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d15h
  config-lab                  configmap-env-demo                                          0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d1h
  config-lab                  configmap-envfrom-demo                                      0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d1h
  config-lab                  environment-demo                                            0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d1h
  config-lab                  fleetrify-api-58fbb47c5f-dfx5j                              0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d
  config-lab                  fleetrify-api-58fbb47c5f-q9jnz                              0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d
  config-lab                  fleetrify-app                                               0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d
  config-lab                  fleetrify-config-demo-7bd9d98b76-nmbpc                      0 (0%)        0 (0%)      0 (0%)           0 (0%)         47h
  config-lab                  fleetrify-config-demo-7bd9d98b76-nx7sm                      0 (0%)        0 (0%)      0 (0%)           0 (0%)         47h
  config-lab                  fleetrify-config-test                                       0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d9h
  config-lab                  fleetrify-env-pod                                           0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d15h
  config-lab                  fleetrify-envfrom-pod                                       0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d9h
  config-lab                  fleetrify-secret-env                                        0 (0%)        0 (0%)      0 (0%)           0 (0%)         45h
  config-lab                  fleetrify-secret-volume                                     0 (0%)        0 (0%)      0 (0%)           0 (0%)         44h
  config-lab                  fleetrify-selected-config                                   0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d
  config-lab                  fleetrify-volume-pod                                        0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d9h
  config-lab                  precedence-demo                                             0 (0%)        0 (0%)      0 (0%)           0 (0%)         2d1h
  default                     resource-demo                                               100m (2%)     250m (6%)   64Mi (0%)        128Mi (1%)     14h
  envoy-gateway-system        envoy-default-eg-e41e7b31-768c8b48d7-nwk82                  110m (2%)     0 (0%)      544Mi (6%)       0 (0%)         3d
  envoy-gateway-system        envoy-gateway-867b7df877-qmqrq                              100m (2%)     0 (0%)      256Mi (3%)       1Gi (12%)      3d14h
  external-secrets-lab        backend-86c6c4789f-7jxqv                                    0 (0%)        0 (0%)      0 (0%)           0 (0%)         39h
  external-secrets            external-secrets-68c5b95f44-782jx                           0 (0%)        0 (0%)      0 (0%)           0 (0%)         43h
  external-secrets            external-secrets-cert-controller-5c986cfd69-d5wzn           0 (0%)        0 (0%)      0 (0%)           0 (0%)         43h
  external-secrets            external-secrets-webhook-74f5789fdc-l5llt                   0 (0%)        0 (0%)      0 (0%)           0 (0%)         43h
  fleetrify                   backend-7b5cc85f76-6vntt                                    0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d16h
  fleetrify                   database-6bd8489895-2lknh                                   0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d16h
  fleetrify                   frontend-57bbdbf7c7-dffrl                                   0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d16h
  kube-system                 coredns-559f6c778d-fnpmj                                    100m (2%)     0 (0%)      70Mi (0%)        170Mi (2%)     3d16h
  kube-system                 coredns-559f6c778d-krhjd                                    100m (2%)     0 (0%)      70Mi (0%)        170Mi (2%)     3d16h
  kube-system                 etcd-network-policy-lab-control-plane                       100m (2%)     0 (0%)      100Mi (1%)       0 (0%)         2d1h
  kube-system                 kube-apiserver-network-policy-lab-control-plane             250m (6%)     0 (0%)      0 (0%)           0 (0%)         2d1h
  kube-system                 kube-controller-manager-network-policy-lab-control-plane    200m (5%)     0 (0%)      0 (0%)           0 (0%)         3d16h
  kube-system                 kube-proxy-p66kf                                            0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d16h
  kube-system                 kube-scheduler-network-policy-lab-control-plane             100m (2%)     0 (0%)      0 (0%)           0 (0%)         3d16h
  kube-system                 metrics-server-75d57cc847-2k4ph                             100m (2%)     0 (0%)      200Mi (2%)       0 (0%)         14h
  kube-system                 snapshot-controller-9f5b9576c-dhlrz                         0 (0%)        0 (0%)      0 (0%)           0 (0%)         15h
  kube-system                 snapshot-controller-9f5b9576c-pk2bk                         0 (0%)        0 (0%)      0 (0%)           0 (0%)         15h
  local-path-storage          local-path-provisioner-7c7ff4f446-rxhmb                     0 (0%)        0 (0%)      0 (0%)           0 (0%)         33h
  node-pressure-lab           oom-demo                                                    0 (0%)        0 (0%)      32Mi (0%)        64Mi (0%)      4m10s
  resource-internals-lab      resource-demo-5698cd9445-2xsl8                              200m (5%)     500m (12%)  128Mi (1%)       256Mi (3%)     14h
  resource-lab                web-6946fc4648-hrpp8                                        100m (2%)     300m (7%)   64Mi (0%)        128Mi (1%)     14h
  resource-lab                web-6946fc4648-zkqlt                                        100m (2%)     300m (7%)   64Mi (0%)        128Mi (1%)     14h
  secret-lab                  fleetrify-api                                               0 (0%)        0 (0%)      0 (0%)           0 (0%)         43h
  stateful-lab                storage-demo-0                                              0 (0%)        0 (0%)      0 (0%)           0 (0%)         32h
  stateful-lab                storage-demo-1                                              0 (0%)        0 (0%)      0 (0%)           0 (0%)         32h
  stateful-lab                storage-demo-2                                              0 (0%)        0 (0%)      0 (0%)           0 (0%)         32h
  storage-lab                 storage-consumer                                            0 (0%)        0 (0%)      0 (0%)           0 (0%)         34h
  tigera-operator             tigera-operator-7c96ff8686-vttmn                            0 (0%)        0 (0%)      0 (0%)           0 (0%)         3d16h
Allocated resources:
  (Total limits may be over 100 percent, i.e., overcommitted.)
  Resource           Requests      Limits
  --------           --------      ------
  cpu                1760m (44%)   1850m (46%)
  memory             1720Mi (21%)  2324Mi (29%)
  ephemeral-storage  0 (0%)        0 (0%)
  hugepages-1Gi      0 (0%)        0 (0%)
  hugepages-2Mi      0 (0%)        0 (0%)
Events:
  Type    Reason          Age    From             Message
  ----    ------          ----   ----             -------
  Normal  RegisteredNode  30m    node-controller  Node network-policy-lab-control-plane event: Registered Node network-policy-lab-control-plane in Controller
  Normal  RegisteredNode  7m28s  node-controller  Node network-policy-lab-control-plane event: Registered Node network-policy-lab-control-plane in Controller
