# Infrastructure

This repository contains all Infrastructure as Code for the K3s cluster using GitOps with Argo CD.

## Structure

- `argocd/` — Argo CD Applications and Projects
- `clusters/k3s/` — Cluster-specific configuration
- `apps/` — Application deployments

## How it works

Argo CD continuously syncs this repository with the Kubernetes cluster.