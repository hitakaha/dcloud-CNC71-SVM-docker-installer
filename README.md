# CNC 7.1 SVM install script
## Prepare
Put following three files into the same folder.

This example uses /home/cisco/installers folder.

- CNC-advantage-single-node-deployment-7.1.0-48.ova
- deployment_svm.tfvars
- install-svm.sh

## Configure
Go through deployment_svm.tfvars and change values to your lab.

Make sure following points.

- Two networks are reqiured ("VM Network" and "Data Network" in this example)
- DNS must be reachable, but it does not have to work (any reachable host is fine)
- NTP must be reachable and working

## How to run

Just run install-svm.sh

## Lab info
Following is the configuration of this example.

- Management VIP: 198.18.134.200/18
- Management host IP: 198.18.134.201/18
- Management GW: 198.18.128.1
- Data VIP : 198.18.1.200/18
- Data host IP: 198.18.1.201/18
- Data GW: 198.18.1.22 (dummy)
- DNS: 198.18.128.1 (dummy)
- NTP: 198.18.134.22, 198.18.1.11 (chrony)
- VMSize: must chooxe XLarge for Advantage SVM, some apps fail to boot with Large
- Don't forget to set "ThinProvisioned = true" if you would like to save the storage
- Don't forget to set "IgnoreDiagnosticsCheckFailure = "True"" if your system does not meet the required specifications


