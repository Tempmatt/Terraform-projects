provider "aws" {
  region = "us-east-1"
}

resource "aws_iam_user" "myUser" {
  name = "Icarus"
}

resource "aws_iam_policy" "customPolicy" {
  name = "GlacierEc2"

  policy = <<-EOF
{
	"Version": "2012-10-17",
	"Statement": [
		{
			"Sid": "VisualEditor0",
			"Effect": "Allow",
			"Action": [
				"ec2:ModifyVpcEndpointServicePermissions",
				"ec2:DeleteTags",
				"glacier:GetVaultAccessPolicy",
				"glacier:DescribeVault",
				"ec2:CancelImageLaunchPermission",
				"ec2:DeleteResourcePolicy",
				"ec2:DisableSnapshotBlockPublicAccess",
				"ec2:DeleteCoipPoolPermission",
				"glacier:ListParts",
				"glacier:GetVaultNotifications",
				"glacier:DescribeJob",
				"glacier:GetDataRetrievalPolicy",
				"glacier:ListJobs",
				"ec2:DeleteNetworkInterfacePermission",
				"ec2:ModifySnapshotAttribute",
				"ec2:CreateNetworkInterfacePermission",
				"ec2:CreateCoipPoolPermission",
				"ec2:PutResourcePolicy",
				"ec2:DeleteLocalGatewayRouteTablePermission",
				"glacier:ListTagsForVault",
				"ec2:CreateTags",
				"ec2:ResetSnapshotAttribute",
				"glacier:GetJobOutput",
				"ec2:EnableImageBlockPublicAccess",
				"ec2:DisableImageBlockPublicAccess",
				"glacier:ListMultipartUploads",
				"ec2:EnableSnapshotBlockPublicAccess",
				"ec2:CreateLocalGatewayRouteTablePermission",
				"glacier:GetVaultLock",
				"glacier:ListVaults",
				"glacier:ListProvisionedCapacity"
			],
			"Resource": "*"
		}
	]
}
EOF   
}

resource "aws_iam_policy_attachment" "policyBind" {
  name = "attachment"
  users = [aws_iam_user.myUser.name]
  policy_arn = aws_iam_policy.customPolicy.arn
}