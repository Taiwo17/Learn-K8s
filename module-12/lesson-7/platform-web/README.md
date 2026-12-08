# platform-web

A reusable Helm chart for deploying a stateless web application.

## Requirements

- Helm 3 or a compatible Helm version for this chart.
- A Kubernetes cluster that supports the APIs rendered by the chart.
- A compatible application image.
- Metrics API available if autoscaling is enabled.
- An Ingress implementation if Ingress is enabled.

## Install

```bash
helm upgrade --install platform-web ./platform-web \
  --namespace development \
  --create-namespace \
  -f values-dev.yaml

helm upgrade --install platform-web ./platform-web \
  --namespace development \
  --create-namespace \
  -f ./platform-web/values.yaml