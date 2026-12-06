# Azure Active-Active Multi-Region Migration Blueprint

[![Azure Front Door](https://img.shields.io/badge/Azure_Front_Door-Active--Active-0078D4?style=for-the-badge&logo=microsoft-azure&logoColor=white)](https://azure.microsoft.com/)
[![WAF](https://img.shields.io/badge/App_Gateway_WAF-v2-FF6F00?style=for-the-badge)](https://azure.microsoft.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

Enterprise migration blueprint, wave planning, decision matrix, and zero-downtime cutover runbooks for migrating 3-tier workloads into an **Active-Active Multi-Region Azure Architecture (India & USA)** behind **Azure Front Door** and **Application Gateway WAF**.

## Cutover & Failover Flow

```mermaid
sequenceDiagram
    participant Users
    participant AFD as Azure Front Door
    participant IN as India App Gateway WAF
    participant US as USA App Gateway WAF

    Users->>AFD: HTTPS Request
    AFD->>IN: Route (Primary / Latency-Based)
    IN-->>AFD: 200 OK
    Note over AFD,US: Regional Failover Simulation
    IN--xAFD: Health Probe Timeout
    AFD->>US: Automatic Failover to USA Region
    US-->>AFD: 200 OK
```

## Repository Structure

```text
azure-active-active-migration-blueprint/
├── docs/
│   ├── decision-matrix.md        # Rehost vs Refactor vs Re-architect 3-Tier Matrix
│   ├── wave-planning.md          # Wave 1 (India) -> Wave 2 (USA) -> Wave 3 (Front Door)
│   └── cutover-runbook.md        # Pre / During / Post-Migration Checklists
├── scripts/
│   └── test-frontdoor-failover.ps1
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```powershell
.\scripts\test-frontdoor-failover.ps1 -FrontDoorEndpoint "https://app.contoso.azurefd.net/health"
```
