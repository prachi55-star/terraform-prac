variable "ami" {
  default = "ami-038d9ed45b4acbc36"
}

variable "instance_type" {
  default = "t2.micro"
}

variable "key_name" {
  default = "new"
}

variable "sg" {
  default = ["sg-0dc7bd453279ce820"]
}

variable "volume_size" {
    default = 8
}    

variable "volume_type" {
    default = "gp3" 
 }