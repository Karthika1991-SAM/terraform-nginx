provider "aws" {
  alias  = "region1"
  region = "ap-south-1"   # Mumbai
}

provider "aws" {
  alias  = "region2"
  region = "us-east-1"    # N. Virginia
}
