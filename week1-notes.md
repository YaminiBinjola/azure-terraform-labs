# Week 1 Session 1 Notes

- Azure hierarchy: Management Groups > Subscriptions > Resource Groups > Resources
- Resource Group created: rg-lab-week1, region: Central India
- IAM: Owner role = full access. Contributor = create/delete. Reader = view only
- Tags: used to organise and track costs by environment/project/owner
- Cost analysis: budget vs actual vs forecast

## Session 2 - First Azure VM

- Created VM: Windows Server 2022, Standard B2s, Central India
- Private IP: 10.0.0.4 — used inside Azure VNet
- Public IP — used for external access, should be avoided in production
- Connected via Bastion — browser based, no RDP client needed
- NSG: RDP port 3389 open — security risk in production, restrict or remove
- Disks: Premium SSD, OS disk only. Data disks added separately in production
- Metrics: used to monitor CPU, memory, disk in real time
- Always stop as Deallocated not just Stopped — deallocated = no charges
- Delete via Resource Group — removes all associated resources in one shot

## Session 3 - Azure Networking

- VNet: 10.0.0.0/16 — address space for the whole network
- snet-web: 10.0.1.0/24 — frontend, allows port 80 from internet
- snet-db: 10.0.2.0/24 — backend, allows port 1433 from web subnet only
- NSGs = Azure firewall for subnets — inbound/outbound rules
- Tiered architecture: web tier public, db tier private — core security pattern
- CLI more reliable than portal for NSG associations
- Lead answer: network segmentation + no public IPs + Bastion + App Gateway/WAF + Conditional Access + Key Vault + Monitoring + Terraform