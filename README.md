# Pulumi Python OCI DevOps OKE

This is a Pulumi project that automates the deployment of a Python application to Oracle Container Engine for Kubernetes (OKE) using OCI DevOps service.

## Prerequisites

- [Pulumi CLI](https://www.pulumi.com/docs/get-started/install/)
- [Oracle Cloud Infrastructure (OCI) Account](https://www.oracle.com/cloud/free/)
- [OCI CLI](https://docs.oracle.com/en-us/iaas/Content/API/SDKDocs/cliinstall.htm) configured with your credentials

## Setup

1. Clone this repository:
   ```bash
   git clone https://github.com/oracle-devrel/pulumi-python-oci-devops-oke.git
   cd pulumi-python-oci-devops-oke
   ```

2. Install the required Python dependencies:
   ```bash
   pip install -r requirements.txt
   ```

3. Create a new Pulumi stack:
   ```bash
   pulumi stack init dev
   ```

4. Configure the required OCI settings for Pulumi:
   ```bash
   pulumi config set oci:tenancy_ocid <your_tenancy_ocid>
   pulumi config set oci:user_ocid <your_user_ocid>
   pulumi config set oci:fingerprint <your_fingerprint>
   pulumi config set oci:private_key_path <path_to_your_private_key>
   pulumi config set oci:region <your_oci_region>
   ```

5. Set the required project-specific configurations:
   ```bash
   pulumi config set compartment_ocid <your_compartment_ocid>
   pulumi config set region <your_oci_region>
   ```

## Deployment

1. Run Pulumi up to preview and deploy the infrastructure:
   ```bash
   pulumi up
   ```

2. After the deployment is complete, Pulumi will output the OKE cluster's kubeconfig and the URL of the deployed application.

## Clean Up

To destroy the deployed infrastructure, run:
   ```bash
   pulumi destroy
   ```

## Contributing

This project is open source.  Please see [CONTRIBUTING](CONTRIBUTING.md) for more details.

## License

Copyright (c) 2024 Oracle and/or its affiliates.

Licensed under the Universal Permissive License (UPL), Version 1.0.

See [LICENSE](LICENSE.txt) for more details.

ORACLE AND ITS AFFILIATES DO NOT PROVIDE ANY WARRANTY WHATSOEVER, EXPRESS OR IMPLIED, FOR ANY SOFTWARE, MATERIAL OR CONTENT OF ANY KIND CONTAINED OR PRODUCED WITHIN THIS REPOSITORY, AND IN PARTICULAR SPECIFICALLY DISCLAIM ANY AND ALL IMPLIED WARRANTIES OF TITLE, NON-INFRINGEMENT, MERCHANTABILITY, AND FITNESS FOR A PARTICULAR PURPOSE.  FURTHERMORE, ORACLE AND ITS AFFILIATES DO NOT REPRESENT THAT ANY CUSTOMARY SECURITY REVIEW HAS BEEN PERFORMED WITH RESPECT TO ANY SOFTWARE, MATERIAL OR CONTENT CONTAINED OR PRODUCED WITHIN THIS REPOSITORY. IN ADDITION, AND WITHOUT LIMITING THE FOREGOING, THIRD PARTIES MAY HAVE POSTED SOFTWARE, MATERIAL OR CONTENT TO THIS REPOSITORY WITHOUT ANY REVIEW. USE AT YOUR OWN RISK.
