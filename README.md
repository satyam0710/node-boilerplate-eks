# Node Web Application boilerplate

A boilerplate for **Node.js** web applications. This boilerplate gives the basic stucture of application start with while bundling enough useful features so as to remove all those redundant tasks that can derail a project before it even really gets started. This boilerplate users Express with sequelize as ORM and MySQL as database.

### Prerequisites

1. ```NodeJs```
2. ```NPM```
3. ```MySQL```

### Quick start

1. Clone the repository with `git clone https://github.com/mangya/node-express-mysql-boilerplate.git <your_project_folder_name>`
2. Change directory to your project folder `cd <your_project_folder_name>`
3. Install the dependencies with `npm install`
4. Create database in MySQL.
5. Update the your database name and credentials in the `.env` file.
6. Run the application with `npm start` (MySQL service should be up and running).
7. Access `http://localhost:3000` and you're ready to go!

### Folder Structure
```
.
├── app/
│   ├── controllers/           # Controllers
│   ├── middlewares/           # Middlewares
│   ├── models/                # Express database models
├── config/
├── public/                    
│   ├── css/                   # Stylesheets
│   ├── js/                     
│	├── fonts/                 
│   ├── images/
├── .env                       # API keys, passwords, and other sensitive information
├── routes/                    # Route definitions
├── views/                     # All view files
├── index.js                   # Express application
└── package.json               # NPM Dependencies and scripts
```

## Packages used
* [nodemon](https://github.com/remy/nodemon) — tool that helps develop node.js based applications by automatically restarting the node application when file changes in the directory are detected.
* [bcryptjs](https://github.com/dcodeIO/bcrypt.js) — encryption library to hash a password
* [body-parser](https://github.com/expressjs/body-parser) — Node.js body parsing middleware. Parse incoming request bodies in a middleware before your handlers, available under the req.body property.
* [express-flash](https://github.com/RGBboy/express-flash) — middleware to store flash messages in the session.
* [connect-session-sequelize](https://github.com/mweibel/connect-session-sequelize) — SQL session store using Sequelize.js
* [csurf](https://github.com/expressjs/csurf) — Middleware for CSRF token creation and validation. Requires session middleware to be initialized first. We have used `express-session`
* [dotenv](https://github.com/motdotla/dotenv) — module to load environment variables from a .env file
* [express](https://github.com/visionmedia/express) — web application framework for node
* [express-handlebars](https://github.com/express-handlebars/express-handlebars) — Template engine
* [express-session](https://github.com/expressjs/session) — Module to create a session middleware. Required for `csurf`.
* [validator](https://github.com/validatorjs/validator.js) — A library of string validators and sanitizers.
* [mysql2](https://github.com/sidorares/node-mysql2) — MySQL client for Node.js. Required for Sequelize. 
* [sequelize](https://github.com/sequelize/sequelize) — Sequelize is a promise-based Node.js ORM for Postgres, MySQL, MariaDB, SQLite and Microsoft SQL Server.

## Dockerized Node.js Application
This repository contains a Dockerfile to build and run a Node.js application in a Docker container. The Dockerfile is optimized for production use.

## Getting Started

To get started with running this Dockerized Node.js application, follow these steps:

### Prerequisites

- Docker installed on your system. You can download and install Docker from [here](https://www.docker.com/get-started).

### Building the Docker Image

1. Clone this repository to your local machine:

    ```bash
    git clone https://github.com/Betaque/node-boilerplate.git
    ```

2. Navigate to the root directory of the cloned repository:

    ```bash
    cd node-express-mysql-boilerplate
    ```

3. Build the Docker image using the provided Dockerfile:

    ```bash
    docker build -t <image-name> .
    ```

### Running the Docker Container

Once you have built the Docker image, you can run the container using the following command:

```bash
docker run -p 3000:3000 -d <image-name>
```

This command will start the container in detached mode and expose port 3000 of the container to port 3000 on your host machine.

## Accessing the Application
You can access the running application by navigating to http://localhost:3000 in your web browser.

## After Application is live
You can access the running application by navigating to https://app.clouddemo.top in your web browser.

# Automated Deployment Workflow for Node Web App on AWS EKS
This GitHub Actions workflow automates the deployment process for a Node Web App  to AWS Elastic Kubernetes Service (EKS). Workflow description:

* Docker Image Building: Efficiently builds Docker images encapsulating the Node Web app.

* Vulnerability Scanning: Conducts thorough vulnerability scans on the Docker images to ensure robust security measures.

* Helm Deployment: Seamlessly deploys the application onto AWS EKS using Helm charts, facilitating smooth and controlled deployments.

## Workflow Steps

#### Build Job:
* Checkout Code: Checks out the source code from the repository.

* Setup AWS Credentials: Configures AWS credentials to authenticate with ECR.

* Login to Amazon ECR: Logs in to ECR to enable Docker image pushes.

* Build and Push Docker Image: Builds Docker images for the Node.js application, tags them with latest and with commit id, and pushes them to ECR.

* Run Trivy Vulnerability Scanner: Scans the Docker image for vulnerabilities using Trivy and outputs the results.

#### Deploy Job:

* Checkout Code: Checks out the source code from the repository.

* Setup AWS Credentials: Configures AWS credentials to authenticate with EKS.

* Deploy Helm Chart: Deploys the application to the EKS cluster using Helm, using configuration files.

## Improvements we can do

* Enhance the workflow to support multiple environments such as staging, testing, and production.
* Parameterize environment-specific configurations within the Helm charts.
* Leverage GitHub Actions' matrix strategy to deploy to different environments based on triggers or branch names.



# Node Boilerplate Infrastructure

## Usage
* Example modules
```
module "vpc" {
  source                     = "./modules/vpc"
  name                       = "${var.name}-${var.environment}"
  region                     = var.region
  cidr_block                 = var.cidr_block
  private_subnet_cidr_blocks = var.private_subnet_cidr_blocks
  public_subnet_cidr_blocks  = var.public_subnet_cidr_blocks
  azs                        = var.azs
  environment                = var.environment
  tags                       = var.tags
  public_subnet_tags         = var.public_subnet_tags
  private_subnet_tags        = var.private_subnet_tags
}

module "kubernetes" {
  source             = "./modules/kubernetes"
  name               = var.name
  environment        = var.environment
  eks_cluster_name   = var.eks_cluster_name
  node_group_name    = var.node_group_name
  vpc_cni_version    = var.vpc_cni_version
  coredns_version    = var.coredns_version
  kube_proxy_version = var.kube_proxy_version
  instance_types     = var.instance_types
  desired_capacity   = var.desired_capacity
  min_capacity       = var.min_capacity
  max_capacity       = var.max_capacity
  vpc_id             = module.vpc.id
  subnet_ids         = module.vpc.private_subnet_ids

  runner_desired_size  = var.runner_desired_size
  runner_max_size      = var.runner_max_size
  runner_min_size      = var.runner_min_size
  runner_ami_type      = var.runner_ami_type
  runner_capacity_type = var.runner_capacity_type
  runner_disk_size     = var.runner_disk_size
  runner_instance_type = var.runner_instance_type
}

```

### Steps To Use

* Customize the module by providing values for the required variables for example in parameters-staging.tfvars.

* Clone this repository to your local machine.
```
git clone <repo_url>
```
*  Change directory to terraform

```
cd terraform/
```
* Run terraform init to initialize the module.

```
terraform init
```
* Run terraform plan to see the execution plan.

```
terraform plan -var-file parameters-staging.tfvars
```
* Run terraform apply to create the resources.

```
terraform apply -var-file parameters-staging.tfvars
```
* To switch the workspace
```
terraform workspace select staging
```

## Terraform pre-commit hooks


Execute this command to run `pre-commit` on all files in the repository (not only changed files):

```
cd terraform
pre-commit run -a  #This will format the code and creates terraform docs
```

### [tfenv](https://github.com/tfutils/tfenv) - Terraform version manager

[tfenv](https://github.com/tfutils/tfenv) is a Terraform version manager which would help us on setting up the right
terraform client version and update it as we keep moving forward.

Install via Homebrew:

```shell
brew install tfenv
```

```shell
tfenv install 1.2.3
tfenv use 1.2.3
cd terraform
terraform init
```

### [TF Lint](https://github.com/terraform-linters/tflint)

```shell
pip install pre-commit
brew install tflint
brew install terraform-docs
brew install gawk
brew install checkov
brew install tfsec
tflint --init
```

# Accessing MySQL Database and pre-requisited for IAM auth
To access the MySQL database using the mysql command, follow these steps:

        1. Open a terminal or command prompt.
        2. Run the following command, replacing HOST with the hostname or IP address of your MySQL database server and USERNAME with your MySQL username:
                     "mysql -h HOST -u USERNAME -p"
           You will be prompted to enter your MySQL password.
        3. After entering the password, you will be logged into the MySQL database prompt.
        
Creating New User with Full Privileges:

        1. At the MySQL prompt, run the following command to create a new user named mydbuser with AWS IAM authentication plugin:
               "CREATE USER mydbuser IDENTIFIED WITH AWSAuthenticationPlugin AS 'RDS';"
        2. Next, grant the new user mydbuser full privileges on all databases:
                "GRANT ALL PRIVILEGES ON *.* TO 'mydbuser'@'%';" 

Replace this created user "mydbuser" to iam policy placeholder.       
## Accessing RDS Using IAM Authentication
To access Amazon RDS using IAM authentication, you need to create an IAM policy that grants the necessary permissions. Follow these steps to create the IAM policy which has been included in the RDS module as well:
  
  The folling IAM POLICY will be used:
     
     1. Log in to the AWS Management Console.
     2. Navigate to the IAM console.
     3. Click on "Policies" in the left navigation pane. 
     4. Click on the "Create policy" button.
     5. Choose the "JSON" tab and paste the following policy document:
         

           {
            "Version" : "2012-10-17",
            "Statement" : [
           {
                "Effect" : "Allow",
                "Action" : ["rds-db:connect"],
                "Resource" ["arn:aws:rds-db:${Region}:${AccountID}:dbuser:${DbClusterResourceID}/${dbusername}"]
                 }
  
               ]

            }


     Replace the following placeholders with your actual values:
            1. ${Region} Replace it with actual Region.
            2. ${AccountID} Replace it with actual aws account id.
            3. ${DbClusterResourceID} Replace it with the database cluster ResourceID.
            4. ${dbusername} Replace it with user which we have created in mysql database.
        You can find the resource ID and other details in the Amazon RDS console.
  
  Create an IAM Role assume role for eks cluster:
            
            1. Go to the AWS Management Console and navigate to the IAM console.
            2. Click on "Roles" in the left navigation pane.
            3. Click on the "Create role" button.
            4. Select the service that will use this role.
            5. Click on "Next: Permissions".
            6. Search for the IAM policy you created earlier (or select it from the list).
            7. Click on "Next: Tags" and optionally add tags to the role.
            8. Click on "Next: Review".
            9. Provide a name and description for the role.
            10. Click on "Create role".

  Attach the IAM Role ARN with the node-app service account using which the node app will be able to auth with the RDS cluster 

# Node Boilerplate Monitoring
## Installing the Prometheus Stack using terraform 
```
resource "helm_release" "kube-prometheus-stack" {
  name       = "kube-prometheus-stack"
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  version    = "57.0.3"
  namespace  = "monitoring"
  create_namespace = true
}
```
Once the terraform get applied on the eks cluster, it will install the `kube-prometheus` stack, which is an opinionated full monitoring stack for `Kubernetes`. It includes the `Prometheus Operator`, `kube-state-metrics`, pre-built manifests, `Node Exporters`, `Metrics API`, the `Alerts Manager` and `Grafana`.

Now, check the `Prometheus` stack `Helm` release status:

```shell
helm ls -n monitoring
```

The output looks similar to (notice the `STATUS` column value - it should say `deployed`):

```text
NAME            NAMESPACE       REVISION        UPDATED                                 STATUS          CHART                           APP VERSION
kube-prom-stack monitoring      1               2022-06-07 09:52:53.795003 +0300 EEST   deployed        kube-prometheus-stack-35.5.1    0.56.3  
```

See what `Kubernetes` resources are available for `Prometheus`:

```shell
kubectl get all -n monitoring
```
You should have the following resources deployed: `prometheus-node-exporter`, `kube-prome-operator`, `kube-prome-alertmanager`, `kube-prom-stack-grafana` and `kube-state-metrics`. The output looks similar to:

```text
NAME                                                         READY   STATUS    RESTARTS   AGE
pod/alertmanager-kube-prom-stack-kube-prome-alertmanager-0   2/2     Running   0          3m3s
pod/kube-prom-stack-grafana-8457cd64c4-ct5wn                 2/2     Running   0          3m5s
pod/kube-prom-stack-kube-prome-operator-6f8b64b6f-7hkn7      1/1     Running   0          3m5s
pod/kube-prom-stack-kube-state-metrics-5f46fffbc8-mdgfs      1/1     Running   0          3m5s
pod/kube-prom-stack-prometheus-node-exporter-gcb8s           1/1     Running   0          3m5s
pod/kube-prom-stack-prometheus-node-exporter-kc5wz           1/1     Running   0          3m5s
pod/kube-prom-stack-prometheus-node-exporter-qn92d           1/1     Running   0          3m5s
pod/prometheus-kube-prom-stack-kube-prome-prometheus-0       2/2     Running   0          3m3s

NAME                                               TYPE        CLUSTER-IP       EXTERNAL-IP   PORT(S)                      AGE
service/alertmanager-operated                      ClusterIP   None             <none>        9093/TCP,9094/TCP,9094/UDP   3m3s
service/kube-prom-stack-grafana                    ClusterIP   10.245.147.83    <none>        80/TCP                       3m5s
service/kube-prom-stack-kube-prome-alertmanager    ClusterIP   10.245.187.117   <none>        9093/TCP                     3m5s
service/kube-prom-stack-kube-prome-operator        ClusterIP   10.245.79.95     <none>        443/TCP                      3m5s
service/kube-prom-stack-kube-prome-prometheus      ClusterIP   10.245.86.189    <none>        9090/TCP                     3m5s
service/kube-prom-stack-kube-state-metrics         ClusterIP   10.245.119.83    <none>        8080/TCP                     3m5s
service/kube-prom-stack-prometheus-node-exporter   ClusterIP   10.245.47.175    <none>        9100/TCP                     3m5s
service/prometheus-operated                        ClusterIP   None             <none>        9090/TCP                     3m3s

NAME                                                      DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR   AGE
daemonset.apps/kube-prom-stack-prometheus-node-exporter   3         3         3       3            3           <none>          3m5s

NAME                                                  READY   UP-TO-DATE   AVAILABLE   AGE
deployment.apps/kube-prom-stack-grafana               1/1     1            1           3m5s
deployment.apps/kube-prom-stack-kube-prome-operator   1/1     1            1           3m5s
deployment.apps/kube-prom-stack-kube-state-metrics    1/1     1            1           3m5s

NAME                                                            DESIRED   CURRENT   READY   AGE
replicaset.apps/kube-prom-stack-grafana-8457cd64c4              1         1         1       3m5s
replicaset.apps/kube-prom-stack-kube-prome-operator-6f8b64b6f   1         1         1       3m5s
replicaset.apps/kube-prom-stack-kube-state-metrics-5f46fffbc8   1         1         1       3m5s

NAME                                                                    READY   AGE
statefulset.apps/alertmanager-kube-prom-stack-kube-prome-alertmanager   1/1     3m3s
statefulset.apps/prometheus-kube-prom-stack-kube-prome-prometheus       1/1     3m3s
```

Then, you can connect to `Grafana` (using default credentials: `admin/prom-operator`), `Grafana` installation comes with a number of dashboards. Open a web browser on(http://grafana.clouddemo.top). 

### Starter Kit Prometheus Stack Setup Overview
**Important Note:**

You should **NOT** expose `Grafana` to `public` network (eg. create an ingress mapping or `LB` service) with `default login/password`.

`Grafana` installation comes with a number of dashboards. Open a web browser on (http://grafana.clouddemo.top).  Once in, you can go to `Dashboards -> Browse`, and choose different dashboards.

We have to add the Dashbord to monitor the node application, to do that simply  `new -> import` Entet the `15055`(or import the json code available at `node-boilerplate/terraform/modules/kubernetes/files/node-app-monitoring-grafana-dashboard.json`) in the dashboard URL tab and and click on `load` which will monitor the node application Pod CPU and Memory usage.

![node app cpu and memory utilization](images/node-app-monitoring.png)

# Setting Up Alerts for CPU and Memory Utilization in Grafana

To set up alarms for 60% and over usage on either metric, we will be utilizing Grafana alerts for the alerting.

## Add a Contact Point
1. Navigate to the left-side menu, click on Alerts, then select Contact Points.
2. On the Contact Points tab, click + Add contact point and add the Slack webhook URL.
   ![Slack Webhook](images/slack-webhook.png)
3. Go back to the left-side menu, click on Notification Policy, select the configured contact point, and configure labels.
   ![Notification Policy](images/notification-policy.png)

## Set Up Alerting for CPU Utilization
1. In the left-side menu, click Alerting Rules and create new alerts. Add the PromQL query for the pod CPU utilization.
   ![Alert](images/cpu-alert-1.png)
2. Set up the threshold for when CPU utilization exceeds 60%.
   ![Alert](images/cpu-alert-2.1.png)
3. Configure the evaluation behavior.
   ![Alert](images/cpu-alert-3.1.png)
4. Configure the notification label as configured in the notification policy and the alert message format.
   ![Alert](images/cpu-alert-4.png)

Repeat all the above steps for memory utilization of the pod.

![Alert](images/memory-utilization.png)

### Monitor RDS cluster using grafana
1. Click Connections in the left-side menu. 
2. Under Your connections, click Data sources.
3. Enter CloudWatch in the search bar.
4. Click CloudWatch. Add CloudWatch datasource to Grafana choosing any region, the rest of the fields can be left blank.
Create IAM user and attach the managed policy CloudWatchReadOnlyAccess. Then put the credentials in the file ~grafana/.aws/credentials which should auth with the AWS account.


We have to add the Dashbord to monitor the RDS cluster, to do that simply  `new -> import` Entet the `702`(or import the json code available at `node-boilerplate/terraform/modules/kubernetes/files/rds-monitoring-grafana-dashboard.json`) in the dashboard URL tab and and click on `load` which will monitor the RDS cluster.
![rds dashbords](images/rds-dashboards.png)

### Setup CPU utilization alerts of the RDS cluster.
1. Configure the alarms as the below snippet which trigger the alarm when cpu will get utilzed more than 60% 
![rds dashbords](images/rds-cpu-alert.png)

2. Configure the alarms as the below snippet which trigger the alarm when memory gets utilzed more than 60% 
If the FreeStorageSpace is measured in bytes, then you would want to ensure that the free storage space does not fall below 40% of the total storage capacity, which is 4GB in our case.
- Configure the alarm to trigger when free storage space falls below 40% of the total storage capacity, which is 4GB in our case.
- Calculate 40% of 4GB to find the threshold in bytes:
   - 40% of 4GB = 0.4 * 4GB = 1.6GB
   - Since 1GB equals 1024^3 bytes, 1.6GB is approximately 1,717,986,918 bytes.
3. Set the alarm to trigger when free storage space falls below 1,717,986,918 bytes.
![memory utilization alert](images/rds-freespace-1.png)
![memory utilization alert](images/rds-freespace-2.png)

4. Follow the above same steps to configure the the evaluation behavior and notification label to get the notification on the slack channel.
## Readings
* [How to Architect a Node.Js Project](https://dev.to/shadid12/how-to-architect-a-node-js-project-from-ground-up-1n22)

## Contributing

This boilerplate is open to suggestions and contributions, documentation contributions are also welcome! 😊
