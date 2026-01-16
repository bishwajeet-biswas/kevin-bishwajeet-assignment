```
aws_vpc.main: Creating...
aws_vpc.main: Creation complete after 4s [id=vpc-0dda7550e28dc0969]
aws_subnet.public-2: Creating...
aws_subnet.public-1: Creating...
aws_subnet.private-1: Creating...
aws_subnet.private-2: Creating...
aws_security_group.sg-webserver: Creating...
aws_subnet.public-2: Creation complete after 2s [id=subnet-00556863b2af71c52]
aws_subnet.public-1: Creation complete after 2s [id=subnet-0ec6e2db9d5a0f4bb]
aws_subnet.private-2: Creation complete after 2s [id=subnet-04175fb4cd8e1f611]
aws_subnet.private-1: Creation complete after 2s [id=subnet-06401570b81d4340f]
aws_security_group.sg-webserver: Creation complete after 5s [id=sg-0c3c953fe8f468a49]
```



│ Error: creating IAM Role (terraform-20260116131623992000000002): operation error IAM: CreateRole, https response error StatusCode: 403, RequestID: d886f2dc-b5cd-460e-ab8a-a17f61acb3e6, api error AccessDenied: User: arn:aws:iam::414173764990:user/Candidate is not authorized to perform: iam:CreateRole on resource: arn:aws:iam::414173764990:role/terraform-20260116131623992000000002 because no identity-based policy allows the iam:CreateRole action
│ 
│   with module.rds_cluster.aws_iam_role.rds_enhanced_monitoring[0],
│   on .terraform/modules/rds_cluster/main.tf line 258, in resource "aws_iam_role" "rds_enhanced_monitoring":
│  258: resource "aws_iam_role" "rds_enhanced_monitoring" {



autoscaling group with load balancer and launch template is failing because I didn't create an internet gateway during vpc and subnet creation in public subnet. 

```

Plan: 4 to add, 0 to change, 0 to destroy.
module.alb.aws_lb.this[0]: Creating...
╷
│ Error: creating ELBv2 application Load Balancer (trubit-alb): operation error Elastic Load Balancing v2: CreateLoadBalancer, https response error StatusCode: 400, RequestID: eb04fd75-79a9-4c92-af0f-9bac50b3e494, InvalidSubnet: VPC vpc-0dda7550e28dc0969 has no internet gateway
│
│   with module.alb.aws_lb.this[0],
│   on .terraform/modules/alb/main.tf line 12, in resource "aws_lb" "this":
│   12: resource "aws_lb" "this" {
│
```


# for pipeline

#### I have added a sample code for pipeline that won't work now, because I have to add a lot of complex variables there, but the ideas is simple

* two workflow files
* one for if anything changed within apps/** directory pipeline will trigger in both payment-api and user-api, which 
* this will futher evaluate which of either directory got an change eg, if changes found in payment-api directory then only pipeline should trigger in payment-api directory. 

* futher added another workflow file for global_pipeline.yaml file, which will run all the pipelines regardless of any change found in another directory. 

all of these are doable from bash conditioning. 

* I have used github composite action to achieve this, further we can create a central repository eg, gitops-central which can have all workflow files, and called accordingly. 

* current pipeline won't work because it will take time for me to fix the errors and a lot of them would require. 


## a key security highlight we can use OIDC -- AWS Open ID connect to ensure no sensetive security keys or access keys are stored in Github secrets. This will allow github repository to assume an aws role, which will be used to deploy necessary terraform resources. 
This way we can achieve high level security. 