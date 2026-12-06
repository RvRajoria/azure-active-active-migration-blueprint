# Cutover Runbook: Multi-Region 3-Tier Migration

## 1. Pre-Migration Checklist
- [ ] Verify India & USA VNets, Subnets (Frontend, Backend, Database, Bastion), and NSGs are provisioned.
- [ ] Confirm Azure Firewall and VPN Gateway (India) tunnels are `Connected`.
- [ ] Validate Azure Key Vault secrets and certificates for Application Gateway WAF.
- [ ] Test Azure Bastion connectivity to Backend and Database VMs.

## 2. During Migration (Cutover)
- [ ] Enable Backend & Database replication between India and USA.
- [ ] Shift 10% -> 50% -> 100% traffic via Azure Front Door weighted routing.
- [ ] Monitor Application Gateway WAF logs for false positives (Detection -> Prevention mode).

## 3. Post-Migration Validation
- [ ] Verify Internal Load Balancer (ILB) health probes across Frontend -> Backend tiers.
- [ ] Confirm Azure Policy compliance state is `Compliant` across both regions.
