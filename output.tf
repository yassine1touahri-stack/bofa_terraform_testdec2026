# #fetch some bucket details

# output "bucket-details" {

#  value= data.aws_s3_bucket.existing.id 
# }
# output "more-details-s3" {
#   description = "we want to print couple of details about s3"

#   value = {
# bucket_name = data.aws_s3_bucket.existing.id
# bucket_region= data.aws_s3_bucket.existing.region

#   }
# }

output "yassine-vm-publicIP" {
value = aws_instance.example.public_ip  
}