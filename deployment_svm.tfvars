/********************************************
* Cw Cluster deployment input data TEMPLATE *
*              vcenter version              *
*              EDIT BEFORE USE              *
*                    v7.1.0                 *
*********************************************

#Prerequisite:
 # 1. This tfvar is meant for cluster deployment with IPv4 deployment
 # 2. Access to the vCenter server with necessary permissions.
 # 3. Familiarity with vCenter and Crosswork deployment processes.
 # 4. All attributes below are mandatory unless marked as Optional.
 # 5. Ensure sufficient resources (CPU, memory, storage) for deployment.
 # 6. Ensure NTP and DNS services are configured and reachable.
 # 7. For SVM, modify the same tfvar file by just defining the seed node (0). Other attributes remain the same.

/********* Crosswork mandatory attributes *********/

  # Configuration Manifest schema version
  SchemaVersion                   = "7.1.0"

  # Image name will be populated from the uploaded image
  Cw_VM_Image = "cnc-advantage-single-node-deployment-7.1.0-48"    # Line added automatically by installer.

  # The name of the Crosswork cluster.
  ClusterName      = "cluster"

  # The IP stack protocol: IPv4 or IPv6 or DUALSTACK
  ClusterIPStack        = "IPv4"

  # The Management Virtual IP for the cluster
  ManagementVIP     = "198.18.134.200"

  # The Management IP subnet in dotted decimal format
  ManagementIPNetmask = "255.255.192.0"

  # The Gateway IP on the Management Network
  ManagementIPGateway = "198.18.128.1"

  # The Data Virtual IP for the cluster.
  DataVIP           = "198.18.1.200"

  # The Data IP subnet in dotted decimal format
  DataIPNetmask       = "255.255.192.0"

  # The Gateway IP on the Management Network
  DataIPGateway       = "198.18.1.22"

  # The IP address of the DNS server. Multiple DNS server IPs can be provided space separated.
  DNS                 = "198.18.128.1"

  # NTP server address or name. Multiple NTP servers can be provided space separated.
  NTP                   = "198.18.134.22 198.18.1.22"

  # The domain name to use for the cluster
  DomainName            = "cisco.com"

  # Set the cw-admin user's SSH password for all VMs. The password must be a minimum of 8 characters in length and should not include the following special characters: backslash (\), single quote ('), or double quote ("). For enhanced security, it is recommended to use a combination of uppercase letters, lowercase letters, numbers, and other symbols.
  CWPassword            = "<set a password>"

  # Sets the VM size for the cluster.
  # Possible Options are: Large | XLarge for Cluster.
  # For Arbiter use Small profile
  VMSize                = "XLarge"

/********* Crosswork VM Data Map *********/
# Configure named entries for each Cw VM.
# Hybrid VMs: Min 1, Max 3
# Worker VMs: Min 0, Max 7

# Possible options for SVM/Arbiter: 1 Hybrid
# Possible options for Cluster: 3 Hybrid VMs or 3 Hybrid VMs + 1 to 7 Worker VMs
# Sample Configuration: 3 Hybrid VMs + 2 Worker VMs (Adjust as needed)

CwVMs = {
  # Seed VM data.
  # IMPORTANT: A VM with id "0" will be treated as the seed node. It must be present in the initial day0 install manifest, and its role must be set to HYBRID.
  "0" = {

    # This VM's name
    VMName                = "198.18.134.200-CNC7.1-adv-SVM",

    # This VMs' management IP address
    ManagementIPAddress = "198.18.134.201",

    # This VMs' data IP address.
    DataIPAddress       = "198.18.1.201",

    # This Cw VM's type - Possible values ("Hybrid", "Worker"). Use "Hybrid" for seed node
    NodeType               = "Hybrid",
  }
}

/********* vcenter Resource Data with Cw VM assignment *********/

VCenterDC = {

  # The vcenter IP or host name
  VCenterAddress = "198.18.133.31",

  # The username to use for logging into vcenter
  VCenterUser = "administrator@vsphere.local",

  # The vcenter password for the user
  VCenterPassword = "<vcenter pass>",

  # The name of the vcenter network to attach to the Cw VM Management and Data interface. It should not contain "|" symbol.
  # This network must already exist in VMware or the installation will fail.
  # NOTE: Escape any special characters using their URL escape codes, eg use "%2f" instead of "/"
  MgmtNetworkName = "VM Network",
  DataNetworkName = "Data Network",

  # Data Centre name on vcenter.
  DCname = "Datacenter",

  # Folder name with-in selected Data Centre.
  # Ensure the folder already exists in vcenter before defining it. Leave empty if not used.
  DCfolder = "",

  # List of the vcenter host resources along with the VMs names
  # that each that each resource will host. Add additional stanzas, separated by a ','
  # for each additional ESXi host or resource
  VMs = [{

    # The ESXi host, or ONLY the vcenter cluster/resource group name.
    Host = "198.18.134.1",

    # The datastore name available to be used by this host or resource group.
    Datastore = "datastore",

    # The high speed datastore available for this host or resource group.
    # If left empty, Datastore will be auto-assigned as HSDatastore
    HSDatastore = "",

    # The ids of the VMs to be hosted by the above ESXi host or resource. These have to match to the Cw VM
    # ids specified in the Cw VM map. Separate multiple VMs the given
    # host with a ',', eg ["0","1","2"].
    HostedCwVMs = ["0"]
    },
  ]
}

## Optional attributes

# The Management Virtual IP host-name
  ManagementVIPName = ""

# The Data Virtual IP host-name
  DataVIPName = ""

# Provide standard IANA time zone, default value "Etc/UTC". Refer to www.iana.org/time-zones for more information
  Timezone = ""

# Refer product documentation for picking the correct value
# Default False, will deploy all the pods in the CAPP irrespective of dependency
# When set to True, pods marked to skip auto-install will only be installed upon request from a dependent app, recommended for SVM deployment only.
  EnableSkipAutoInstallFeature = "True"

# Thin or thick provisioning for all disks. Set to true for thin provisioning, false for thick
  ThinProvisioned = true

# Data disk size for Hybrid nodes in GB. Min 450 Max 8000
  ManagerDataFsSize = 485

# Data disk size for Worker nodes in GB. Min 450 Max 8000
  WorkerDataFsSize = 485

# Log partition size in GB. Min 10 Max 1000
  LogFsSize = 20

# Minimum percentage of the data disk space to be used for the size of the backup partition
# Note: The final backup partition size will be calculated dynamically. This parameter defines the minimum.
# Valid range 1 - 80
  BackupMinPercent = 35

## Advanced attributes

## Demo or Lab-use only params - NOT TO BE USED IN PRODUCTION DEPLOYMENTS
# Ram disk size in GB
  RamDiskSize           = 0

# True/False: True skips diagnostic failures and continues installation; False stops installation on failure.
  IgnoreDiagnosticsCheckFailure = "True"    # Line added automatically by installer.

# Enforce pod minimum resource reservations. Default and for production use is True
  EnforcePodReservations = "True"

# Enforces VM profile reservations as "hard"
  EnableHardReservations = true

# Kubernetes Service Network Customization - The default network '10.96.0.0'.
# NOTE: The CIDR range is fixed '/16', no need to enter.
# Only IPv4 is supported, IPv6 customization is NOT supported.
  K8sServiceNetwork = "10.96.0.0"

# Kubernetes Service Network Customization - The default network '10.244.0.0'.
# NOTE: The CIDR range is fixed '/16', no need to enter.
# Only IPv4 is supported, IPv6 customization is NOT supported.
  K8sPodNetwork = "10.244.0.0"
