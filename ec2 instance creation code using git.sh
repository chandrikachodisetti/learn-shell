 ######create insttance using git with IAM USER KEYS ##########################


aws ec2 run-instances \
--image-id ami-0055977a6e828a4f4 \
  --instance-type t3.micro \
  --security-group-ids "roboshop-common" \
  --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=roboshop-shell}]' \
  ###### getting the pubic and private ip addresses  #########################

 aws ec2 describe-instances \
 --instance-ids "i-00c03aad4aa566aec", \
 --query 'Reservations[0].Instances[0].PublicIpAddress' \
  --output text


 aws ec2 describe-instances \
 --instance-ids "i-046ee161b0e07a610" \
  --query 'Reservations[0].Instances[0].PrivateIpAddress' \
  --output text
